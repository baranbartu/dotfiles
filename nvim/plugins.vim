call plug#begin('~/.config/nvim/plugged')

" programming
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'tpope/vim-fugitive'
Plug 'junegunn/gv.vim'

" lsp
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim', {'branch': 'main'}
Plug 'williamboman/mason-lspconfig.nvim', {'branch': 'main'}

" editing
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'
Plug 'szw/vim-smartclose'

" navigating
Plug 'tpope/vim-vinegar'
Plug 'majutsushi/tagbar'
Plug 'mhinz/vim-grepper'
Plug 'Shougo/junkfile.vim'
Plug 'tpope/vim-unimpaired'
Plug 'christoomey/vim-tmux-navigator'
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'junegunn/fzf.vim'

" vim interface
Plug 'frankier/neovim-colors-solarized-truecolor-only'

" python
Plug 'hynek/vim-python-pep8-indent', {'for': 'python'}

" golang
Plug 'fatih/vim-go', {'for': 'go', 'do': ':GoUpdateBinaries'}

" rust-lang
Plug 'rust-lang/rust.vim', {'for': 'rust'}

call plug#end()
