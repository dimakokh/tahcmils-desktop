@echo off
setlocal
set "MINGW_BIN=%~dp0..\toolchain\mingw\mingw64\bin"
set "WIX_BIN=%~dp0..\toolchain\wix"
set "PATH=%MINGW_BIN%;%WIX_BIN%;%PATH%"
set "RUSTUP_TOOLCHAIN=stable-x86_64-pc-windows-gnu"
cd /d "%~dp0"
echo Using MinGW: %MINGW_BIN%
echo Using WiX: %WIX_BIN%
call npm run tauri build -- --target x86_64-pc-windows-gnu --bundles msi
endlocal & exit /b %ERRORLEVEL%
