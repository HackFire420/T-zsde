@echo off
cd /d "%~dp0"
py -m pip install -r requirements.txt
start "Weboldal" /min py -m http.server 8000 -d site
if not exist site\data\meta.json py frissit.py
start "" http://localhost:8000
py frissit.py --folyamatos
