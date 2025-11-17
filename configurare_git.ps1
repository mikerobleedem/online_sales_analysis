# Script pentru configurarea Git
# Rulați acest script în PowerShell

Write-Host "=== Configurare Git ===" -ForegroundColor Green
Write-Host ""

# Verificare configurare actuală
Write-Host "Configurare actuală:" -ForegroundColor Yellow
Write-Host "User name: " -NoNewline
git config --global user.name
Write-Host "User email: " -NoNewline
git config --global user.email
Write-Host ""

# Setare configurare
Write-Host "Setare configurare Git..." -ForegroundColor Yellow
Write-Host ""

# Setare nume (înlocuiți cu numele dvs real)
$name = Read-Host "Introduceți numele dvs (sau apăsați Enter pentru a folosi 'Alex Student')"
if ([string]::IsNullOrWhiteSpace($name)) {
    $name = "Alex Student"
}

# Setare email (înlocuiți cu email-ul dvs real)
$email = Read-Host "Introduceți email-ul dvs (sau apăsați Enter pentru a folosi 'alex.student@example.com')"
if ([string]::IsNullOrWhiteSpace($email)) {
    $email = "alex.student@example.com"
}

# Configurare Git
git config --global user.name "$name"
git config --global user.email "$email"

Write-Host ""
Write-Host "=== Configurare completă ===" -ForegroundColor Green
Write-Host ""

# Verificare configurare
Write-Host "Configurare verificată:" -ForegroundColor Yellow
git config --global user.name
git config --global user.email
Write-Host ""

# Lista completă configurare
Write-Host "Lista completă configurare (user.*):" -ForegroundColor Yellow
git config --list | Select-String "user"
Write-Host ""

Write-Host "✅ Configurarea Git este completă!" -ForegroundColor Green
Write-Host ""
Write-Host "📸 Faceți captură de ecran și salvați ca: screenshots/01-git-config.png" -ForegroundColor Cyan

