" halo-covenant-light - Covenant Light variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-covenant-light'

lua << EOF
require('halo').setup({ variant = 'covenant-light' })
require('halo').load()
EOF
