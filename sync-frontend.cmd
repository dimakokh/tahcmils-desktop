@echo off
rem Синхронизировать фронтенд десктопа с сайтом tahcmils/public.
rem Наши десктопные правки НЕ перезаписываются:
rem   tauri-init.js, config.js, pages/login.js, pages/settings.js.
setlocal
set SRC=C:\Users\kokha\Downloads\tahcmils\public
set DST=%~dp0frontend

echo Копирую %SRC% -^> %DST%
robocopy "%SRC%" "%DST%" /E /XD .git /XF tauri-init.js config.js login.js settings.js /NFL /NDL /NJH /NJS /NP
if errorlevel 8 (
  echo Ошибка robocopy: %errorlevel%
  exit /b %errorlevel%
)

echo Готово. Десктопные файлы (config.js, login.js, settings.js, tauri-init.js) сохранены.
