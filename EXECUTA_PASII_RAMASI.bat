@echo off
echo === Executare Pasii Ramasi - Task 3 ===
echo.

cd ..\my-first-repo

if not exist . (
    echo Eroare: Directorul my-first-repo nu exista!
    echo Rulati mai intai clone_repo.bat
    pause
    exit /b
)

echo ========================================
echo PASUL 1: Verificare status Git
echo ========================================
git status
echo.
echo Faceți captură de ecran și salvați ca: ..\task3\screenshots\04-git-status.png
echo.
pause

echo.
echo ========================================
echo PASUL 2: Adaugare fisier student_note in staging
echo ========================================
git add student_note_Mihai_Diac.txt
echo.
echo Status dupa add:
git status
echo.
echo Faceți captură de ecran și salvați ca: ..\task3\screenshots\04-git-status.png
echo.
pause

echo.
echo ========================================
echo PASUL 3: Commit
echo ========================================
git commit -m "Added student note with name and date"
echo.

echo Verificare istoric commit-uri:
git log --oneline
echo.
echo Faceți captură de ecran și salvați ca: ..\task3\screenshots\05-git-commit.png
echo.
pause

echo.
echo ========================================
echo PASUL 4: Push pe GitHub
echo ========================================
echo.
echo Verificare remote:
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
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo === Push reusit! ===
        echo Faceți captură de ecran și salvați ca: ..\task3\screenshots\06-git-push.png
    ) else (
        echo.
        echo === Eroare la push ===
        echo Verificati permisiunile sau creati un fork.
    )
) else (
    echo.
    echo Push-ul a fost omis. Puteti face push manual mai tarziu cu:
    echo git push origin main
    echo sau
    echo git push origin master
)

echo.
echo ========================================
echo PASUL 5: Verificare in Browser
echo ========================================
echo.
echo Deschideti in browser: https://github.com/aleksandraITA/my-first-repo
echo Verificati daca fisierul student_note_Mihai_Diac.txt apare in repo.
echo.
echo Faceți captură de ecran și salvați ca: ..\task3\screenshots\07-github-repo-browser.png
echo.
pause

echo.
echo === Proces completat! ===
echo.
echo Verificati ca aveti toate capturile de ecran:
echo - 01-git-config.png
echo - 02-clone-repo.png
echo - 03-repo-content.png
echo - 04-git-status.png
echo - 05-git-commit.png
echo - 06-git-push.png
echo - 07-github-repo-browser.png
echo.
pause

