@echo off
echo === Commit si Push pe GitHub ===
echo.

cd ..\my-first-repo

if not exist . (
    echo Eroare: Directorul my-first-repo nu exista!
    echo Rulati mai intai clone_repo.bat
    pause
    exit /b
)

echo Verificare status...
git status
echo.

echo Adaugare fisier student_note_*.txt in staging...
for %%f in (student_note_*.txt) do (
    echo Adaugare: %%f
    git add %%f
)

echo.
echo Status dupa add:
git status
echo.
echo Faceți captură de ecran și salvați ca: task3\screenshots\04-git-status.png
echo.
pause

echo.
echo Commit...
git commit -m "Added student note with name and date"
echo.

echo Verificare istoric commit-uri...
git log --oneline
echo.
echo Faceți captură de ecran și salvați ca: task3\screenshots\05-git-commit.png
echo.
pause

echo.
echo Verificare remote...
git remote -v
echo.

echo IMPORTANT: Pentru push, trebuie sa aveti permisiuni de scriere in repo!
echo Daca nu aveti permisiuni, creati un fork al repo-ului.
echo.
set /p push_choice="Doriti sa faceti push acum? (y/n): "
if /i "%push_choice%"=="y" (
    echo.
    echo Push pe GitHub...
    git push origin main
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo Incercare push pe master...
        git push origin master
    )
    echo.
    echo Faceți captură de ecran și salvați ca: task3\screenshots\06-git-push.png
) else (
    echo.
    echo Push-ul a fost omis. Puteti face push manual mai tarziu cu:
    echo git push origin main
    echo sau
    echo git push origin master
)

echo.
pause

