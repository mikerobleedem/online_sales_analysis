@echo off
echo === Creare Fisier Student Note ===
echo.

cd ..\my-first-repo

if not exist . (
    echo Eroare: Directorul my-first-repo nu exista!
    echo Rulati mai intai clone_repo.bat
    pause
    exit /b
)

echo IMPORTANT: Inlocuiti FIRST_NAME_LAST_NAME cu numele dvs real!
echo.
set /p name="Introduceti numele dvs complet (ex: Alex_Popescu): "
if "%name%"=="" (
    echo Numele nu poate fi gol!
    pause
    exit /b
)

set /p date_input="Introduceti data curenta (YYYY-MM-DD) sau apasati Enter pentru data de azi: "
if "%date_input%"=="" (
    for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set datetime=%%I
    set date_input=%datetime:~0,4%-%datetime:~4,2%-%datetime:~6,2%
)

set filename=student_note_%name%.txt

echo.
echo Creare fisier: %filename%
echo.

(
echo Bookmark: %name%
echo Data: %date_input%
) > %filename%

echo Fisier creat cu succes!
echo.
echo Continutul fisierului:
type %filename%
echo.
echo.
echo Urmatorul pas: Adaugati fisierul in staging cu: git add %filename%
echo.
pause

