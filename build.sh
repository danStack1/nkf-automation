#!/bin/sh
# Builds index.html (one self-contained file) from src/app.html + vendor/pdf-lib.min.js + the blank NKF chit.
cd "$(dirname "$0")"
# On Windows "python3" can be a Microsoft Store placeholder, so fall back to "python".
PY=python3
$PY -c '' >/dev/null 2>&1 || PY=python
$PY - <<'PY'
import base64
def read(p): return open(p,encoding='utf-8').read()
t=read('src/app.html')
t=t.replace('/*PDFLIB*/',read('vendor/pdf-lib.min.js').replace('</script>','<\\/script>'))
t=t.replace('/*PDFB64*/',base64.b64encode(open('assets/nkf-blank-chit.pdf','rb').read()).decode())
t=t.replace('/*LOGOB64*/',base64.b64encode(open('assets/logo.png','rb').read()).decode())
open('index.html','w',encoding='utf-8',newline='\n').write(t)
PY
