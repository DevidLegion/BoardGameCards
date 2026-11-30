@echo off
setlocal
cd /d "%~dp0"
title Board Game Cards - Windows EXE builder
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"
set "PYTHON="
where py >nul 2>nul
if not errorlevel 1 set "PYTHON=py -3"
if not defined PYTHON set "PYTHON=python"
%PYTHON% -c "import sys,struct; assert sys.platform=='win32' and struct.calcsize('P')==8 and (3,10) <= sys.version_info[:2] <= (3,14)" >nul 2>nul
if errorlevel 1 goto python_error

echo [1/4] Creating isolated build environment...
if not exist ".build-venv\Scripts\python.exe" %PYTHON% -m venv .build-venv
if errorlevel 1 goto failed
set "VPY=%~dp0.build-venv\Scripts\python.exe"
"%VPY%" -c "import sys,struct; assert sys.platform=='win32' and struct.calcsize('P')==8 and (3,10) <= sys.version_info[:2] <= (3,14)" >nul 2>nul
if errorlevel 1 goto failed

echo [2/4] Installing build dependencies...
"%VPY%" -m pip install --disable-pip-version-check -r requirements.txt "pyinstaller>=6.11,<7"
if errorlevel 1 goto failed

echo [3/4] Building single-file executable...
"%VPY%" -m PyInstaller --noconfirm --clean --onefile --console --noupx --name BoardGameCards --add-data "index.html:." --add-data "language_data.json:." --add-data "demo.json:." --collect-all reportlab app.py
if errorlevel 1 goto failed
if not exist "dist\BoardGameCards.exe" goto failed

echo [4/4] Testing compiled executable (no internet needed for this test)...
"dist\BoardGameCards.exe" --self-test
if errorlevel 1 goto test_failed

echo.
echo SUCCESS: %~dp0dist\BoardGameCards.exe
echo Share only BoardGameCards.exe. Recipients do not need Python.
start "" explorer.exe "%~dp0dist"
pause
exit /b 0

:python_error
echo This builder requires 64-bit Python 3.10-3.14 for Windows.
echo Install from https://www.python.org/downloads/ then try again.
echo Only the person building the EXE needs Python.
pause
exit /b 1

:test_failed
echo The executable was built but did not pass the self-test.
echo Do not distribute it yet. Save the error message for troubleshooting.
pause
exit /b 1

:failed
echo Build failed. Check the error above and your internet connection.
echo If the build environment is damaged, remove .build-venv and retry.
pause
exit /b 1
