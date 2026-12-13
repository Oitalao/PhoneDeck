# Monta dist\Italophone e gera o instalador do PhoneDeck (dist\PhoneDeck-<versao>-setup.exe).
# Os programas prontos vêm da pasta acima de "fontes" (onde build.cmd e servidor\build.ps1 gravam),
# ou de outra pasta com -Origem: PhoneDeck.exe, italophone-servidor.jar, Italophone.apk, icone\ e
# scrcpy\ (scrcpy oficial, https://github.com/Genymobile/scrcpy, com o adb).
# Os nomes internos (pasta de instalação antiga, config, pacote do app) ficam os do tempo em que o programa
# se chamava Italophone, para a versão nova instalar por cima e manter as configurações.
param([string]$Versao = "1.5.1", [string]$Origem = "")
$ErrorActionPreference = 'Stop'
$fontes = $PSScriptRoot
$programa = if ($Origem) { $Origem } else { Split-Path $fontes -Parent }
$dist = Join-Path $fontes 'dist'
$alvo = Join-Path $dist 'Italophone'

if (Test-Path $alvo) { Remove-Item -Recurse -Force $alvo }
New-Item -ItemType Directory -Force $alvo | Out-Null
foreach ($f in 'PhoneDeck.exe', 'italophone-servidor.jar', 'Italophone.apk') {
    Copy-Item (Join-Path $programa $f) $alvo
}
Copy-Item -Recurse (Join-Path $programa 'icone') $alvo
Copy-Item -Recurse (Join-Path $programa 'scrcpy') $alvo
Copy-Item (Join-Path $fontes 'LICENSE') (Join-Path $alvo 'LICENSE.txt')

$iscc = Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe'
& $iscc "/DVersao=$Versao" (Join-Path $fontes 'instalador\Italophone.iss')
if ($LASTEXITCODE -ne 0) { throw "ISCC falhou" }
# nome fixo (sem versão) para os links releases/latest/download do README
Copy-Item (Join-Path $dist "PhoneDeck-$Versao-setup.exe") (Join-Path $dist 'PhoneDeck-setup.exe')
Copy-Item (Join-Path $programa 'Italophone.apk') (Join-Path $dist 'PhoneDeck.apk')
$somas = Get-ChildItem $dist -File | Where-Object Name -ne 'SHA256SUMS.txt' | ForEach-Object { "{0}  {1}" -f (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower(), $_.Name }
[IO.File]::WriteAllLines((Join-Path $dist 'SHA256SUMS.txt'), [string[]]$somas)
$somas
