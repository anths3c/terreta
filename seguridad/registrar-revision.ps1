#Requires -RunAsAdministrator
#Requires -Modules ScheduledTasks, ActiveDirectory
[CmdletBinding(SupportsShouldProcess)]
param()
$ErrorActionPreference = 'Stop'
if ($env:COMPUTERNAME -ne 'DC01' -or (Get-ADDomain).DNSRoot -ne 'ad.terreta.es') { throw 'Dominio incorrecto' }
$name = 'Terreta-RevisionContratos'
$script = 'C:\Program Files\Terreta\revisar-grupo.ps1'
$logDir = 'C:\Terreta\Auditoria'
foreach ($path in @($script, $logDir)) {
    if (!(Test-Path -LiteralPath $path)) { throw "Falta $path" }
}
if (Get-ScheduledTask | Where-Object { $_.TaskName -eq $name }) { throw 'La tarea ya existe' }
$account = ([System.Security.Principal.SecurityIdentifier]'S-1-5-20').Translate([System.Security.Principal.NTAccount]).Value
$principal = New-ScheduledTaskPrincipal -UserId $account -LogonType ServiceAccount -RunLevel Limited
$action = New-ScheduledTaskAction -Execute "$PSHOME\powershell.exe" -Argument ('-NoProfile -NonInteractive -File "{0}"' -f $script)
$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 5)
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 4)
if ($PSCmdlet.ShouldProcess($name, 'Registrar revision cada cinco minutos')) {
    Register-ScheduledTask -TaskName $name -Action $action -Trigger $trigger -Settings $settings -Principal $principal
}
