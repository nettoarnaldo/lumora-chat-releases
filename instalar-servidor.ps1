# Lumora Chat - instalacao do SERVIDOR da empresa (versao 4.6.0 ou mais nova)
# Uso: no computador servidor, abra o PowerShell COMO ADMINISTRADOR e cole:
#   irm https://github.com/nettoarnaldo/lumora-chat-releases/raw/main/instalar-servidor.ps1 | iex
#
# O que faz:
#   1. marca este computador como servidor (o app normal do Lumora nunca abre aqui e o servidor
#      nao aparece na lista de usuarios de ninguem);
#   2. baixa a versao mais recente publicada em Releases e instala sem perguntas;
#   3. liga o servico "Servidor Lumora Chat", que inicia junto com o Windows (antes de qualquer login),
#      guarda a lista de todos os contatos da rede e a repassa aos computadores que ligam.
# O servidor se atualiza sozinho, como os outros computadores.
# Para desligar o servidor depois (PowerShell como administrador):
#   powershell -ExecutionPolicy Bypass -File "$env:ProgramData\LumoraChatUpdater\lumora-updater.ps1" -Mode server-off
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) {
    Write-Host 'Abra o PowerShell como ADMINISTRADOR (botao direito > Executar como administrador) e cole o comando de novo.' -ForegroundColor Red
    return
}

# 1. marca o servidor ANTES de instalar
$root = Join-Path $env:ProgramData 'LumoraChatUpdater'
if (-not (Test-Path -LiteralPath $root)) { New-Item -ItemType Directory -Path $root | Out-Null }
[IO.File]::WriteAllText((Join-Path $root 'server.flag'), (Get-Date -Format 's'))

# 2. baixa e instala a versao mais recente
# Lumora must not be running here while it is installed (the server, or the status icon of whoever is logged on)
Write-Host 'Parando o Lumora Chat neste computador...'
Stop-ScheduledTask -TaskPath '\Lumora Chat\' -TaskName 'Servidor Lumora Chat' -ErrorAction SilentlyContinue
Get-Process -Name 'Lumora Chat' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

$api = 'https://api.github.com/repos/nettoarnaldo/lumora-chat-releases/releases/latest'
Write-Host 'Procurando a versao mais recente do Lumora Chat...'
$rel = Invoke-RestMethod -Uri $api -Headers @{ 'User-Agent' = 'Lumora-Chat-Installer' }
$asset = $rel.assets | Where-Object { $_.name -match '^Lumora-Chat-Setup-(\d+)\.(\d+)\.(\d+)\.exe$' } | Select-Object -First 1
if (-not $asset) { Write-Host 'Nenhum instalador encontrado na pagina de Releases.' -ForegroundColor Red; return }
$m = [regex]::Match($asset.name, '(\d+)\.(\d+)\.(\d+)')
$ver = New-Object System.Version([int]$m.Groups[1].Value, [int]$m.Groups[2].Value, [int]$m.Groups[3].Value)
if ($ver -lt (New-Object System.Version(4, 6, 0))) {
    Write-Host ("A versao publicada ({0}) ainda nao tem o modo servidor. Publique a 4.6.0 ou mais nova." -f $ver) -ForegroundColor Red
    Remove-Item -LiteralPath (Join-Path $root 'server.flag') -Force -ErrorAction SilentlyContinue
    return
}
$dest = Join-Path $env:TEMP $asset.name
Write-Host ("Baixando {0}..." -f $asset.name)
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $dest -Headers @{ 'User-Agent' = 'Lumora-Chat-Installer' }
try { Unblock-File -Path $dest } catch { }
Write-Host 'Instalando (sem perguntas)...'
$p = Start-Process -FilePath $dest -ArgumentList '/S' -Wait -PassThru
if ($p.ExitCode -ne 0) { Write-Host ("O instalador terminou com erro ({0})." -f $p.ExitCode) -ForegroundColor Red; return }

# 3. liga o servidor
$updater = Join-Path $root 'lumora-updater.ps1'
for ($i = 0; $i -lt 20 -and -not (Test-Path -LiteralPath $updater); $i++) { Start-Sleep -Seconds 1 }
if (-not (Test-Path -LiteralPath $updater)) { Write-Host 'Nao encontrei o atualizador do Lumora Chat apos a instalacao.' -ForegroundColor Red; return }
& "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File $updater -Mode server-on
Start-Sleep -Seconds 5

$task = Get-ScheduledTask -TaskPath '\Lumora Chat\' -TaskName 'Servidor Lumora Chat' -ErrorAction SilentlyContinue
$running = @(Get-CimInstance Win32_Process -Filter "Name = 'Lumora Chat.exe'" | Where-Object { $_.CommandLine -like '*--server*' }).Count -gt 0
if ($task -and $running) {
    Write-Host ''
    Write-Host 'Servidor do Lumora Chat instalado e funcionando.' -ForegroundColor Green
    Write-Host ("Versao: {0}. Ele inicia sozinho junto com o Windows." -f $ver)
    Write-Host ("Registro de atividade: {0}" -f (Join-Path $env:ProgramData 'LumoraChatServer\server.log'))
} else {
    Write-Host 'O servico foi registrado, mas nao parece estar rodando. Reinicie o servidor e confira o registro em' -ForegroundColor Yellow
    Write-Host (Join-Path $env:ProgramData 'LumoraChatServer\server.log')
}
