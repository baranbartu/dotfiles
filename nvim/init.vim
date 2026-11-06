" ========== Vim Basic Settings ============="
source ~/.config/nvim/plugins.vim

set modelines=0

set noswapfile

noremap H ^
noremap L $
vnoremap L g_

"TAB settings.
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab

" More Common Settings.
set showmode
set showcmd
set hidden
set visualbell

set ttyfast

set re=1
set synmaxcol=300
set nocursorcolumn
set nocursorline

set norelativenumber

set undofile
set lazyredraw
set matchtime=3

"Settings for Searching and Moving
set ignorecase
set smartcase
set showmatch
set hlsearch

" Make Vim to handle long lines nicely.
set wrap
set textwidth=99
set colorcolumn=100

set completeopt=menu,menuone,noinsert,noselect

" To  show special characters in Vim
set listchars=tab:▸\ ,eol:¬

" enable folding
set foldmethod=indent
set foldlevel=99

" Set title to window
set title

" Make pasting done without any indentation break."
" set pastetoggle=<F3>
if exists('&pastetoggle')
  try
    set pastetoggle=<F3>
  catch /^Vim\%((\a\+)\)\=:E519/
    " Key not supported in this terminal – skip
  endtry
endif

" Make Vim able to edit crontab files again.
set backupskip=/tmp/*,/private/tmp/*"

" Wildmenu completion "
set wildmode=full
set wildignore+=.hg,.git,.svn " Version Controls"
set wildignore+=*.aux,*.out,*.toc "Latex Indermediate files"
set wildignore+=*.jpg,*.bmp,*.gif,*.png,*.jpeg "Binary Imgs"
set wildignore+=*.o,*.obj,*.exe,*.dll,*.manifest "Compiled Object files"
set wildignore+=*.spl "Compiled speolling world list"
set wildignore+=*.sw? "Vim swap files"
set wildignore+=*.DS_Store "OSX SHIT"
set wildignore+=*.luac "Lua byte code"
set wildignore+=*.pyc "Python Object codes"
set wildignore+=*.orig "Merge resolution files"
set wildignore+=*.beam
set wildignore+=build
set wildignore+=static
set wildignore+=tmp
set wildignore+=**/node_modules/**
set wildignore+=*.class
set wildignore+=.stack-work
set wildignore+=**/bower_components/**

set path+=**

set dir=~/.nvimtmp
set undodir=~/.nvimtmp

set suffixesadd+=.html
set suffixesadd+=.vim
set suffixesadd+=.py
set suffixesadd+=.rs
set suffixesadd+=.hs
set suffixesadd+=.md
set suffixesadd+=.txt
set suffixesadd+=.todo

" Removing scrollbars
if has("gui_running")
  set guitablabel=%-0.12t%M
  set guioptions-=T
  set guioptions-=r
  set guioptions-=L
  set guioptions+=a
  set guioptions-=m
  set guifont=Fira\ Code:h12
endif

" Special Settings for Consoles
" if !has("gui_running")
"   set t_Co=256
" endif

set termguicolors
if $ITERM_PROFILE =~? 'light'
  set background=light
else
  set background=dark
endif
 "colorscheme solarized8_dark
"colorscheme solarized
"colorscheme busierbee
"colorscheme zekzekus
colorscheme bbd

syntax sync minlines=256
highlight clear VertSplit

" make vim to autoresize its windows after resize
augroup file_operation
  autocmd!
  autocmd VimResized * :wincmd =
augroup END

" Make Sure that Vim returns to the same line when we reopen a file"
function! FindLatestPosition()
  if &ft =~ 'gitcommit'
    return
  endif
  if line("'\"") > 0 && line("'\"") <= line("$") |
    execute 'normal! g`"zvzz' |
  endif
endfunction
augroup line_return
  autocmd!
  autocmd BufReadPost * call FindLatestPosition()
augroup END

augroup programming_au
  autocmd!
  autocmd FileType ruby,vim,jade,stylus setlocal ts=2 sts=2 sw=2
  autocmd FileType javascript,typescript,lua setlocal ts=2 sts=2 sw=2
  autocmd FileType html,htmldjango setlocal nowrap ts=2 sts=2 sw=2
  autocmd FileType sh,zsh setlocal ts=2 sts=2 sw=2 expandtab
  autocmd FileType snippet,snippets setlocalocal noexpandtab
  autocmd BufEnter *.rss,*.atom,*.odrl setf xml
  autocmd BufEnter *.pkb,*.pks,*.tpb,*.tps,*.prc set ft=plsql
  autocmd BufEnter plsql setlocal ts=2 sts=2 sw=2
  autocmd BufEnter volofile setf javascript
  " autocmd FileType python set ft=python.django " For SnipMate
  autocmd FileType html set ft=htmldjango " For SnipMate
augroup END

let g:netrw_liststyle=3

" ========== Plugin Settings =========="

let g:UltiSnipsExpandTrigger="<C-j>"
let g:UltiSnipsJumpForwardTrigger="<c-b>"
let g:UltiSnipsJumpBackwardTrigger="<c-z>"

let g:junkfile#directory = expand('~/.nvimtmp/cache/junk')

augroup omni
  autocmd!
  autocmd FileType css setlocal omnifunc=csscomplete#CompleteCSS
  autocmd FileType html,markdown setlocal omnifunc=htmlcomplete#CompleteTags
  autocmd FileType xml setlocal omnifunc=xmlcomplete#CompleteTags
augroup END

let g:tagbar_type_rust = {
    \ 'ctagstype' : 'rust',
    \ 'kinds' : [
        \'T:types,type definitions',
        \'f:functions,function definitions',
        \'g:enum,enumeration names',
        \'s:structure names',
        \'m:modules,module names',
        \'c:consts,static constants',
        \'t:traits,traits',
        \'i:impls,trait implementations',
    \]
    \}

" vim-go: keep :GoTest, :GoBuild and format-on-save; LSP features come from lua/lsp.lua
let g:go_gopls_enabled = 0
let g:go_code_completion_enabled = 0
let g:go_def_mapping_enabled = 0
let g:go_doc_keywordprg_enabled = 0
let g:go_fmt_command = 'goimports'
let g:go_imports_mode = 'goimports'

" smartclose
let g:smartclose_set_default_mapping = 0

if has("nvim")
  let g:python_host_skip_check=1
  let g:python3_host_skip_check=1
  let g:python_host_prog = $HOME . '/.virtualenvs/neovim2/bin/python'
  let g:python3_host_prog = $HOME . '/.virtualenvs/neovim3/bin/python'

  set clipboard+=unnamedplus

  let $NVIM_TUI_ENABLE_CURSOR_SHAPE=1

  " let g:jedi#auto_initialization = 0
  " let g:jedi#completions_enabled = 0
else
  " let g:jedi#auto_initialization = 1
  " let g:jedi#popup_on_dot = 0

  set clipboard+=unnamed
  set mouse=a

  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
endif

let g:fzf_command_prefix = 'FF'
let g:fzf_layout = { 'down': '~20%' }
set number

if filereadable(glob("~/.config/nvim/keybindings.vim"))
  source ~/.config/nvim/keybindings.vim
endif

" yaml
autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab

set foldlevelstart=20

" https://jameschambers.co.uk/vim-typescript-slow
" Temporary solution for slow typescript syntax highlighting issue
set re=0

lua require('lsp')

"lua << EOF
"local tabnine_enterprise_host = "https://tabnine.stg-teeny-toes.cell.us.nr-ops.net"
"
"require('tabnine').setup({
"  disable_auto_comment = true,
"  accept_keymap = "<C-o>",
"  dismiss_keymap = "<C-]>",
"  debounce_ms = 800,
"  suggestion_color = { gui = "#808080", cterm = 244 },
"  codelens_color = { gui = "#808080", cterm = 244 },
"  codelens_enabled = true,
"  exclude_filetypes = { "TelescopePrompt", "NvimTree" },
"  log_file_path = nil,
"  tabnine_enterprise_host = tabnine_enterprise_host,
"  ignore_certificate_errors = false,
"})
"EOF
