@echo off
rem Instala PaperOrchestra en Windows: crea el entorno de Python, instala las librerias y prepara el .env.
rem Se ejecuta una sola vez (doble clic). Requiere Python 3.12 y MiKTeX instalados antes.
chcp 65001 >nul
cd /d "%~dp0"
echo === Instalando PaperOrchestra ===
echo.

set "PY="
py -3.12 --version >nul 2>nul && set "PY=py -3.12"
if not defined PY python --version >nul 2>nul && set "PY=python"
if not defined PY (
  echo [ERROR] No encontre Python. Instala Python 3.12 desde https://www.python.org/downloads/
  echo         y marca la casilla "Add python.exe to PATH". Despues volve a ejecutar este archivo.
  pause
  exit /b 1
)
echo Python encontrado:
%PY% --version

if not exist .venv\Scripts\python.exe (
  echo Creando el entorno de Python...
  %PY% -m venv .venv || goto :error
)
echo Instalando librerias, puede tardar unos minutos...
.venv\Scripts\python -m pip install --upgrade pip >nul
.venv\Scripts\python -m pip install -r requirements.txt || goto :error

if not exist .env (
  copy .env.example .env >nul
  echo Cree el archivo .env: se va a abrir para que pegues tu clave de Gemini.
  start notepad .env
)

where pdflatex >nul 2>nul || (
  echo.
  echo [AVISO] No encontre LaTeX. Instala MiKTeX desde https://miktex.org/download
  echo         y en la instalacion elegi "Install missing packages on-the-fly: Yes".
)
echo.
echo === Listo. Para usarlo, doble clic en abrir_interfaz.bat ===
pause
exit /b 0

:error
echo.
echo [ERROR] La instalacion fallo. Revisa el mensaje de arriba.
pause
exit /b 1
