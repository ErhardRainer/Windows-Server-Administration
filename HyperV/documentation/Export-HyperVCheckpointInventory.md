# Export-HyperVCheckpointInventory.ps1

Listet Hyper-V-Checkpoints fuer eine einzelne VM oder fuer alle VMs auf dem lokalen Host auf.

## Herkunft

Migriert aus `powershell_HyperV/Snapshots/List_HyperV_Snapshots.ps1` und an das Namensschema dieses Repositories angepasst.

## Verwendung

```powershell
.\Export-HyperVCheckpointInventory.ps1
.\Export-HyperVCheckpointInventory.ps1 -VMName "SQL01"
```

## Hinweise

Das Skript ist read-only und gibt VM-Name, Checkpoint-Name, Erstellungszeit und Status aus.
