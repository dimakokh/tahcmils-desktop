@echo off
setlocal
set "MINGW_BIN=%~dp0..\toolchain\mingw\mingw64\bin"
set "PATH=%MINGW_BIN%;%PATH%"
set "RUSTUP_TOOLCHAIN=stable-x86_64-pc-windows-gnu"
cd /d "%~dp0"
echo Using MinGW: %MINGW_BIN%
call npm run tauri build -- --target x86_64-pc-windows-gnu --bundles nsis
endlocal & exit /b %ERRORLEVEL%
