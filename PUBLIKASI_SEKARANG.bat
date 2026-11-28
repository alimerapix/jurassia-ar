@echo off
title Mempublikasikan Jurassia AR ke GitHub...
cd /d "%~dp0"
echo ==========================================================
echo        MEMPROSES UPLOAD JURASSIA AR KE GITHUB...
echo ==========================================================
echo.
echo Sedang mengunggah ke https://github.com/alimerapix/jurassia-ar ...
echo (Jika jendela browser muncul, silakan klik 'Sign in with your browser')
echo.
git push -u origin main
echo.
if %errorlevel% neq 0 (
    echo [!] Terjadi kendala saat push. Pastikan koneksi internet lancar dan Anda telah login.
) else (
    echo ==========================================================
    echo [+] SUKSES BESAR! Seluruh project telah terunggah ke GitHub!
    echo ==========================================================
    echo.
    echo Langkah Terakhir Mengaktifkan Web:
    echo 1. Buka browser: https://github.com/alimerapix/jurassia-ar/settings/pages
    echo 2. Pada 'Branch', pilih 'main' dan '/ (root)', lalu klik 'Save'.
    echo 3. Web siap dibuka di: https://alimerapix.github.io/jurassia-ar/
)
echo.
pause
