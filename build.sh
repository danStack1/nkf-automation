#!/bin/sh
# Builds index.html (one self-contained file) from src/app.html + vendor/pdf-lib.min.js + the blank NKF chit.
cd "$(dirname "$0")"
python3 - <<'PY'
import base64
t=open('src/app.html').read()
t=t.replace('/*PDFLIB*/',open('vendor/pdf-lib.min.js').read().replace('</script>','<\\/script>'))
t=t.replace('/*PDFB64*/',base64.b64encode(open('assets/nkf-blank-chit.pdf','rb').read()).decode())
open('index.html','w').write(t)
PY
