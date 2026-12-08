@echo off
cd /d "%~dp0"

echo ============================================
echo   KORUMA TAG - v223-stable
echo ============================================
echo.

echo === v242-stable tag (guncel HEAD = v242) ===
git tag -a v242-stable HEAD -m "Stabil v242: sac stogu m2 olarak girilir + 3. slot toplam duzenleme fix"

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
