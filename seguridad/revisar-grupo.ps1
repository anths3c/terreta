# DC01 tras la promocion. Consulta el grupo sin modificar el directorio.
$ErrorActionPreference = 'Stop'
if ($env:COMPUTERNAME -ne 'DC01' -or (Get-ADDomain).DNSRoot -ne 'ad.terreta.es') { throw 'Dominio incorrecto' }
$dir = 'C:\Terreta\Auditoria'
if (!(Test-Path -LiteralPath $dir -PathType Container)) { throw 'Falta el directorio de auditoria' }
$allowed = @('jesus.verdejo')
$members = @(Get-ADGroupMember -Identity DL_Contratos_Lectura -Recursive)
$events = foreach ($member in $members) {
    $status = if ($member.objectClass -eq 'user' -and $allowed -contains $member.SamAccountName) { 'allowed_member' } else { 'unexpected_member' }
    [ordered]@{
        terreta_event = $status
        group_name = 'DL_Contratos_Lectura'
        account = $member.SamAccountName
        member_sid = [string]$member.SID
        observed_utc = [datetime]::UtcNow.ToString('o')
    } | ConvertTo-Json -Compress
}
if (!$events) { throw 'Grupo vacio. Revisar la linea base.' }
[IO.File]::AppendAllLines("$dir\grupos.jsonl", [string[]]$events, [Text.UTF8Encoding]::new($false))
$events
