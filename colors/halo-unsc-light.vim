" halo-unsc-light - UNSC Light variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-unsc-light'

lua << EOF
require('halo').setup({ variant = 'unsc-light' })
require('halo').load()
EOF
