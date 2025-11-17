@echo off
echo === Configurare Git ===
echo.

echo Configurare actuala:
git config --global user.name
git config --global user.email
echo.

echo Setare configurare Git...
echo.

set /p name="Introduceti numele dvs (sau apasati Enter pentru 'Alex Student'): "
if "%name%"=="" set name=Alex Student

set /p email="Introduceti email-ul dvs (sau apasati Enter pentru 'alex.student@example.com'): "
if "%email%"=="" set email=alex.student@example.com

git config --global user.name "%name%"
git config --global user.email "%email%"

echo.
echo === Configurare completa ===
echo.

echo Configurare verificata:
git config --global user.name
git config --global user.email
echo.

echo Lista completa configurare (user.*):
git config --list | findstr user
echo.

echo Configurarea Git este completa!
echo.
echo Faceți captură de ecran și salvați ca: screenshots\01-git-config.png
echo.
pause

