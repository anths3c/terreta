# Ejecutar dentro de DC01 desde su consola local elevada.
#Requires -RunAsAdministrator
[CmdletBinding()]
param([switch]$Aplicar, [switch]$RedInternaConfirmada)
$ErrorActionPreference = 'Stop'
$cs = Get-CimInstance Win32_ComputerSystem
if ($cs.Name -ne 'DC01' -or $cs.DomainRole -ne 2) { throw 'Solo para DC01 independiente antes de la promocion.' }
$adapters = @(Get-NetAdapter | Where-Object Status -eq 'Up')
if ($adapters.Count -ne 1) { throw 'Se necesita una unica interfaz activa.' }
$i = $adapters[0].ifIndex
$dir = Join-Path 'C:\Terreta\Evidencias' (Get-Date -Format 'yyyyMMdd-HHmmss')
New-Item $dir -ItemType Directory -Force | Out-Null
$features = @(Get-WindowsFeature | Where-Object Installed | Select-Object Name,DisplayName,FeatureType,InstallState)
if (!$features.Count) { throw 'Inventario vacio.' }
$features | Export-Csv "$dir\roles-antes.csv" -NoTypeInformation -Encoding UTF8
Get-NetIPConfiguration -InterfaceIndex $i | Format-List | Out-File "$dir\red-anterior.txt"
Write-Output "Inventario guardado en $dir"
$features | Where-Object FeatureType -eq 'Role' | Format-Table
if (!$Aplicar) { return }
if (!$RedInternaConfirmada) { throw 'Confirmar antes TERRETA-LAB en VirtualBox.' }
$ip = '10.10.20.10'
$old = @(Get-NetIPAddress -InterfaceIndex $i -AddressFamily IPv4 -ErrorAction SilentlyContinue)
if ($old | Where-Object { $_.PrefixOrigin -eq 'Manual' -and $_.IPAddress -ne $ip }) { throw 'Hay una IP manual previa. Revisar.' }
if (!($old | Where-Object IPAddress -eq $ip)) {
    New-NetIPAddress -InterfaceIndex $i -IPAddress $ip -PrefixLength 24 | Out-Null
}
Set-DnsClientServerAddress -InterfaceIndex $i -ResetServerAddresses
Start-Sleep -Seconds 5
$v4 = @(Get-NetIPAddress -InterfaceIndex $i -AddressFamily IPv4)
$cfg = Get-NetIPConfiguration -InterfaceIndex $i
$cfg | Format-List | Tee-Object -FilePath "$dir\red-interna.txt"
if ($v4.Count -ne 1 -or $v4[0].IPAddress -ne $ip -or $v4[0].PrefixLength -ne 24 -or $v4[0].AddressState -ne 'Preferred' -or $cfg.IPv4DefaultGateway -or $cfg.IPv6DefaultGateway) {
    throw 'Comprobar IP y rutas. No promover el servidor.'
}
Write-Output 'DC01 10.10.20.10/24 sin puerta de enlace. Pendiente validar aislamiento desde VirtualBox.'
