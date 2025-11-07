" halo-banished-dark - Banished Dark variant
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-banished-dark'

lua << EOF
require('halo').setup({ variant = 'banished-dark' })
require('halo').load()
EOF
