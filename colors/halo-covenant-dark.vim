" halo-covenant-dark - Covenant Dark variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-covenant-dark'

lua << EOF
require('halo').setup({ variant = 'covenant-dark' })
require('halo').load()
EOF
