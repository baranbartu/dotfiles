" Changing Leader Key
nnoremap <Space> <nop>
let mapleader = ","
let maplocalleader = "\,"

function! s:general_bindings()
	" vim handles long lines nicely with these
	nnoremap j gj
	nnoremap k gk

	" files
	nmap <leader>ft <ESC>:TagbarToggle<cr>
	nmap <leader>fs <ESC>:w<cr>
	nnoremap <silent> <leader>gb <ESC>:Git blame<cr>
	nnoremap <silent> <leader>ff :FFFiles<cr>
	nnoremap <silent> <leader>fg :FFGFiles?<cr>
	nnoremap <leader>fj :<C-u>call junkfile#open(strftime('%Y-%m-%d-%H%M%S.'))<cr>
	" to remove white space from a file.
	nnoremap <leader>fW :%s/\s\+$//<cr>:let @/=''<CR>

	" buffers
	nnoremap <silent> <leader>bb :FFBuffers<cr>
	nnoremap <leader><tab> :b#<CR>

	" search
	nnoremap n nzzzv
	nnoremap N Nzzzv
	nnoremap <leader>ss :Grepper -tool rg -quickfix -open -switch -nojump -prompt<cr>
	nnoremap <leader>sS :Grepper -side -tool rg -prompt<cr>
	nnoremap <silent><BS> :noh<cr>
	nmap sg  <plug>(GrepperOperator)
	xmap sg  <plug>(GrepperOperator)
	nnoremap <leader>* :Grepper -tool rg -cword -noprompt<cr>

	" for browsing the input history
	cnoremap <c-n> <down>
	cnoremap <c-p> <up>

	nmap - <Plug>VinegarVerticalSplitUp

	" misc
	nnoremap <tab> %
	vnoremap <tab> %

	" Select just pasted text.
	nnoremap <leader>V V`]

	" registers, lines, grep and tags
	nnoremap <silent> <leader>r :<C-u>registers<cr>
	nnoremap <silent> <leader>l :FFBLines<cr>
	nnoremap <silent> <leader>L :FFLines<cr>
	nnoremap <leader>/ :FFRg<space>
	nnoremap <silent> <leader>y :FFBTags<cr>
	nnoremap <silent> <leader>Y :FFTags<cr>

	" quit
	nnoremap <silent><leader>Q :SmartClose<cr>
	vnoremap <silent><leader>Q :SmartClose<cr>
	nnoremap <silent><leader>q :bd<cr>

	" Show syntax highlighting groups for word under cursor
	nmap <C-S-P> :call <SID>SynStack()<CR>
	function! <SID>SynStack()
		if !exists("*synstack")
			return
		endif
		echo map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")')
	endfunc

	" toggle background (actually toggle color scheme)
	nnoremap  cob :<c-u>exe "colors" (g:colors_name =~# "dark"
			\ ? substitute(g:colors_name, 'dark', 'light', '')
			\ : substitute(g:colors_name, 'light', 'dark', '')
			\ )<cr>

  inoremap <expr> <C-j> pumvisible() ? "\<C-N>" : "\<C-j>"
  inoremap <expr> <C-k> pumvisible() ? "\<C-P>" : "\<C-k>"
  inoremap <expr> <Tab> pumvisible() ? "\<C-N>" : "\<Tab>"
  inoremap <expr> <S-Tab> pumvisible() ? "\<C-P>" : "\<S-Tab>"
endfunction

augroup bindings
	autocmd!
	autocmd VimEnter * call s:general_bindings()
augroup END

nnoremap <silent><bs> :nohlsearch<CR>

function! s:delete_current_file()
  " Get the current file path
  let current_file = expand("%")
  " Print the file name
  echo 'Current file is being deleted: ' . current_file
  " Confirm deletion
  if input('Delete ' . current_file . '? (y/n): ') ==? 'y'
    " Delete the file
    call delete(current_file)
    " Delete the buffer
    bdelete!
  endif
endfunction

nnoremap <silent> <leader>df :call <SID>delete_current_file()<CR>

noreabbrev ipdb __import__("ipdb").set_trace()
