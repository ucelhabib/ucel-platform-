@echo off
cd /d "%~dp0"

echo ============================================
echo   KORUMA TAG - v223-stable
echo ============================================
echo.

echo === v241-stable tag (guncel HEAD = v241) ===
git tag -a v241-stable HEAD -m "Stabil v241: Excel satin alinan/stok ayrimi + toplam kolon kaymasi fix + v240 rapor ayrimi"

echo === Tag'i uzak repoya push et ===
git push origin --tags

echo.
echo === Tum stabil tag'ler ===
git tag -l "v2*-stable"
echo.
echo Acil geri donus:
echo   git reset --hard v222-stable
echo   git push --force origin main
echo.
pause
