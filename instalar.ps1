# Kit de IA de Nomad Humans: instala los skills y los ayudantes en Claude Code (Windows).
# Uso (PowerShell): irm https://raw.githubusercontent.com/Niconomadhumans/kit-ia/main/instalar.ps1 | iex
$ErrorActionPreference = "Stop"
$Repo = "Niconomadhumans/kit-ia"
$Destino = Join-Path $HOME ".claude"
$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("kit-ia-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $Tmp | Out-Null

Write-Host "Kit de IA - Nomad Humans`n"
Write-Host "Descargando de github.com/$Repo..."
$Zip = Join-Path $Tmp "kit.zip"
Invoke-WebRequest "https://codeload.github.com/$Repo/zip/refs/heads/main" -OutFile $Zip
Expand-Archive $Zip -DestinationPath $Tmp
$Origen = Get-ChildItem $Tmp -Directory | Select-Object -First 1

$Respaldo = Join-Path $Destino ("kit-ia-respaldo-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
foreach ($sub in "skills", "agents") { New-Item -ItemType Directory -Force -Path (Join-Path $Destino $sub) | Out-Null }

$skills = @()
foreach ($s in Get-ChildItem (Join-Path $Origen.FullName "skills") -Directory) {
  $dest = Join-Path $Destino "skills\$($s.Name)"
  if (Test-Path $dest) {
    New-Item -ItemType Directory -Force -Path "$Respaldo\skills" | Out-Null
    Move-Item $dest "$Respaldo\skills\"
  }
  Copy-Item $s.FullName $dest -Recurse
  $skills += $s.Name
}
foreach ($a in Get-ChildItem (Join-Path $Origen.FullName "agents") -Filter *.md) {
  $dest = Join-Path $Destino "agents\$($a.Name)"
  if (Test-Path $dest) {
    New-Item -ItemType Directory -Force -Path "$Respaldo\agents" | Out-Null
    Move-Item $dest "$Respaldo\agents\"
  }
  Copy-Item $a.FullName $dest
}
Remove-Item $Tmp -Recurse -Force

Write-Host "Listo. Se instalaron $($skills.Count) skills en $Destino\skills:"
$skills | ForEach-Object { Write-Host "  /$_" }
if (Test-Path $Respaldo) { Write-Host "Los que ya tenias con el mismo nombre quedaron en $Respaldo" }
Write-Host "`nAbri una conversacion nueva en Claude Code y escribi / para verlos."
Write-Host "Nota: el skill transcribir usa un script para Mac/Linux; en Windows explica como usar Whisper con Python."
