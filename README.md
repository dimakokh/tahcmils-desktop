# TahcMils Desktop (Tauri)

Полный сайт TahcMils в окне Windows. **Все** запросы к SlimChat идут напрямую
через нативный Tauri HTTP-клиент — CORS в WebView не применяется. Настроек
прокси и зеркал в интерфейсе нет. Единственный встроенный «прокси» — локальная
Rust-часть для почты/аватарок MilsAnon (`api.mail.tm`).

## Архитектура

- `frontend/` — копия `public/` веб-сайта (полный интерфейс, все страницы).
- `frontend/tauri-init.js` — подменяет `window.fetch`:
  - `/api/x` и `/api/anon/...` → Rust-команда `anon_op` (только анонимная почта
    и аватарки);
  - **все остальные** `/api/*`, `/uploads/*` и абсолютные URL API → напрямую
    `https://slimchat.me/...` через Tauri HTTP (без CORS).
- `frontend/js/config.js` — API захардкоден на `https://slimchat.me/api`,
  setter `API` игнорирует любые попытки изменить адрес (в т.ч. из старых сессий).
- `frontend/js/pages/login.js` и `settings.js` — поля «Свой сервер / резервные
  API» удалены.
- `src-tauri/src/lib.rs` — Rust-команды `anon_op`, `anon_new_mailbox`,
  `anon_read_code` (mail.tm).

## Сборка

Нужны Node.js, Rust и WebView2 Runtime. Компилятор **не требует Visual Studio**:
используется портативный MinGW-w64 (GCC) из `../toolchain/mingw`.

```bat
npm install
build-gnu.cmd         :: сборка NSIS-установщика через GNU-таргет
build-msi.cmd         :: сборка MSI (нужен WiX из ../toolchain/wix)
```

Для разработки (в обычном `cmd` в этой папке):

```bat
set PATH=C:\Users\kokha\Downloads\akisa\toolchain\mingw\mingw64\bin;%PATH%
set RUSTUP_TOOLCHAIN=stable-x86_64-pc-windows-gnu
npm run tauri dev -- --target x86_64-pc-windows-gnu
```

Готовые установщики (NSIS и MSI) скопированы в `releases/`, там же `SHA256SUMS.txt`.
Оригиналы лежат в `src-tauri/target/x86_64-pc-windows-gnu/release/bundle/`.
Сборка `msi` требует WiX Toolset из `../toolchain/wix`.

## Важно

- Сайт в десктопе — автономная копия; после изменений в `tahcmils/public/` нужно
  выполнить `sync-frontend.cmd` (он не перезаписывает `tauri-init.js`).
- WebSocket (`wss://slimchat.me/ws`) идёт через WebView2 напрямую, без подмены.
  Ghost-режим умеет polling, если socket недоступен.
- Для реальной работы MilsAnon нужен доступ к `https://api.mail.tm` (IPv4).

## Repositories
- Desktop (this repo): Windows installers in `releases/` (`*.exe` / `*.msi`) + Tauri sources.
- Android WebView shell: https://github.com/dimakokh/tahcmils-webapk
- Native Android app: https://github.com/dimakokh/tahcmils-android

