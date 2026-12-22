@echo off
set "PROJECT=%~dp0RAZA-RICE-STORE"
if not exist "%PROJECT%\index.html" (
  echo RAZA-RICE-STORE folder was not found beside this BAT file.
  pause
  exit /b 1
)
where code >nul 2>nul
if %errorlevel%==0 (
  code "%PROJECT%"
) else (
  start "" "%PROJECT%"
  echo VS Code command was not found. Open VS Code and choose File ^> Open Folder.
  pause
)
