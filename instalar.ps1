# Lumora Chat - instalacao pela internet (sem o aviso azul do Windows)
# Uso: abra o PowerShell e cole:
#   irm https://github.com/nettoarnaldo/lumora-chat-releases/raw/main/instalar.ps1 | iex
#
# Baixa a versao mais recente publicada em Releases e abre o instalador. Como o download e feito pelo
# PowerShell (e nao pelo navegador), o Windows nao marca o arquivo como "vindo da internet", entao o
# aviso azul "O Windows protegeu o computador" nao aparece.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$api = 'https://api.github.com/repos/nettoarnaldo/lumora-chat-releases/releases/latest'
Write-Host 'Procurando a versao mais recente do Lumora Chat...'
$rel = Invoke-RestMethod -Uri $api -Headers @{ 'User-Agent' = 'Lumora-Chat-Installer' }
$asset = $rel.assets | Where-Object { $_.name -match '^Lumora-Chat-Setup-\d+\.\d+\.\d+\.exe$' } | Select-Object -First 1
if (-not $asset) { Write-Host 'Nenhum instalador encontrado na pagina de Releases.' -ForegroundColor Red; return }

$dest = Join-Path $env:TEMP $asset.name
Write-Host ("Baixando {0}..." -f $asset.name)
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $dest -Headers @{ 'User-Agent' = 'Lumora-Chat-Installer' }
# por garantia, remove qualquer marca de "vindo da internet"
try { Unblock-File -Path $dest } catch { }

Write-Host 'Abrindo o instalador...'
Start-Process -FilePath $dest
Write-Host 'Pronto. Siga as instrucoes do instalador.'
