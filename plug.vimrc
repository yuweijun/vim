set nocompatible

filetype plugin indent on
syntax enable
set background=dark

set number
set hidden
set expandtab
set tabstop=2
set softtabstop=2
set shiftwidth=2

" 使用 silent! 防止未安装主题时启动报错中断
silent! colorscheme molokai

" 某些老旧终端（如 Mac Terminal.app）开启 termguicolors 可能导致主题全黑。
" 如果颜色异常，可以取消下面这行的注释。
" set termguicolors

let s:plug_vim = expand('~/.vim/source/plug.vim')
if filereadable(s:plug_vim)
  source ~/.vim/source/plug.vim
endif

let s:base_vim = expand('~/.vim/source/base.vim')
if filereadable(s:base_vim)
  source ~/.vim/source/base.vim
endif
