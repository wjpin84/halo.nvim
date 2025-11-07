" halo-unsc-dark - UNSC Dark variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-unsc-dark'

lua << EOF
require('halo').setup({ variant = 'unsc-dark' })
require('halo').load()
EOF
