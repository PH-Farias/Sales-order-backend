// Lint CDS/JS do projeto (eslint + plugin CAP).
import cds from '@sap/cds/eslint.config.mjs'
import cdsPlugin from '@sap/eslint-plugin-cds'

export default [ ...cds.recommended, cdsPlugin.configs.recommended ]
