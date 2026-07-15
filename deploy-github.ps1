# ═══════════════════════════════════════════════════════
#  Déploiement GitHub Pages
#  Guide de l'alternance · La frise des missions — Homneo
#  Clic droit → "Exécuter avec PowerShell"
# ═══════════════════════════════════════════════════════

$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectPath

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "  Guide de l'alternance · Déploiement GitHub" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

# 0. Vérifier git installé
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ git n'est pas installé. Télécharge-le sur https://git-scm.com/download/win puis relance." -ForegroundColor Red
    Read-Host "Entrée pour quitter"; exit
}

# 1. Initialiser git (si nécessaire)
if (-not (Test-Path ".git")) {
    Write-Host "→ Initialisation du dépôt git..." -ForegroundColor Yellow
    git init | Out-Null
    git config core.autocrlf true
} else {
    Write-Host "→ Dépôt git déjà présent." -ForegroundColor Green
}

# 2. Identité git (si pas déjà configurée)
$gitName = git config --global user.name
if (-not $gitName) {
    $name = Read-Host "Ton nom GitHub (ex: Aksel Tackmann)"
    git config --global user.name "$name"
}
$gitEmail = git config --global user.email
if (-not $gitEmail) {
    $email = Read-Host "Ton email GitHub"
    git config --global user.email "$email"
}

# 3. Commit
Write-Host ""
Write-Host "→ Ajout des fichiers et commit..." -ForegroundColor Yellow
git add .
git commit -m "Guide de l'alternance — accueil + fiche BTS NDRC" | Out-Null

# 4. Créer le dépôt distant (étape manuelle)
$existingRemote = git remote get-url origin 2>$null
if (-not $existingRemote) {
    Write-Host ""
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
    Write-Host "  ÉTAPE MANUELLE — Crée le dépôt sur GitHub :" -ForegroundColor White
    Write-Host "  1. Va sur https://github.com/new" -ForegroundColor Gray
    Write-Host "  2. Nom : Homneo-alternance-frise-mission" -ForegroundColor Gray
    Write-Host "  3. Visibilité : Public (requis pour GitHub Pages gratuit)" -ForegroundColor Gray
    Write-Host "  4. NE PAS cocher 'Add a README file'" -ForegroundColor Gray
    Write-Host "  5. Create repository, puis copie l'URL HTTPS affichée" -ForegroundColor Gray
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
    Write-Host ""
    $repoUrl = Read-Host "Colle l'URL du repo (ex: https://github.com/monnom/Homneo-alternance-frise-mission.git)"
    if (-not $repoUrl) {
        Write-Host "❌ URL manquante. Relance le script une fois le repo créé." -ForegroundColor Red
        Read-Host "Entrée pour quitter"; exit
    }
    git remote add origin $repoUrl
} else {
    Write-Host "→ Remote 'origin' déjà configuré : $existingRemote" -ForegroundColor Green
    $repoUrl = $existingRemote
}

# 5. Pousser
Write-Host ""
Write-Host "→ Envoi vers GitHub..." -ForegroundColor Yellow
git branch -M main
git push -u origin main

# 6. Instructions GitHub Pages + URL finale
$username = ($repoUrl -replace "https://github.com/","" -replace "/.*","")
$repoName = ($repoUrl -replace ".*github.com/[^/]+/","" -replace "\.git","")
$pagesUrl = "https://$username.github.io/$repoName/"

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
Write-Host "  ✅ Code envoyé sur GitHub !" -ForegroundColor Green
Write-Host ""
Write-Host "  ÉTAPE FINALE — Activer GitHub Pages :" -ForegroundColor White
Write-Host "  1. https://github.com/$username/$repoName/settings/pages" -ForegroundColor Gray
Write-Host "  2. Source : Deploy from a branch" -ForegroundColor Gray
Write-Host "  3. Branch : main / root → Save" -ForegroundColor Gray
Write-Host ""
Write-Host "  Dans ~2 min, la page d'accueil sera en ligne sur :" -ForegroundColor White
Write-Host "  $pagesUrl" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
Write-Host ""
Read-Host "Entrée pour quitter"
