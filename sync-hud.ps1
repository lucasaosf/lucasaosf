# VeriFile AI / GitHub Profile - Instant HUD Real-Time Synchronization Script
# Updates language percentages and commits directly to lucasaosf/lucasaosf

$ErrorActionPreference = "Stop"
Write-Host "Iniciando sincronizacao em tempo real do GitHub Status HUD..." -ForegroundColor Cyan

# Fetch OAuth token from Git Credential Manager
$credInput = "protocol=https`nhost=github.com`n`n"
$credOutput = $credInput | git credential fill
$token = ""
foreach ($line in ($credOutput -split "`n")) {
    if ($line.StartsWith("password=")) {
        $token = $line.Replace("password=", "").Trim()
        break
    }
}

if ($token) {
    $env:GITHUB_TOKEN = $token
    Write-Host "Token GitHub autenticado identificado." -ForegroundColor Green
} else {
    Write-Host "Aviso: Executando sem token dedicado (apenas repositorios publicos serao analisados)." -ForegroundColor Yellow
}

# Run HUD generator
python .github/scripts/hud.py

# Check for changes in assets/hud.svg
$status = git status --porcelain assets/hud.svg
if ($status) {
    Write-Host "Atualizacoes detectadas em assets/hud.svg. Realizando commit e push..." -ForegroundColor Cyan
    git add assets/hud.svg
    git commit -m "chore(hud): update language stats in real-time [skip ci]"
    git push origin main
    Write-Host "HUD atualizado com sucesso no seu perfil do GitHub!" -ForegroundColor Green
} else {
    Write-Host "As porcentagens de linguagens ja estao 100% atualizadas." -ForegroundColor Green
}
