# Restore-HyperVCheckpoint.ps1

Stellt einen angegebenen Hyper-V-Checkpoint fuer eine VM wieder her.

## Herkunft

Migriert aus `powershell_HyperV/Snapshots/Apply_Snapshot.ps1` und beim Migrieren parametrisiert.

## Verwendung

```powershell
.\Restore-HyperVCheckpoint.ps1 -VMName "SQL01" -CheckpointName "BeforePatch"
.\Restore-HyperVCheckpoint.ps1 -VMName "SQL01" -CheckpointName "BeforePatch" -Force
```

## Hinweise

Mit `-Force` wird die Bestaetigung von `Restore-VMSnapshot` unterdrueckt.
