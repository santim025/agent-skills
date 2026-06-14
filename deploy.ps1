<#
.SYNOPSIS
    Despliega los skills (fuente unica) a Claude Code, OpenCode y pi.

.DESCRIPTION
    Copia cada skill de .\skills\<nombre>\ a las ubicaciones que cada
    plataforma escanea. Las tres usan el estandar Agent Skills (SKILL.md),
    asi que el mismo contenido funciona en las tres sin cambios.

    Destinos:
      - Claude Code : ~\.claude\skills\<nombre>\
      - pi/OpenCode : ~\.agents\skills\<nombre>\   (ubicacion compartida)
      - pi explicito: ~\.pi\agent\skills\<nombre>\

.PARAMETER Targets
    Que plataformas desplegar: claude, agents, pi, all (por defecto: all).

.PARAMETER WhatIf
    Muestra lo que se copiaria sin escribir nada.

.EXAMPLE
    .\deploy.ps1
    .\deploy.ps1 -Targets claude
    .\deploy.ps1 -Targets claude,pi -WhatIf
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [ValidateSet('claude', 'agents', 'pi', 'all')]
    [string[]]$Targets = @('all')
)

$ErrorActionPreference = 'Stop'

$SourceDir = Join-Path $PSScriptRoot 'skills'

if (-not (Test-Path $SourceDir)) {
    Write-Error "No se encontro la carpeta de skills: $SourceDir"
    exit 1
}

$DestinationMap = [ordered]@{
    claude = Join-Path $HOME '.claude\skills'
    agents = Join-Path $HOME '.agents\skills'
    pi     = Join-Path $HOME '.pi\agent\skills'
}

if ($Targets -contains 'all') {
    $selected = $DestinationMap.Keys
} else {
    $selected = $Targets
}

$skills = Get-ChildItem -Path $SourceDir -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') }

if (-not $skills) {
    Write-Warning "No hay skills con SKILL.md en $SourceDir"
    exit 0
}

Write-Host "Skills encontrados: $($skills.Count)" -ForegroundColor Cyan
Write-Host "Plataformas destino: $($selected -join ', ')" -ForegroundColor Cyan
Write-Host ""

foreach ($target in $selected) {
    $destRoot = $DestinationMap[$target]
    Write-Host "==> $target  ($destRoot)" -ForegroundColor Yellow

    if (-not (Test-Path $destRoot)) {
        if ($PSCmdlet.ShouldProcess($destRoot, 'Crear carpeta')) {
            New-Item -ItemType Directory -Path $destRoot -Force | Out-Null
        }
    }

    foreach ($skill in $skills) {
        $dest = Join-Path $destRoot $skill.Name
        if ($PSCmdlet.ShouldProcess($dest, "Copiar skill '$($skill.Name)'")) {
            if (Test-Path $dest) {
                Remove-Item -Path $dest -Recurse -Force
            }
            Copy-Item -Path $skill.FullName -Destination $dest -Recurse -Force
        }
        Write-Host "    [ok] $($skill.Name)" -ForegroundColor Green
    }
    Write-Host ""
}

Write-Host "Despliegue completado." -ForegroundColor Cyan
