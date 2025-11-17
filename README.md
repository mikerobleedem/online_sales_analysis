# Task 3 - GitHub Repository Management

## Scopul Sarcinii

Învațarea lucrului cu GitHub: crearea contului, conectarea repozitoriului local la GitHub, clonarea și lucrul cu repozitoriile la distanță.

## Pașii de Urmat

### 1. Crearea contului GitHub

**IMPORTANT:** Dacă nu aveți un cont GitHub, creați unul la: https://github.com/signup

După crearea contului, salvați link-ul URL către profilul dvs. în fișierul `GITHUB_PROFILE.txt`

### 2. Configurarea Git-ului

Verificați configurarea Git:

```bash
git config --global user.name
git config --global user.email
```

Dacă nu sunt configurate, setați-le:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Verificați configurarea:

```bash
git config --list
```

### 3. Clonarea Repozitoriului

Clonează repozitoriul:

```bash
git clone https://github.com/aleksandraITA/my-first-repo
```

Navigați în directorul clonat:

```bash
cd my-first-repo
```

Verificați conținutul:

```bash
dir
# sau
ls
```

### 4. Crearea Fișierului Student Note

Creați fișierul `student_note_FIRST_NAME_LAST_NAME.txt` (înlocuiți FIRST_NAME_LAST_NAME cu numele dvs real):

```bash
# Exemplu: student_note_Alex_Popescu.txt
```

Conținutul fișierului ar trebui să fie:
```
Bookmark: [Numele Dvs]
Data: [Data curentă]
```

### 5. Adăugarea și Commit-ul

Adăugați fișierul în staging:

```bash
git add student_note_FIRST_NAME_LAST_NAME.txt
```

Verificați statusul:

```bash
git status
```

Faceți commit:

```bash
git commit -m "Added student note with name and date"
```

### 6. Trimiterea Modificărilor pe GitHub

**IMPORTANT:** Pentru a putea face push, trebuie să:
1. Aveți permisiuni de scriere în repo (sau să creați un fork)
2. Să configurați autentificarea GitHub (Personal Access Token sau SSH)

Pentru push:

```bash
git push origin main
# sau
git push origin master
```

### 7. Verificarea Modificărilor

Deschideți în browser: https://github.com/aleksandraITA/my-first-repo
Verificați dacă fișierul dvs apare în repo.

## Documentare

### Capturi de Ecran Necesare

Salvați capturi de ecran pentru:
1. Configurarea Git (`git config --list`)
2. Clonarea repo-ului (`git clone`)
3. Conținutul repo-ului clonat (`dir` sau `ls`)
4. Status după adăugare (`git status`)
5. Commit-ul (`git log`)
6. Push-ul (`git push`)
7. Repozitoriul GitHub în browser cu modificările

### Organizare Capturi

Salvați capturile în directorul `screenshots/` cu nume descriptive:
- `01-git-config.png`
- `02-clone-repo.png`
- `03-repo-content.png`
- `04-git-status.png`
- `05-git-commit.png`
- `06-git-push.png`
- `07-github-repo-browser.png`

## Notă Importantă

Dacă repo-ul `aleksandraITA/my-first-repo` este privat sau nu aveți permisiuni de scriere, va trebui să:
1. Creați un fork al repo-ului
2. Sau să creați un repo nou pe GitHub și să lucrați cu acela

## Link GitHub Profile

Salvați link-ul către profilul dvs GitHub în fișierul `GITHUB_PROFILE.txt`

Format: `https://github.com/YOUR_USERNAME`

