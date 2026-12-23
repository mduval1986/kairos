@echo off
cd /d "%~dp0"
echo ============================================
echo   Kairos - serveur local http://localhost:8000
echo   Laisse cette fenetre ouverte, puis ouvre
echo   http://localhost:8000/index.html dans ton navigateur
echo   (Ctrl+C ou fermer la fenetre pour arreter)
echo ============================================
where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server 8000
  goto :eof
)
where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server 8000
  goto :eof
)
echo.
echo Python n'a pas ete trouve sur cet ordinateur.
echo Installe Python depuis le Microsoft Store (cherche "Python 3")
echo ou depuis https://www.python.org/downloads/ , puis relance ce fichier.
pause
