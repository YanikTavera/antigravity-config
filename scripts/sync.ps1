<#
.SYNOPSIS
    Sincroniza la configuración compartida de Antigravity (skills y plugins custom auditados)
    entre este repositorio y el perfil local del usuario (%USERPROFILE%\.gemini).

.PARAMETER Mode
    apply  -> Aplica skills y plugins del repo hacia ~/.gemini (no sobrescribe ~/.gemini/GEMINI.md).
    export -> Captura cambios locales de skills y plugins de ~/.gemini hacia este repo (para PR).

.PARAMETER DryRun
    Muestra qué acciones se realizarían sin modificar archivos.

.PARAMETER SkipRules
    Mantenido por compatibilidad: este repositorio público ya no sobrescribe GEMINI.md por defecto.

.EXAMPLE
    .\scripts\sync.ps1 -Mode apply
    .\scripts\sync.ps1 -Mode apply -DryRun
    .\scripts\sync.ps1 -Mode export -DryRun
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [ValidateSet('apply', 'export')]
    [string]$Mode = 'apply',

    [switch]$DryRun,

    [switch]$SkipRules
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$RepoRoot   = Split-Path -Parent $PSScriptRoot
$GeminiHome = Join-Path $env:USERPROFILE '.gemini'
$ConfigHome = Join-Path $GeminiHome 'config'
$Manifest   = Get-Content (Join-Path $RepoRoot 'manifests\marketplace-plugins.json') -Raw | ConvertFrom-Json

$SensitivePattern = '(^|\\|/)(auth\.json|remote_auth\.json|oauth_creds\.json|antigravity-oauth-token|\.env(\..*)?|.*\.pem|.*\.key|.*\.p12|.*\.pfx|\.git)$'

function Copy-DirectoryClean {
    param(
        [string]$Source,
        [string]$Destination
    )

    if (-not (Test-Path $Source)) {
        Write-Warning "Origen no encontrado: $Source"
        return
    }

    if ($DryRun) {
        Write-Host "[DRY-RUN] Sincronizaría '$Source' -> '$Destination'" -ForegroundColor Cyan
        return
    }

    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    $files = Get-ChildItem -Path $Source -Recurse -File -Force
    foreach ($file in $files) {
        $relPath = $file.FullName.Substring($Source.Length).TrimStart('\', '/')
        if ($relPath -match $SensitivePattern) {
            Write-Warning "Omitiendo archivo sensible: $relPath"
            continue
        }
        $targetPath = Join-Path $Destination $relPath
        $targetDir  = Split-Path -Parent $targetPath
        if (-not (Test-Path $targetDir)) {
            New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
        }
        Copy-Item -Path $file.FullName -Destination $targetPath -Force
    }
}

if ($Mode -eq 'apply') {
    Write-Host "=== Aplicando skills y plugins de Antigravity desde el repo ===" -ForegroundColor Green

    # 1. Reglas globales: por privacidad, este repo público NO sobrescribe ~/.gemini/GEMINI.md
    if ($SkipRules) {
        Write-Host "Omitiendo reglas globales (GEMINI.md) por -SkipRules" -ForegroundColor Yellow
    } else {
        $dstRules = Join-Path $GeminiHome 'GEMINI.md'
        if (Test-Path $dstRules) {
            Write-Host "OK: Tu GEMINI.md personal se conserva intacto ($dstRules)" -ForegroundColor DarkGray
        } else {
            Write-Host "INFO: Aún no tienes $dstRules. Sigue ONBOARDING.md para generarlo desde templates\GEMINI.template.md." -ForegroundColor Yellow
        }
    }

    # 2. Skills custom
    foreach ($skill in $Manifest.customSkills) {
        $srcSkill = Join-Path $RepoRoot $skill.path
        $dstSkill = Join-Path $ConfigHome "skills\$($skill.name)"
        Copy-DirectoryClean -Source $srcSkill -Destination $dstSkill
        if (-not $DryRun) {
            Write-Host "OK: Skill sincronizada -> $($skill.name)" -ForegroundColor Green
        }
    }

    # 3. Plugins custom
    foreach ($plugin in $Manifest.customPlugins) {
        $srcPlugin = Join-Path $RepoRoot $plugin.path
        $dstPlugin = Join-Path $ConfigHome "plugins\$($plugin.name)"
        Copy-DirectoryClean -Source $srcPlugin -Destination $dstPlugin
        if (-not $DryRun) {
            Write-Host "OK: Plugin custom sincronizado -> $($plugin.name) (v$($plugin.version))" -ForegroundColor Green
        }
    }

    # 4. Verificar plugins oficiales del Marketplace
    Write-Host "`n=== Verificando plugins oficiales del Marketplace ===" -ForegroundColor Yellow
    $installedPlugins = @()
    if (Get-Command agy -ErrorAction SilentlyContinue) {
        try {
            $json = agy plugin list --json 2>$null | Out-String
            if ($json.Trim().StartsWith('[')) {
                $installedPlugins = ($json | ConvertFrom-Json) | ForEach-Object { $_.name }
            }
        } catch {
            Write-Warning "No se pudo consultar 'agy plugin list --json'. Verifica los plugins manualmente."
        }
    } else {
        Write-Warning "Comando 'agy' no encontrado en PATH."
    }

    $missing = @()
    foreach ($mp in $Manifest.marketplacePlugins) {
        if ($installedPlugins -contains $mp.name) {
            Write-Host "  [OK] $($mp.name)" -ForegroundColor Green
        } else {
            Write-Host "  [FALTA] $($mp.name) ($($mp.catalogId))" -ForegroundColor Red
            $missing += $mp
        }
    }

    if ($missing.Count -gt 0) {
        Write-Host "`nInstala los plugins faltantes desde el Marketplace de Antigravity (o ejecutando agy plugin install <id>):" -ForegroundColor Yellow
        foreach ($m in $missing) {
            Write-Host "  - $($m.name): $($m.catalogId)"
            if ($m.PSObject.Properties['postInstall']) {
                Write-Host "    Post-install: $($m.postInstall)" -ForegroundColor DarkGray
            }
        }
    }

    Write-Host "`nRecuerda: GEMINI.md personal, tokens OAuth, mcp_config.json y hooks.json NO se sobrescriben automáticamente por privacidad y seguridad." -ForegroundColor Cyan
}
elseif ($Mode -eq 'export') {
    Write-Host "=== Exportando skills y plugins locales de ~/.gemini hacia el repo ===" -ForegroundColor Green
    Write-Host "INFO: GEMINI.md personal no se exporta a este repositorio público por privacidad." -ForegroundColor Yellow

    foreach ($skill in $Manifest.customSkills) {
        $srcSkill = Join-Path $ConfigHome "skills\$($skill.name)"
        $dstSkill = Join-Path $RepoRoot $skill.path
        Copy-DirectoryClean -Source $srcSkill -Destination $dstSkill
        if (-not $DryRun) {
            Write-Host "OK: Skill exportada -> $($skill.name)" -ForegroundColor Green
        }
    }

    foreach ($plugin in $Manifest.customPlugins) {
        $srcPlugin = Join-Path $ConfigHome "plugins\$($plugin.name)"
        $dstPlugin = Join-Path $RepoRoot $plugin.path
        Copy-DirectoryClean -Source $srcPlugin -Destination $dstPlugin
        if (-not $DryRun) {
            Write-Host "OK: Plugin custom exportado -> $($plugin.name)" -ForegroundColor Green
        }
    }

    Write-Host "`nSiguiente paso: revisa 'git status' y 'git diff' para confirmar que no hay datos personales ni secretos antes de abrir PR." -ForegroundColor Cyan
}
