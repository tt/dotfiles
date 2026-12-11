set nocompatible

if (has("termguicolors"))
  set termguicolors
  colorscheme catppuccin_frappe
endif
"
"\ 'colorscheme': 'solarized',
let g:lightline = {
      \ 'colorscheme': 'catppuccin_frappe'
      \ }

if executable('fzf')
  set rtp+=/opt/homebrew/opt/fzf
  set rtp+=/usr/local/opt/fzf
  "system('uname')
else
  packadd fzf
end

" https://vi.stackexchange.com/questions/25086/vim-hangs-when-i-open-a-typescript-file/28721#28721?newreg=b7e9e7a35a2e4ee8806d1900d1c07455
" https://stackoverflow.com/a/72231901
set regexpengine=0
syntax on
filetype plugin indent on
set hlsearch
set laststatus=2
set number
set noshowmode
let mapleader = ","
map <Leader>f :Files<CR>
map <C-p> :Files<CR>
map <C-t> :Buffers<CR>
let g:fzf_tags_command = 'ctags -R'

imap jj <Esc>

" Tab navigation
nmap th :tabfirst<CR>
nmap tj :tabnext<CR>
nmap tk :tabprev<CR>
nmap tl :tablast<CR>
nmap tt :tabedit<Space>
nmap tn :tabnew<Space>

" " ~/.vim/ftplugin/typescript.vim
" setlocal regexpengine=2
