# Import-HyperVVirtualMachine.ps1

Importiert eine oder mehrere Hyper-V-VMs aus einem Backup-Verzeichnis oder listet vorhandene VM-Backups auf.

## Herkunft

Migriert aus `powershell_HyperV/HyperV_Import.ps1` und an das Namensschema dieses Repositories angepasst.

## Verwendung

```powershell
.\Import-HyperVVirtualMachine.ps1 -Type List -ImportPath "\\server\Backup\HyperV"
.\Import-HyperVVirtualMachine.ps1 -Type Import -ImportPath "\\server\Backup\HyperV" -Name "SQL01"
```

## Hinweise

Das Skript muss mit Administratorrechten ausgefuehrt werden. Ohne `VmPath` und `VhdPath` werden die Standardpfade des Hyper-V-Hosts verwendet.
