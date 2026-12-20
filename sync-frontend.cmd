@echo off
rem Синхронизировать фронтенд десктопа/WebAPK с сайтом tahcmils/public.
rem Наши правки НЕ перезаписываются:
rem   index.html, tauri-init.js, config.js, login.js, settings.js,
rem   app.js, dialogs.js, anon.js, material-extra.css.
setlocal
set SRC=C:\Users\kokha\Downloads\tahcmils\public
set DST=%~dp0frontend

echo Копирую %SRC% -^> %DST%
robocopy "%SRC%" "%DST%" /E /XD .git /XF index.html tauri-init.js config.js login.js settings.js app.js dialogs.js anon.js material-extra.css /NFL /NDL /NJH /NJS /NP
if errorlevel 8 (
  echo Ошибка robocopy: %errorlevel%
  exit /b %errorlevel%
)

echo Готово. Локальные правки frontend сохранены.
endlocal
