if has("nvim")
  call plug#begin('~/.config/nvim/plugged')

  Plug 'zchee/deoplete-jedi'
  Plug 'Shougo/neco-vim'

  Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }

else
  call plug#begin('~/.config/nvim/plugged_vim')
  Plug 'tpope/vim-sensible'
endif

Plug 'bumaociyuan/vim-swift'
Plug 'eraserhd/vim-ios'
Plug 'dart-lang/dart-vim-plugin'

" programming
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'benekastah/neomake'
Plug 'tpope/vim-fugitive'
Plug 'junegunn/gv.vim'

" editing
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'
Plug 'ervandew/supertab'
Plug 'szw/vim-smartclose'

" navigating
Plug 'tpope/vim-vinegar'
Plug 'majutsushi/tagbar'
Plug 'mhinz/vim-grepper'
Plug 'Shougo/unite.vim'
Plug 'Shougo/junkfile.vim'
Plug 'tpope/vim-unimpaired'
Plug 'christoomey/vim-tmux-navigator'
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'junegunn/fzf.vim'

" linting
Plug 'dense-analysis/ale'

" vim interface
Plug 'frankier/neovim-colors-solarized-truecolor-only'

" python
" Plug 'davidhalter/jedi-vim', {'for': 'python'}
Plug 'hynek/vim-python-pep8-indent', {'for': 'python'}
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim', {'branch': 'main'}
Plug 'williamboman/mason-lspconfig.nvim', {'branch': 'main'}

" javascript
Plug 'tpope/vim-jdaddy'
Plug 'jelera/vim-javascript-syntax'
Plug 'maksimr/vim-jsbeautify'
Plug 'ternjs/tern_for_vim'

" misc
Plug 'Shougo/vimproc.vim', {'do': 'make'}
Plug 'sjl/vitality.vim'
Plug 'diepm/vim-rest-console', {'for': 'rest'}

" haskell
Plug 'dag/vim2hs', {'for': 'haskell'}
Plug 'eagletmt/ghcmod-vim', {'for': 'haskell'}
Plug 'eagletmt/neco-ghc', {'for': 'haskell'}

" golang
Plug 'fatih/vim-go', {'for': 'go', 'do': ':GoUpdateBinaries'}

" rust-lang
Plug 'rust-lang/rust.vim', {'for': 'rust'}
Plug 'racer-rust/vim-racer', {'for': 'rust'}

" html
Plug 'gregsexton/matchtag'
Plug 'mattn/emmet-vim'

" blade.php
Plug 'jwalton512/vim-blade'

" yaml
Plug 'Yggdroot/indentLine'
Plug 'pedrohdz/vim-yaml-folds'

" tabnine
"Plug 'codota/tabnine-nvim', { 'do': './dl_binaries.sh https://tabnine.stg-teeny-toes.cell.us.nr-ops.net/update' }

call plug#end()
