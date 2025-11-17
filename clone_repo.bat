@echo off
echo === Clonare Repozitoriu GitHub ===
echo.

cd ..

echo Verificare daca repo-ul exista deja...
if exist my-first-repo (
    echo Repo-ul my-first-repo exista deja!
    echo.
    echo Daca doriti sa il reclonati, stergeti folderul my-first-repo mai intai.
    pause
    exit /b
)

echo Clonare repo: https://github.com/aleksandraITA/my-first-repo
echo.
git clone https://github.com/aleksandraITA/my-first-repo

if %ERRORLEVEL% EQU 0 (
    echo.
    echo === Clonare reusita! ===
    echo.
    echo Navigare in directorul clonat...
    cd my-first-repo
    echo.
    echo Director curent:
    cd
    echo.
    echo Continutul repo-ului:
    dir
    echo.
    echo.
    echo Faceți captură de ecran și salvați ca: task3\screenshots\02-clone-repo.png
    echo Faceți captură de ecran și salvați ca: task3\screenshots\03-repo-content.png
) else (
    echo.
    echo === Eroare la clonare! ===
    echo Verificati conexiunea la internet si URL-ul repo-ului.
)

echo.
pause

