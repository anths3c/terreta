# Windows anfitrion. Sin -Aplicar solo consulta el estado de DC01.
[CmdletBinding()]
param([switch]$Aplicar)
$ErrorActionPreference = 'Stop'
$exe = Join-Path $env:ProgramFiles 'Oracle\VirtualBox\VBoxManage.exe'
if (!(Test-Path $exe)) { $exe = (Get-Command VBoxManage.exe).Source }
function Invoke-TerretaVBox {
    $out = & $exe @args
    if ($LASTEXITCODE -ne 0) { throw 'Fallo de VBoxManage. Revisar la consola antes de seguir.' }
    $out
}
$name = 'DC01-00-Sistema-Base'
$info = Invoke-TerretaVBox showvminfo DC01 --machinereadable
$info | Where-Object { $_ -match '^(name|VMState|nic\d+|intnet1|cableconnected1)=' }
if ($info -notcontains 'VMState="poweroff"') { throw 'Apagar DC01 por completo.' }
if ($info -notcontains 'nic1="nat"' -or ($info -match '^nic(?!1=)\d+="(?!none")')) {
    throw 'Se esperaba un unico adaptador 1 en NAT. Revisar sin modificar.'
}
if (!$Aplicar) { return }
$existing = Invoke-TerretaVBox snapshot DC01 list --machinereadable
if ($existing -match ('^SnapshotName[^=]*="' + $name + '"')) { throw 'Ya existe la instantanea base.' }
Invoke-TerretaVBox snapshot DC01 take $name --description 'Antes de red interna y AD DS'
$snaps = Invoke-TerretaVBox snapshot DC01 list --machinereadable
if ($snaps -notcontains ('CurrentSnapshotName="' + $name + '"')) { throw 'Comprobar instantanea. No se ha modificado la red.' }
Invoke-TerretaVBox modifyvm DC01 --nic1=intnet --intnet1=TERRETA-LAB --cable-connected1=on
$after = Invoke-TerretaVBox showvminfo DC01 --machinereadable
if ($after -notcontains 'nic1="intnet"' -or $after -notcontains 'intnet1="TERRETA-LAB"' -or $after -notcontains 'cableconnected1="on"') { throw 'Revisar adaptador 1 en VirtualBox.' }
$snaps | Where-Object { $_ -match '^CurrentSnapshotName=' }
$after | Where-Object { $_ -match '^(nic\d+|intnet1|cableconnected1)=' }
