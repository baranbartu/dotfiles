-- LSP for Go, Python, Rust and JavaScript/TypeScript, using Neovim's built-in client.

-- Tools that live outside the default shell PATH.
local home = vim.env.HOME
vim.env.PATH = table.concat({
  home .. '/go/bin',
  '/opt/homebrew/opt/rustup/bin',
  home .. '/.cargo/bin',
  vim.env.PATH,
}, ':')

-- Mason keeps these servers independent of the active nvm or pyenv version.
-- gopls comes from ~/go/bin and rust-analyzer from rustup.
require('mason').setup()
require('mason-lspconfig').setup({
  ensure_installed = { 'pyright', 'ruff', 'ts_ls', 'eslint' },
  automatic_enable = false,
})

-- Find the Python for a project: .venv or venv, then an active virtualenv, then pyenv.
local function project_python(root)
  if root then
    for _, venv in ipairs({ '.venv', 'venv' }) do
      local python = root .. '/' .. venv .. '/bin/python'
      if vim.fn.executable(python) == 1 then
        return python
      end
    end
  end

  if vim.env.VIRTUAL_ENV then
    return vim.env.VIRTUAL_ENV .. '/bin/python'
  end

  if vim.fn.executable('pyenv') == 1 then
    local result = vim.system({ 'pyenv', 'which', 'python' }, { cwd = root, text = true }):wait()
    local python = vim.trim(result.stdout or '')
    if result.code == 0 and python ~= '' then
      return python
    end
  end
end

vim.lsp.config('pyright', {
  before_init = function(_, config)
    local python = project_python(config.root_dir)
    if python then
      -- Change this table in place: the client keeps a reference to it, so a new
      -- table would never reach the server.
      config.settings.python = config.settings.python or {}
      config.settings.python.pythonPath = python
    end
  end,
})

-- pyright only speaks UTF-16, so make ruff match in the buffers they share.
vim.lsp.config('ruff', {
  capabilities = { general = { positionEncodings = { 'utf-16' } } },
})

-- Find the major version of the ESLint a project uses.
local function eslint_major_version(root)
  for dir in vim.fs.parents(root .. '/') do
    local path = dir .. '/node_modules/eslint/package.json'
    if vim.fn.filereadable(path) == 1 then
      local package = vim.json.decode(table.concat(vim.fn.readfile(path), '\n'))
      return tonumber(package.version:match('^%d+'))
    end
  end
end

-- ESLint 10 only has flat config and no longer exports the FlatESLint class that
-- the server loads when useFlatConfig is on, so it reports nothing unless this is off.
local eslint_before_init = vim.lsp.config.eslint.before_init
vim.lsp.config('eslint', {
  before_init = function(params, config)
    eslint_before_init(params, config)
    local major = config.root_dir and eslint_major_version(config.root_dir)
    if major and major >= 10 then
      config.settings.experimental = config.settings.experimental or {}
      config.settings.experimental.useFlatConfig = false
    end
  end,
})

vim.lsp.config('gopls', {
  settings = { gopls = { staticcheck = true } },
})

vim.lsp.config('rust_analyzer', {
  settings = { ['rust-analyzer'] = { check = { command = 'clippy' } } },
})

vim.lsp.enable({ 'gopls', 'pyright', 'ruff', 'rust_analyzer', 'ts_ls', 'eslint' })

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
})

-- Open the completion menu while typing, not only after characters like '.'.
local function complete_while_typing(client)
  local provider = client.server_capabilities.completionProvider
  provider.triggerCharacters = provider.triggerCharacters or {}
  if vim.tbl_contains(provider.triggerCharacters, 'a') then
    return
  end
  for char in ('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_'):gmatch('.') do
    table.insert(provider.triggerCharacters, char)
  end
end

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp_attach', { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)

    local function map(lhs, rhs)
      vim.keymap.set('n', lhs, rhs, { buffer = event.buf, silent = true })
    end

    map('<leader>md', vim.lsp.buf.definition)
    map('<leader>mD', function()
      vim.cmd.vsplit()
      vim.lsp.buf.definition()
    end)
    map('<leader>mg', vim.lsp.buf.type_definition)
    map('<leader>mr', vim.lsp.buf.rename)
    map('<leader>mn', vim.lsp.buf.references)
    map('<leader>mi', vim.lsp.buf.hover)
    map('<leader>gf', vim.lsp.buf.format)
    map('K', vim.lsp.buf.hover)

    -- pyright answers hover in Python files.
    if client.name == 'ruff' then
      client.server_capabilities.hoverProvider = false
    end

    if client:supports_method('textDocument/completion') then
      complete_while_typing(client)
      vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
    end
  end,
})
