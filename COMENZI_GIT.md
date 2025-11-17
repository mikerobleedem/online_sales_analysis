# Comenzi Git pentru Task 3

## 1. Verificare Configurare

```bash
# Verificare nume utilizator
git config --global user.name

# Verificare email
git config --global user.email

# Lista completă configurare
git config --list
```

## 2. Setare Configurare (dacă este necesar)

```bash
git config --global user.name "Numele Dvs"
git config --global user.email "email@example.com"
```

## 3. Clonare Repozitoriu

```bash
git clone https://github.com/aleksandraITA/my-first-repo
```

## 4. Navigare în Director

```bash
cd my-first-repo
```

## 5. Verificare Conținut

```bash
# Windows
dir

# Linux/Mac
ls -la
```

## 6. Creare Fișier Student Note

```bash
# Creați fișierul (înlocuiți FIRST_NAME_LAST_NAME cu numele dvs)
notepad student_note_FIRST_NAME_LAST_NAME.txt
# sau
nano student_note_FIRST_NAME_LAST_NAME.txt
# sau
code student_note_FIRST_NAME_LAST_NAME.txt
```

Conținut exemplu:
```
Bookmark: Alex Popescu
Data: 2025-11-09
```

## 7. Adăugare în Staging

```bash
git add student_note_FIRST_NAME_LAST_NAME.txt
```

## 8. Verificare Status

```bash
git status
```

## 9. Commit

```bash
git commit -m "Added student note with name and date"
```

## 10. Verificare Istoric

```bash
git log --oneline
```

## 11. Push pe GitHub

**IMPORTANT:** Trebuie să aveți permisiuni de scriere sau să folosiți un fork.

```bash
# Verificare remote
git remote -v

# Push
git push origin main
# sau dacă ramura principală se numește master:
git push origin master
```

## 12. Verificare Remote

```bash
git remote -v
```

## Troubleshooting

### Dacă push-ul eșuează din cauza permisiunilor:

1. Creați un fork al repo-ului pe GitHub
2. Adăugați fork-ul ca remote:
   ```bash
   git remote add fork https://github.com/YOUR_USERNAME/my-first-repo.git
   git push fork main
   ```

### Dacă trebuie să configurați autentificare:

GitHub folosește Personal Access Token pentru HTTPS:
1. Mergeți la: https://github.com/settings/tokens
2. Generați un token nou
3. Folosiți token-ul ca parolă când Git cere credențiale

