@echo off
cd /d "%~dp0"

echo ============================================
echo   KORUMA TAG - v223-stable
echo ============================================
echo.

echo === v246-stable tag (guncel HEAD = v246) ===
git tag -a v246-stable HEAD -m "Stabil v246: BIRLESIK - GitHub v242-v245 (logo, cihaz kilidi) + yerel v240-v242 (rapor/Excel stok ayrimi, sac m2)"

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
