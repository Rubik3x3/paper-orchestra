@echo off
rem Genera un paper sin la interfaz. Uso:
rem   generar_paper.bat CARPETA_MATERIALES [cvpr2025 o iclr2025] [graficos: true o false]
rem La carpeta tiene que tener idea_sparse.md y experimental_log.md (ver materiales_plantilla).
chcp 65001 >nul
cd /d "%~dp0"
set PYTHONUTF8=1
if "%~1"=="" (
  echo Uso: generar_paper.bat CARPETA_MATERIALES [cvpr2025 o iclr2025] [true o false]
  pause
  exit /b 1
)
set "TEMPLATE=%~2"
if "%TEMPLATE%"=="" set "TEMPLATE=cvpr2025"
set "PLOT=%~3"
if "%PLOT%"=="" set "PLOT=false"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "STAMP=%%i"
set "OUT=paper_output_%STAMP%"
set "IMG=gemini-3-pro-image-preview"
if exist .env for /f "tokens=1,* delims==" %%a in ('findstr /b "IMAGE_MODEL_NAME=" .env') do if not "%%b"=="" set "IMG=%%b"
.venv\Scripts\python -u paper_writing_cli.py --raw_materials_dir "%~1" --latex_template_dir "templates\%TEMPLATE%" --output_dir "%OUT%" --use_plotting %PLOT% --image_model_name "%IMG%"
echo.
echo Resultado en la carpeta %OUT%
pause
