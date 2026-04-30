# HyperV/documentation

Dieser Ordner enthaelt read-only Skripte zur Inventarisierung und Dokumentation von Hyper-V. Dazu gehoeren Hosts, Cluster, virtuelle Maschinen, Switches, Datentraeger, Checkpoints und Replikation.

Die Skripte sind fuer Betriebsdokumentation, Migrationen, Kapazitaetsplanung und regelmaessige Uebergaben gedacht. Sie sollen keine Aenderungen an VMs oder Hosts vornehmen.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Export-HyperVCheckpointInventory.ps1](Export-HyperVCheckpointInventory.ps1) | [md](Export-HyperVCheckpointInventory.md) | Listet Hyper-V-Checkpoints/Snapshots fuer VMs auf. |
| [Export-HyperVClusterInventory.ps1](Export-HyperVClusterInventory.ps1) | [md](Export-HyperVClusterInventory.md) | Inventarisiert Hyper-V-Cluster, Nodes und Rollen. |
| [Export-HyperVDocumentation.ps1](Export-HyperVDocumentation.ps1) | [md](Export-HyperVDocumentation.md) | Erstellt eine allgemeine Hyper-V-Dokumentation. |
| [Export-HyperVHostInventory.ps1](Export-HyperVHostInventory.ps1) | [md](Export-HyperVHostInventory.md) | Inventarisiert Hyper-V-Hosts, Netzwerke und Speicherorte. |
| [Export-HyperVReplicationConfiguration.ps1](Export-HyperVReplicationConfiguration.ps1) | [md](Export-HyperVReplicationConfiguration.md) | Dokumentiert Replikationskonfigurationen. |
| [Export-HyperVVirtualDiskInventory.ps1](Export-HyperVVirtualDiskInventory.ps1) | [md](Export-HyperVVirtualDiskInventory.md) | Inventarisiert virtuelle Datentraeger und Speicherpfade. |
| [Export-HyperVVirtualMachineInventory.ps1](Export-HyperVVirtualMachineInventory.ps1) | [md](Export-HyperVVirtualMachineInventory.md) | Dokumentiert virtuelle Maschinen und Ressourcen. |
| [Export-HyperVVirtualSwitchInventory.ps1](Export-HyperVVirtualSwitchInventory.ps1) | [md](Export-HyperVVirtualSwitchInventory.md) | Dokumentiert virtuelle Switches, Uplinks und VLANs. |

## Migrierte Dokumentationsaufgabe

- `Export-HyperVCheckpointInventory.ps1` ersetzt die einfache Snapshot-Liste aus dem Quell-Repo durch eine parametrisierte Checkpoint-Uebersicht.
