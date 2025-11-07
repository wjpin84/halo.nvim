" halo-flood-dark - Flood Dark variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-flood-dark'

lua << EOF
require('halo').setup({ variant = 'flood-dark' })
require('halo').load()
EOF
