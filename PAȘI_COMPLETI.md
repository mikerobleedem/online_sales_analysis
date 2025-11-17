# Pași Compleți - Task 3 GitHub

## ✅ Pasul 1: Configurare Git - COMPLETAT

Configurarea Git este deja făcută:
- `user.name=Mihai`
- `user.email=mihaidiac@gmail.com`

**📸 Captură de ecran:** `screenshots/01-git-config.png` (de salvat)

---

## 📋 Pasul 2: Clonare Repozitoriu

### Opțiunea A: Rulați scriptul automat

**Dublu-click pe:** `clone_repo.bat`

### Opțiunea B: Comenzi manuale

Deschideți Command Prompt în directorul `task3` și rulați:

```bash
cd ..
git clone https://github.com/aleksandraITA/my-first-repo
cd my-first-repo
dir
```

**📸 Capturi de ecran necesare:**
- `screenshots/02-clone-repo.png` - După `git clone`
- `screenshots/03-repo-content.png` - După `dir`

---

## 📋 Pasul 3: Creare Fișier Student Note

### Opțiunea A: Rulați scriptul automat

**Dublu-click pe:** `creare_fisier_student.bat`

### Opțiunea B: Comenzi manuale

În directorul `my-first-repo`, creați fișierul:

```bash
cd ..\my-first-repo
notepad student_note_Mihai_Diac.txt
```

**Conținutul fișierului:**
```
Bookmark: Mihai Diac
Data: 2025-11-09
```

**Sau folosind PowerShell:**
```powershell
@"
Bookmark: Mihai Diac
Data: 2025-11-09
"@ | Out-File -FilePath student_note_Mihai_Diac.txt -Encoding utf8
```

---

## 📋 Pasul 4: Adăugare și Commit

### Opțiunea A: Rulați scriptul automat

**Dublu-click pe:** `commit_si_push.bat`

### Opțiunea B: Comenzi manuale

```bash
cd ..\my-first-repo

# Adăugare în staging
git add student_note_Mihai_Diac.txt

# Verificare status
git status
```

**📸 Captură de ecran:** `screenshots/04-git-status.png`

```bash
# Commit
git commit -m "Added student note with name and date"

# Verificare istoric
git log --oneline
```

**📸 Captură de ecran:** `screenshots/05-git-commit.png`

---

## 📋 Pasul 5: Push pe GitHub

### IMPORTANT: Permisiuni

Dacă nu aveți permisiuni de scriere în repo-ul original, trebuie să:

1. **Creați un fork:**
   - Mergeți pe: https://github.com/aleksandraITA/my-first-repo
   - Click pe butonul "Fork" (colțul dreapta sus)
   - Așteptați crearea fork-ului

2. **Adăugați fork-ul ca remote:**
   ```bash
   git remote add fork https://github.com/YOUR_USERNAME/my-first-repo.git
   git push fork main
   ```

### Push normal (dacă aveți permisiuni):

```bash
git push origin main
```

Sau dacă ramura principală se numește `master`:

```bash
git push origin master
```

**📸 Captură de ecran:** `screenshots/06-git-push.png`

---

## 📋 Pasul 6: Verificare în Browser

1. Deschideți: https://github.com/aleksandraITA/my-first-repo
   (sau fork-ul dvs dacă ați creat unul)

2. Verificați dacă fișierul `student_note_Mihai_Diac.txt` apare în repo

3. Click pe fișier pentru a vedea conținutul

**📸 Captură de ecran:** `screenshots/07-github-repo-browser.png`

---

## 📋 Pasul 7: Actualizare GITHUB_PROFILE.txt

Deschideți `GITHUB_PROFILE.txt` și înlocuiți `YOUR_USERNAME` cu link-ul real către profilul dvs GitHub.

**Exemplu:**
```
Link către contul GitHub:

https://github.com/mihaidiac
```

---

## ✅ Verificare Finală

Înainte de arhivare, verificați:

- [ ] `GITHUB_PROFILE.txt` conține link-ul real
- [ ] Fișierul `student_note_Mihai_Diac.txt` este creat în `my-first-repo/`
- [ ] Toate cele 7 capturi de ecran sunt în `screenshots/`
- [ ] Commit-ul a fost făcut cu mesaj descriptiv
- [ ] Push-ul a fost efectuat cu succes (sau fork creat)
- [ ] Fișierul este vizibil în repo-ul GitHub

---

## 🚀 Scripturi Disponibile

1. **`clone_repo.bat`** - Clonează repo-ul automat
2. **`creare_fisier_student.bat`** - Creează fișierul student note
3. **`commit_si_push.bat`** - Face commit și push

---

## 📦 Arhivare pentru Predare

1. Asigurați-vă că toate fișierele sunt complete
2. Arhivați directorul `task3` într-un fișier ZIP
3. Includeți și directorul `my-first-repo` (sau doar fișierul student_note)
4. Trimiteți arhiva pentru evaluare

