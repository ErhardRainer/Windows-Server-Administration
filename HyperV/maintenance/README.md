# HyperV/maintenance

Dieser Ordner enthaelt Skripte fuer laufenden Betrieb, Backup, Restore, Reparatur, Optimierung und Rueckbau. Hier liegen bewusst Skripte, die VMs starten, Replikationen anstossen, Checkpoints wiederherstellen oder Datentraeger zusammenfuehren.

Vor produktivem Einsatz sollten Wartungsfenster, Backups, Speicherplatz, Benachrichtigungen und Rueckfallwege geklaert sein.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Backup-HyperVVirtualMachine.ps1](Backup-HyperVVirtualMachine.ps1) | [md](Backup-HyperVVirtualMachine.md) | Exportiert VMs in ein Backup-Ziel. |
| [Checkpoint-HyperVVirtualMachine.ps1](Checkpoint-HyperVVirtualMachine.ps1) | [md](Checkpoint-HyperVVirtualMachine.md) | Erstellt kontrollierte VM-Checkpoints. |
| [Disable-HyperVReplication.ps1](Disable-HyperVReplication.ps1) | [md](Disable-HyperVReplication.md) | Deaktiviert Replikation fuer VMs. |
| [Merge-HyperVVirtualDisk.ps1](Merge-HyperVVirtualDisk.ps1) | [md](Merge-HyperVVirtualDisk.md) | Fuehrt AVHDX-Differenzdatentraeger zusammen. |
| [Move-HyperVVirtualMachineStorage.ps1](Move-HyperVVirtualMachineStorage.ps1) | [md](Move-HyperVVirtualMachineStorage.md) | Verschiebt VM-Speicher. |
| [Optimize-HyperVDisk.ps1](Optimize-HyperVDisk.ps1) | [md](Optimize-HyperVDisk.md) | Optimiert virtuelle Datentraeger. |
| [Remove-HyperVCheckpoint.ps1](Remove-HyperVCheckpoint.ps1) | [md](Remove-HyperVCheckpoint.md) | Entfernt einzelne Checkpoints. |
| [Remove-HyperVDataDisk.ps1](Remove-HyperVDataDisk.ps1) | [md](Remove-HyperVDataDisk.md) | Entfernt Datentraeger aus VMs. |
| [Remove-HyperVNetworkAdapter.ps1](Remove-HyperVNetworkAdapter.ps1) | [md](Remove-HyperVNetworkAdapter.md) | Entfernt virtuelle Netzwerkadapter. |
| [Remove-HyperVVirtualMachine.ps1](Remove-HyperVVirtualMachine.ps1) | [md](Remove-HyperVVirtualMachine.md) | Entfernt virtuelle Maschinen. |
| [Remove-HyperVVirtualSwitch.ps1](Remove-HyperVVirtualSwitch.ps1) | [md](Remove-HyperVVirtualSwitch.md) | Entfernt virtuelle Switches. |
| [Remove-OldHyperVCheckpoints.ps1](Remove-OldHyperVCheckpoints.ps1) | [md](Remove-OldHyperVCheckpoints.md) | Entfernt alte Checkpoints nach Regeln. |
| [Repair-HyperVReplicationHealth.ps1](Repair-HyperVReplicationHealth.ps1) | [md](Repair-HyperVReplicationHealth.md) | Prueft Replikation, meldet Fehler und startet Resync fuer kritische Faelle. |
| [Restart-HyperVVirtualMachineIfStopped.ps1](Restart-HyperVVirtualMachineIfStopped.ps1) | [md](Restart-HyperVVirtualMachineIfStopped.md) | Startet definierte VMs, wenn sie nicht laufen. |
| [Restore-HyperVCheckpoint.ps1](Restore-HyperVCheckpoint.ps1) | [md](Restore-HyperVCheckpoint.md) | Stellt einen angegebenen Checkpoint wieder her. |
| [Update-HyperVIntegrationServices.ps1](Update-HyperVIntegrationServices.ps1) | [md](Update-HyperVIntegrationServices.md) | Aktualisiert Integrationskomponenten. |

## Migrierte Betriebsaufgaben

- `Repair-HyperVReplicationHealth.ps1` uebernimmt die Replikationspruefung aus dem Quell-Repo und kann kritische Replikationen neu synchronisieren.
- `Restart-HyperVVirtualMachineIfStopped.ps1` ueberwacht ausgewaehlte VMs und startet sie bei Bedarf.
- `Backup-HyperVVirtualMachine.ps1` exportiert VMs in ein Backup-Ziel.
- `Merge-HyperVVirtualDisk.ps1` fuehrt AVHDX-Differenzdatentraeger zusammen.
- `Restore-HyperVCheckpoint.ps1` stellt Checkpoints wieder her.
