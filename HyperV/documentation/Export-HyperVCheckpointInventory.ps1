<#
.SYNOPSIS
Listet Hyper-V-Checkpoints fuer eine oder mehrere virtuelle Maschinen auf.

.DESCRIPTION
Dieses Skript basiert auf dem migrierten Skript Snapshots/List_HyperV_Snapshots.ps1
aus dem Repository powershell_HyperV. Es wurde fuer das Namensschema dieses
Repositories angepasst und kann optional auf eine einzelne VM eingeschraenkt werden.

.PARAMETER VMName
Optionaler Name einer virtuellen Maschine. Ohne Angabe werden Checkpoints aller VMs
auf dem lokalen Hyper-V-Host ausgegeben.

.EXAMPLE
PS> .\Export-HyperVCheckpointInventory.ps1

.EXAMPLE
PS> .\Export-HyperVCheckpointInventory.ps1 -VMName "SQL01"
#>

param(
    [Parameter(Mandatory = $false)]
    [string]$VMName
)

if ($VMName) {
    $virtualMachines = Get-VM -Name $VMName
}
else {
    $virtualMachines = Get-VM
}

$virtualMachines |
    Get-VMSnapshot |
    Select-Object VMName, Name, CreationTime, State |
    Format-Table -AutoSize
