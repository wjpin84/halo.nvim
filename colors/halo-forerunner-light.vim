" halo-forerunner-light - Forerunner Light variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-forerunner-light'

lua << EOF
require('halo').setup({ variant = 'forerunner-light' })
require('halo').load()
EOF
