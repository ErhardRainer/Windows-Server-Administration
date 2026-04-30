<#
.SYNOPSIS
Erstellt eine kopierte Hyper-V-VM und stellt darin einen Checkpoint wieder her.

.DESCRIPTION
Dieses Skript basiert auf dem migrierten Skript Snapshots/VMfromSnapshot.ps1 aus
dem Repository powershell_HyperV. Es exportiert eine Quell-VM, importiert daraus
eine neue Kopie und stellt anschliessend einen angegebenen Checkpoint wieder her.

.PARAMETER OriginalVMName
Name der bestehenden Quell-VM.

.PARAMETER CheckpointName
Name des Checkpoints, der in der kopierten VM wiederhergestellt werden soll.

.PARAMETER ExportPath
Pfad, in den die Quell-VM exportiert wird.

.PARAMETER CopiedVMName
Name fuer die importierte VM-Kopie.

.PARAMETER VirtualMachinePath
Optionaler Zielpfad fuer die VM-Konfiguration. Ohne Angabe wird der Hyper-V-Standardpfad verwendet.

.PARAMETER VirtualHardDiskPath
Optionaler Zielpfad fuer virtuelle Festplatten. Ohne Angabe wird der Hyper-V-Standardpfad verwendet.

.EXAMPLE
PS> .\New-HyperVVirtualMachineFromCheckpoint.ps1 -OriginalVMName "SQL01" -CheckpointName "BeforePatch" -ExportPath "D:\Export" -CopiedVMName "SQL01-Test"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$OriginalVMName,

    [Parameter(Mandatory = $true)]
    [string]$CheckpointName,

    [Parameter(Mandatory = $true)]
    [string]$ExportPath,

    [Parameter(Mandatory = $true)]
    [string]$CopiedVMName,

    [Parameter(Mandatory = $false)]
    [string]$VirtualMachinePath,

    [Parameter(Mandatory = $false)]
    [string]$VirtualHardDiskPath
)

if (-not (Test-Path -LiteralPath $ExportPath)) {
    New-Item -Path $ExportPath -ItemType Directory -Force | Out-Null
}

Write-Host "Exportiere Quell-VM $OriginalVMName nach $ExportPath"
Export-VM -Name $OriginalVMName -Path $ExportPath

$exportedVmPath = Join-Path -Path $ExportPath -ChildPath $OriginalVMName
$vmConfiguration = Get-ChildItem -Path $exportedVmPath -Recurse -Filter '*.vmcx' | Select-Object -First 1

if (-not $vmConfiguration) {
    throw "Keine VM-Konfiguration (.vmcx) im Exportpfad gefunden: $exportedVmPath"
}

$importParameters = @{
    Path          = $vmConfiguration.FullName
    Copy          = $true
    GenerateNewId = $true
}

if ($VirtualMachinePath) {
    $importParameters.VirtualMachinePath = $VirtualMachinePath
}

if ($VirtualHardDiskPath) {
    $importParameters.VhdDestinationPath = $VirtualHardDiskPath
}

Write-Host "Importiere VM-Kopie als $CopiedVMName"
$importedVm = Import-VM @importParameters
Rename-VM -VM $importedVm -NewName $CopiedVMName

$snapshot = Get-VM -Name $CopiedVMName | Get-VMSnapshot -Name $CheckpointName
Restore-VMSnapshot -VMSnapshot $snapshot -Confirm:$false

Write-Host "VM $CopiedVMName wurde erstellt und Checkpoint $CheckpointName wurde wiederhergestellt."
