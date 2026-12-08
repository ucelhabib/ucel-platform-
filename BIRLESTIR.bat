@echo off
cd /d "%~dp0"

echo ==========================================================
echo   GUVENLI BIRLESTIRME - GitHub'daki degisiklikleri indir
echo   (Hicbir sey GONDERMEZ, hicbir sey SILMEZ)
echo ==========================================================
echo.

if exist ".git\index.lock" del /F /Q ".git\index.lock" 2>nul
if exist ".git\HEAD.lock" del /F /Q ".git\HEAD.lock" 2>nul

echo === 1/3: GitHub'daki degisiklikler indiriliyor ve birlestiriliyor ===
git pull --no-rebase --no-edit origin main
echo.

echo === 2/3: Durum ===
git status --short
echo.

echo === 3/3: Cakisan dosyalar (bos ise temiz birlesti) ===
git diff --name-only --diff-filter=U
echo.
echo ==========================================================
echo   BITTI - Claude'a "birlestirdim" de, gonderme sonra
echo ==========================================================
pause
