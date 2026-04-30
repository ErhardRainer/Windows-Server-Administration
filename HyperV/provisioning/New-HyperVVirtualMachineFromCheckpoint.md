# New-HyperVVirtualMachineFromCheckpoint.ps1

Erstellt aus einer bestehenden Hyper-V-VM eine Kopie und stellt darin einen angegebenen Checkpoint wieder her.

## Herkunft

Migriert aus `powershell_HyperV/Snapshots/VMfromSnapshot.ps1` und beim Migrieren parametrisiert.

## Verwendung

```powershell
.\New-HyperVVirtualMachineFromCheckpoint.ps1 -OriginalVMName "SQL01" -CheckpointName "BeforePatch" -ExportPath "D:\Export" -CopiedVMName "SQL01-Test"
```

## Hinweise

Das Skript exportiert die Quell-VM, importiert sie mit neuer ID, benennt sie um und stellt danach den angegebenen Checkpoint wieder her.
