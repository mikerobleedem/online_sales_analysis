# Ghid Pas cu Pas - Task 3 GitHub

## ⚠️ IMPORTANT: Înlocuiți FIRST_NAME_LAST_NAME cu numele dvs real!

## Pasul 1: Crearea Contului GitHub

1. Deschideți: https://github.com/signup
2. Completați formularul:
   - Username
   - Email
   - Password
3. Verificați email-ul
4. După crearea contului, copiați link-ul către profilul dvs
5. Deschideți `GITHUB_PROFILE.txt` și înlocuiți `YOUR_USERNAME` cu link-ul real

**Exemplu link:** `https://github.com/your-username`

## Pasul 2: Verificare Configurare Git

Deschideți Command Prompt sau PowerShell și rulați:

```bash
git config --global user.name
git config --global user.email
```

**Dacă nu apare nimic sau doriți să schimbați:**

```bash
git config --global user.name "Numele Dvs"
git config --global user.email "email@example.com"
```

**Verificați configurarea:**

```bash
git config --list
```

**Faceți captură de ecran:** `screenshots/01-git-config.png`

## Pasul 3: Clonarea Repozitoriului

```bash
git clone https://github.com/aleksandraITA/my-first-repo
```

**Așteptați** până când clonarea se termină.

**Faceți captură de ecran:** `screenshots/02-clone-repo.png`

## Pasul 4: Navigare și Verificare Conținut

```bash
cd my-first-repo
dir
```

**Faceți captură de ecran:** `screenshots/03-repo-content.png`

## Pasul 5: Crearea Fișierului Student Note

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

**Conținutul fișierului ar trebui să fie:**
```
Bookmark: [Numele Dvs]
Data: [Data curentă - format: YYYY-MM-DD]
```

## Pasul 6: Adăugare în Staging

```bash
git add student_note_Alex_Popescu.txt
```

**Verificați statusul:**

```bash
git status
```

**Faceți captură de ecran:** `screenshots/04-git-status.png`

Ar trebui să vedeți fișierul în "Changes to be committed"

## Pasul 7: Commit

```bash
git commit -m "Added student note with name and date"
```

**Verificați istoricul:**

```bash
git log --oneline
```

**Faceți captură de ecran:** `screenshots/05-git-commit.png`

## Pasul 8: Push pe GitHub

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

**Faceți captură de ecran:** `screenshots/06-git-push.png`

## Pasul 9: Verificare în Browser

1. Deschideți: https://github.com/aleksandraITA/my-first-repo
   (sau fork-ul dvs dacă ați creat unul)
2. Verificați dacă fișierul `student_note_Alex_Popescu.txt` apare în repo
3. Click pe fișier pentru a vedea conținutul

**Faceți captură de ecran:** `screenshots/07-github-repo-browser.png`

## Pasul 10: Autentificare GitHub (dacă este necesar)

Dacă Git cere credențiale la push:

### Pentru HTTPS (Personal Access Token):

1. Mergeți la: https://github.com/settings/tokens
2. Click pe "Generate new token" → "Generate new token (classic)"
3. Bifați "repo" pentru permisiuni
4. Generați token-ul
5. **COPIAȚI TOKEN-UL** (nu veți mai putea să-l vedeți!)
6. Când Git cere parolă, folosiți token-ul (nu parola GitHub)

### Pentru SSH (opțional):

```bash
# Generați cheie SSH
ssh-keygen -t ed25519 -C "your.email@example.com"

# Adăugați cheia în GitHub
# Copiați conținutul din: C:\Users\YourName\.ssh\id_ed25519.pub
# Adăugați-l la: https://github.com/settings/keys
```

## Verificare Finală

Înainte de arhivare, verificați:

- [ ] `GITHUB_PROFILE.txt` conține link-ul real
- [ ] Fișierul `student_note_FIRST_NAME_LAST_NAME.txt` este creat
- [ ] Toate cele 7 capturi de ecran sunt în `screenshots/`
- [ ] Commit-ul a fost făcut cu mesaj descriptiv
- [ ] Push-ul a fost efectuat cu succes
- [ ] Fișierul este vizibil în repo-ul GitHub

## Arhivare pentru Predare

1. Asigurați-vă că toate fișierele sunt complete
2. Arhivați directorul `task3_Alex_Student` într-un fișier ZIP
3. Trimiteți arhiva pentru evaluare

## Troubleshooting

### Eroare: "remote: Permission denied"
**Soluție:** Creați un fork al repo-ului și folosiți fork-ul pentru push

### Eroare: "fatal: Authentication failed"
**Soluție:** Folosiți Personal Access Token în loc de parolă

### Eroare: "repository not found"
**Soluție:** Verificați că URL-ul repo-ului este corect

### Git cere credențiale la fiecare push
**Soluție:** Configurați credential helper:
```bash
git config --global credential.helper wincred
```

