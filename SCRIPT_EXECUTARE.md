# Script de Executare - Task 3 GitHub

## ⚠️ IMPORTANT: Rulați comenzile în ordine!

## Pasul 1: Verificare Configurare Git

Deschideți Command Prompt sau PowerShell în directorul `task3` și rulați:

```bash
git config --global user.name
git config --global user.email
```

**Dacă nu apare nimic sau doriți să schimbați:**

```bash
git config --global user.name "Numele Dvs"
git config --global user.email "email@example.com"
```

**Verificați configurarea completă:**

```bash
git config --list
```

**📸 Faceți captură de ecran:** Salvați ca `screenshots/01-git-config.png`

## Pasul 2: Clonare Repozitoriu

```bash
cd ..
git clone https://github.com/aleksandraITA/my-first-repo
```

**Așteptați** până când clonarea se termină.

**📸 Faceți captură de ecran:** Salvați ca `screenshots/02-clone-repo.png`

## Pasul 3: Navigare și Verificare Conținut

```bash
cd my-first-repo
dir
```

**📸 Faceți captură de ecran:** Salvați ca `screenshots/03-repo-content.png`

## Pasul 4: Creare Fișier Student Note

**IMPORTANT:** Înlocuiți `FIRST_NAME_LAST_NAME` cu numele dvs real!

**Exemplu:** Dacă vă numiți Alex Popescu, fișierul se va numi: `student_note_Alex_Popescu.txt`

### Opțiunea 1: Folosind Notepad

```bash
notepad student_note_Alex_Popescu.txt
```

### Opțiunea 2: Folosind PowerShell

```powershell
@"
Bookmark: Alex Popescu
Data: 2025-11-09
"@ | Out-File -FilePath student_note_Alex_Popescu.txt -Encoding utf8
```

**Conținutul fișierului:**
```
Bookmark: [Numele Dvs]
Data: [Data curentă - format: YYYY-MM-DD]
```

## Pasul 5: Adăugare în Staging

```bash
git add student_note_Alex_Popescu.txt
```

**Verificați statusul:**

```bash
git status
```

**📸 Faceți captură de ecran:** Salvați ca `screenshots/04-git-status.png`

## Pasul 6: Commit

```bash
git commit -m "Added student note with name and date"
```

**Verificați istoricul:**

```bash
git log --oneline
```

**📸 Faceți captură de ecran:** Salvați ca `screenshots/05-git-commit.png`

## Pasul 7: Push pe GitHub

**IMPORTANT:** Pentru a putea face push, aveți nevoie de permisiuni de scriere în repo.

### Opțiunea A: Dacă aveți permisiuni

```bash
git push origin main
```

Sau dacă ramura principală se numește `master`:

```bash
git push origin master
```

### Opțiunea B: Dacă NU aveți permisiuni (creați fork)

1. Mergeți pe: https://github.com/aleksandraITA/my-first-repo
2. Click pe butonul "Fork" (colțul dreapta sus)
3. Așteptați crearea fork-ului
4. Adăugați fork-ul ca remote:

```bash
git remote add fork https://github.com/YOUR_USERNAME/my-first-repo.git
git push fork main
```

**📸 Faceți captură de ecran:** Salvați ca `screenshots/06-git-push.png`

## Pasul 8: Verificare în Browser

1. Deschideți: https://github.com/aleksandraITA/my-first-repo
   (sau fork-ul dvs dacă ați creat unul)
2. Verificați dacă fișierul `student_note_Alex_Popescu.txt` apare în repo
3. Click pe fișier pentru a vedea conținutul

**📸 Faceți captură de ecran:** Salvați ca `screenshots/07-github-repo-browser.png`

## Pasul 9: Actualizare GITHUB_PROFILE.txt

Deschideți `GITHUB_PROFILE.txt` și înlocuiți `YOUR_USERNAME` cu link-ul real către profilul dvs GitHub.

**Exemplu:**
```
Link către contul GitHub:

https://github.com/alex-popescu
```

## Verificare Finală

Înainte de arhivare, verificați:

- [ ] `GITHUB_PROFILE.txt` conține link-ul real
- [ ] Fișierul `student_note_FIRST_NAME_LAST_NAME.txt` este creat în `my-first-repo/`
- [ ] Toate cele 7 capturi de ecran sunt în `screenshots/`
- [ ] Commit-ul a fost făcut cu mesaj descriptiv
- [ ] Push-ul a fost efectuat cu succes
- [ ] Fișierul este vizibil în repo-ul GitHub

## Autentificare GitHub (dacă este necesar)

Dacă Git cere credențiale la push:

1. Mergeți la: https://github.com/settings/tokens
2. Click pe "Generate new token" → "Generate new token (classic)"
3. Bifați "repo" pentru permisiuni
4. Generați token-ul
5. **COPIAȚI TOKEN-UL** (nu veți mai putea să-l vedeți!)
6. Când Git cere parolă, folosiți token-ul (nu parola GitHub)

## Arhivare pentru Predare

1. Asigurați-vă că toate fișierele sunt complete
2. Arhivați directorul `task3` într-un fișier ZIP
3. Trimiteți arhiva pentru evaluare

