# HyperV

Dieser Ordner enthaelt Skripte fuer Hyper-V-Hosts, virtuelle Maschinen, Checkpoints, virtuelle Datentraeger, Replikation, virtuelle Switches und den laufenden VM-Betrieb.

Ein Teil der produktiven Skripte wurde aus `C:\_Git\GitHub\powershell_HyperV` migriert und an das Verb-Noun-Namensschema dieses Repositories angepasst. Die urspruengliche README des Quell-Repos diente als Vorlage fuer Struktur, Kurzbeschreibung, Voraussetzungen und Hinweise.

## Unterordner

| Ordner | Zweck |
|---|---|
| [documentation/](documentation/README.md) | Read-only-Inventare und Dokumentation zu Hosts, VMs, Switches, Datentraegern, Checkpoints und Replikation. |
| [audit/](audit/README.md) | Pruefskripte fuer Zustand, Kapazitaet, Risiken und Abweichungen. |
| [provisioning/](provisioning/README.md) | Skripte zum Anlegen, Importieren und Aendern von Hyper-V-Ressourcen. |
| [maintenance/](maintenance/README.md) | Wartung, Backup, Reparatur, Restore, Optimierung und Rueckbau. |

## Migrierte Skripte

| Quelle | Ziel | Einordnung |
|---|---|---|
| `HyperV_Check_Replication.ps1` | [Repair-HyperVReplicationHealth.ps1](maintenance/Repair-HyperVReplicationHealth.ps1) | Wartung: prueft Replikation und startet Resync fuer kritische Faelle. |
| `HyperV_restart.ps1` | [Restart-HyperVVirtualMachineIfStopped.ps1](maintenance/Restart-HyperVVirtualMachineIfStopped.ps1) | Wartung: startet ausgefallene VMs und kann per E-Mail melden. |
| `HyperV_Import.ps1` | [Import-HyperVVirtualMachine.ps1](provisioning/Import-HyperVVirtualMachine.ps1) | Provisioning: listet und importiert VM-Backups. |
| `HyperV_Sichern.ps1` | [Backup-HyperVVirtualMachine.ps1](maintenance/Backup-HyperVVirtualMachine.ps1) | Wartung: exportiert VMs in ein Backup-Ziel. |
| `MergeVHDs.ps1` | [Merge-HyperVVirtualDisk.ps1](maintenance/Merge-HyperVVirtualDisk.ps1) | Wartung: fuehrt AVHDX/VHDX-Ketten zusammen. |
| `Snapshots/List_HyperV_Snapshots.ps1` | [Export-HyperVCheckpointInventory.ps1](documentation/Export-HyperVCheckpointInventory.ps1) | Dokumentation: listet Checkpoints. |
| `Snapshots/Apply_Snapshot.ps1` | [Restore-HyperVCheckpoint.ps1](maintenance/Restore-HyperVCheckpoint.ps1) | Wartung: stellt Checkpoints wieder her. |
| `Snapshots/VMfromSnapshot.ps1` | [New-HyperVVirtualMachineFromCheckpoint.ps1](provisioning/New-HyperVVirtualMachineFromCheckpoint.ps1) | Provisioning: erstellt VM-Kopie aus Checkpoint-Szenario. |

## Betriebsnotizen

- Skripte in `documentation/` und `audit/` sollen standardmaessig keine Aenderungen am Hyper-V-Host vornehmen.
- Migrierte Skripte mit Seiteneffekten liegen in `maintenance/` oder `provisioning/`.
- Vor produktivem Einsatz muessen Pfade, XML-Konfigurationen, E-Mail-Einstellungen und Berechtigungen geprueft werden.
