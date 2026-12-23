@echo off
cd /d "%~dp0"
title Kairos - serveur local
echo ================================================
echo   Kairos demarre...
echo   Ton navigateur va s'ouvrir tout seul sur
echo   http://localhost:8000/index.html
echo   Laisse cette fenetre ouverte pendant l'utilisation.
echo   (Fermer cette fenetre = arreter Kairos)
echo ================================================

rem Ouvre le navigateur 2 secondes apres le lancement du serveur
start "" cmd /c "timeout /t 2 /nobreak >nul & start "" http://localhost:8000/index.html"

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
