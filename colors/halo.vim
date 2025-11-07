" halo.nvim - A colorscheme inspired by the Halo franchise
" Maintainer: wjpin
" License: MIT

" Clear any existing highlights
if exists('syntax_on')
  syntax reset
endif

" Set the colorscheme name
let g:colors_name = 'halo'

" Load the Lua module
lua << EOF
require('halo').load()
EOF
