# Script para publicar la web de GlassVault en GitHub Pages (https://liver20.github.io/glassvault-web/)
# Requisitos previos:
#   1. Crea un repositorio PUBLICO en GitHub llamado: glassvault-web (en tu cuenta liver20)
#   2. Ejecuta este script desde PowerShell dentro de la carpeta GlassVault-Web

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/liver20/glassvault-web.git"

if (-not (Test-Path ".git")) {
    git init
    git branch -M main
}

# No subir el propio script ni el logo exclusivo de OAuth si no hace falta (opcional)
git add index.html privacy.html terms.html styles.css logo.png favicon.png
if (Test-Path "google*.html") {
    git add google*.html
}

$status = git status --porcelain
if ($status) {
    git commit -m "Publicar web y politica de privacidad de GlassVault"
} else {
    Write-Host "No hay cambios nuevos para confirmar." -ForegroundColor Yellow
}

$remotes = git remote
if ($remotes -contains "origin") {
    git remote set-url origin $RepoUrl
} else {
    git remote add origin $RepoUrl
}

Write-Host "Subiendo a $RepoUrl ..." -ForegroundColor Cyan
git push -u origin main

Write-Host ""
Write-Host "Listo! Ahora activa GitHub Pages en:" -ForegroundColor Green
Write-Host "https://github.com/liver20/glassvault-web/settings/pages" -ForegroundColor White
Write-Host "Selecciona: Source = Deploy from a branch | Branch = main / (root) y pulsa Save." -ForegroundColor Gray
Write-Host ""
Write-Host "En 1-2 minutos tu web estara activa en:" -ForegroundColor Green
Write-Host "https://liver20.github.io/glassvault-web/" -ForegroundColor White
