" halo-forerunner-dark - Forerunner Dark variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-forerunner-dark'

lua << EOF
require('halo').setup({ variant = 'forerunner-dark' })
require('halo').load()
EOF
