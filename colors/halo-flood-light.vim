" halo-flood-light - Flood Light variant

if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'halo-flood-light'

lua << EOF
require('halo').setup({ variant = 'flood-light' })
require('halo').load()
EOF

