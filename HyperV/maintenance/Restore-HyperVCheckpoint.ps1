<#
.SYNOPSIS
Stellt einen Hyper-V-Checkpoint fuer eine virtuelle Maschine wieder her.

.DESCRIPTION
Dieses Skript basiert auf dem migrierten Skript Snapshots/Apply_Snapshot.ps1 aus
dem Repository powershell_HyperV. Es wurde auf das Namensschema dieses Repositories
angepasst und nutzt Restore-VMSnapshot fuer das Anwenden eines Checkpoints.

.PARAMETER VMName
Name der virtuellen Maschine.

.PARAMETER CheckpointName
Name des wiederherzustellenden Checkpoints.

.PARAMETER Force
Unterdrueckt die interaktive Bestaetigung von Restore-VMSnapshot.

.EXAMPLE
PS> .\Restore-HyperVCheckpoint.ps1 -VMName "SQL01" -CheckpointName "BeforePatch"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$VMName,

    [Parameter(Mandatory = $true)]
    [string]$CheckpointName,

    [Parameter(Mandatory = $false)]
    [switch]$Force
)

$snapshot = Get-VM -Name $VMName | Get-VMSnapshot -Name $CheckpointName

if ($Force) {
    Restore-VMSnapshot -VMSnapshot $snapshot -Confirm:$false
}
else {
    Restore-VMSnapshot -VMSnapshot $snapshot
}
