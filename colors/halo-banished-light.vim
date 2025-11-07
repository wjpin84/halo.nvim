" halo-banished-light - Banished Light variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-banished-light'

lua << EOF
require('halo').setup({ variant = 'banished-light' })
require('halo').load()
EOF
