@echo off
rem Abre la interfaz web de PaperOrchestra en el navegador (http://localhost:8501).
rem Para cerrarla, cerrar esta ventana negra.
chcp 65001 >nul
cd /d "%~dp0"
rem UTF-8 mode: sin esto Python en Windows lee y escribe los archivos en otra codificacion y falla con acentos.
set PYTHONUTF8=1
if not exist .venv\Scripts\python.exe (
  echo Primero ejecuta instalar.bat
  pause
  exit /b 1
)
echo Abriendo PaperOrchestra en el navegador... (no cierres esta ventana mientras lo uses)
start "" /b cmd /c "timeout /t 6 >nul & start http://localhost:8501"
.venv\Scripts\python -m streamlit run frontend\app.py --server.headless true --browser.gatherUsageStats false
pause
