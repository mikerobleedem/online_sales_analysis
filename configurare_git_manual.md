# Configurare Git - Instrucțiuni Manuale

## Pasul 1: Deschideți Command Prompt sau PowerShell

Deschideți Command Prompt sau PowerShell în directorul `task3`.

## Pasul 2: Verificați Configurarea Actuală

Rulați următoarele comenzi pentru a verifica configurarea actuală:

```bash
git config --global user.name
git config --global user.email
```

## Pasul 3: Setare Configurare (dacă este necesar)

Dacă nu apare nimic sau doriți să schimbați configurarea, rulați:

```bash
git config --global user.name "Numele Dvs"
git config --global user.email "email@example.com"
```

**Exemplu:**
```bash
git config --global user.name "Alex Popescu"
git config --global user.email "alex.popescu@example.com"
```

## Pasul 4: Verificare Configurare Completă

Rulați pentru a vedea toată configurarea:

```bash
git config --list
```

Sau doar configurarea user:

```bash
git config --list | findstr user
```

## Pasul 5: Captură de Ecran

După configurare, faceți o captură de ecran cu output-ul comenzii:

```bash
git config --list
```

**Salvați captura ca:** `screenshots/01-git-config.png`

## Configurare Rapidă (Copy-Paste)

Dacă doriți să configurați rapid, rulați aceste comenzi (înlocuiți cu datele dvs):

```bash
git config --global user.name "Alex Student"
git config --global user.email "alex.student@example.com"
git config --list
```

## Verificare Finală

După configurare, verificați că totul este corect:

```bash
git config --global user.name
git config --global user.email
```

Ar trebui să vedeți numele și email-ul setate.

## Notă Importantă

- Configurarea este globală, deci se aplică pentru toate proiectele Git
- Dacă doriți să schimbați configurarea, rulați din nou comenzile cu noile valori
- Email-ul nu trebuie să fie real, dar este recomandat să folosiți unul valid

