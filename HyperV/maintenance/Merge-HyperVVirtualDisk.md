# Merge-HyperVVirtualDisk.ps1

Fuehrt AVHDX-Differenzdatentraeger in ihre jeweilige Eltern-VHDX zusammen.

## Herkunft

Migriert aus `powershell_HyperV/MergeVHDs.ps1` und an das Namensschema dieses Repositories angepasst.

## Verwendung

```powershell
.\Merge-HyperVVirtualDisk.ps1 -directoryPath "D:\HyperV\VMs\SQL01\Virtual Hard Disks"
```

## Hinweise

Das Skript fragt interaktiv, ob vor dem Merge eine Kopie des Verzeichnisses erstellt werden soll. Vor dem Einsatz sollte ausreichend Speicherplatz vorhanden sein.
