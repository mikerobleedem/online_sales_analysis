# Configurare Git - Comenzi Complete

## ✅ Configurare Rapidă

Copiați și rulați aceste comenzi în Command Prompt sau PowerShell:

```bash
# Setare nume (înlocuiți cu numele dvs)
git config --global user.name "Alex Student"

# Setare email (înlocuiți cu email-ul dvs)
git config --global user.email "alex.student@example.com"

# Verificare configurare
git config --global user.name
git config --global user.email

# Lista completă configurare
git config --list
```

## 📋 Pașii Detaliați

### 1. Verificare Configurare Actuală

```bash
git config --global user.name
git config --global user.email
```

**Dacă nu apare nimic**, trebuie să setați configurarea.

### 2. Setare Configurare

**Înlocuiți cu datele dvs reale:**

```bash
git config --global user.name "Numele Dvs Complet"
git config --global user.email "email@example.com"
```

**Exemplu:**
```bash
git config --global user.name "Alex Popescu"
git config --global user.email "alex.popescu@example.com"
```

### 3. Verificare Configurare

```bash
# Verificare individuală
git config --global user.name
git config --global user.email

# Lista completă (doar user.*)
git config --list | findstr user

# Lista completă (toate setările)
git config --list
```

### 4. Captură de Ecran

După configurare, rulați:

```bash
git config --list
```

**Faceți captură de ecran** și salvați ca: `screenshots/01-git-config.png`

## 🔍 Verificare Configurare Existente

Pentru a vedea unde sunt salvate setările:

```bash
# Windows
git config --list --show-origin | findstr user

# Sau pentru toate setările
git config --list --show-origin
```

## ⚙️ Alte Setări Utile (Opțional)

```bash
# Setare editor preferat
git config --global core.editor "notepad"

# Setare credential helper (pentru Windows)
git config --global credential.helper wincred

# Setare default branch name
git config --global init.defaultBranch main
```

## ❓ Troubleshooting

### Dacă configurarea nu se salvează:

Verificați permisiunile:
```bash
git config --global --list
```

### Dacă doriți să ștergeți o setare:

```bash
git config --global --unset user.name
git config --global --unset user.email
```

### Dacă doriți să vedeți toate setările:

```bash
git config --list --show-origin
```

## ✅ Verificare Finală

După configurare, verificați că totul este corect:

```bash
git config --global user.name
git config --global user.email
git config --list | findstr user
```

Ar trebui să vedeți:
- `user.name=Alex Student` (sau numele dvs)
- `user.email=alex.student@example.com` (sau email-ul dvs)

## 📸 Următorul Pas

După configurare, faceți captură de ecran și continuați cu clonarea repo-ului:

```bash
cd ..
git clone https://github.com/aleksandraITA/my-first-repo
```

