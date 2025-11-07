" halo.vim - Halo colorscheme plugin initialization
" Maintainer: wjpin
" License: MIT

" Prevent loading file twice
if exists('g:loaded_halo')
  finish
endif
let g:loaded_halo = 1

" Save user coptions
let s:save_cpo = &cpo
set cpo&vim

" Commands
command! -nargs=0 HaloCompile lua require('halo').compile()
command! -nargs=0 HaloClean lua require('halo').clean()

" Restore user coptions
let &cpo = s:save_cpo
unlet s:save_cpo
