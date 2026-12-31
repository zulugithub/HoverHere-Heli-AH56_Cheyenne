@echo off
REM Unpacks the Photoshop files of this repository: <name>.psd.7z (or <name>.psd.7z.001, ...) -> <name>.psd.
REM Existing .psd files are kept (7z -aos). Written by HoverHere create_repositories.py.
REM Usage: unzip_psds.bat [/nopause]
setlocal EnableExtensions
set "SEVENZIP="
for %%Z in (7z.exe) do if not "%%~$PATH:Z"=="" set "SEVENZIP=%%~$PATH:Z"
if not defined SEVENZIP if exist "%ProgramFiles%\7-Zip\7z.exe" set "SEVENZIP=%ProgramFiles%\7-Zip\7z.exe"
if not defined SEVENZIP if exist "%ProgramFiles(x86)%\7-Zip\7z.exe" set "SEVENZIP=%ProgramFiles(x86)%\7-Zip\7z.exe"
set /a FAILED=0
if not defined SEVENZIP (
    echo ERROR: 7-Zip not found, install it from https://www.7-zip.org
    set /a FAILED=1
    goto finish
)
for /r "%~dp0" %%F in (*.psd.7z *.psd.7z.001) do (
    echo %%~nxF
    "%SEVENZIP%" x -aos -bso0 -bsp0 -o"%%~dpF." "%%F"
    if errorlevel 1 set /a FAILED+=1
)
echo %FAILED% archives failed
:finish
if /i not "%~1"=="/nopause" pause
if not "%FAILED%"=="0" exit /b 1
exit /b 0
