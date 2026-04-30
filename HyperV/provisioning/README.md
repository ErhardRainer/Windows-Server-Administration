# HyperV/provisioning

Dieser Ordner enthaelt Skripte zum Anlegen, Importieren und Aendern von Hyper-V-Ressourcen. Dazu gehoeren VMs, Switches, Datentraeger, Netzwerkadapter, Replikation und VM-Kopien aus Checkpoint-Szenarien.

Die Skripte haben bewusst Seiteneffekte und sollten mit klaren Parametern, ausreichenden Rechten und geprueften Zielpfaden ausgefuehrt werden.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Add-HyperVDataDisk.ps1](Add-HyperVDataDisk.ps1) | [md](Add-HyperVDataDisk.md) | Fuegt einer VM einen Datentraeger hinzu. |
| [Add-HyperVNetworkAdapter.ps1](Add-HyperVNetworkAdapter.ps1) | [md](Add-HyperVNetworkAdapter.md) | Fuegt einer VM einen Netzwerkadapter hinzu. |
| [Enable-HyperVReplication.ps1](Enable-HyperVReplication.ps1) | [md](Enable-HyperVReplication.md) | Aktiviert Replikation fuer VMs. |
| [Import-HyperVVirtualMachine.ps1](Import-HyperVVirtualMachine.ps1) | [md](Import-HyperVVirtualMachine.md) | Importiert VMs aus Backup- oder Exportverzeichnissen. |
| [New-HyperVGeneration2Vm.ps1](New-HyperVGeneration2Vm.ps1) | [md](New-HyperVGeneration2Vm.md) | Erstellt Generation-2-VMs mit Standardwerten. |
| [New-HyperVVirtualMachine.ps1](New-HyperVVirtualMachine.ps1) | [md](New-HyperVVirtualMachine.md) | Erstellt neue virtuelle Maschinen. |
| [New-HyperVVirtualMachineFromCheckpoint.ps1](New-HyperVVirtualMachineFromCheckpoint.ps1) | [md](New-HyperVVirtualMachineFromCheckpoint.md) | Erstellt eine VM-Kopie und stellt einen Checkpoint wieder her. |
| [New-HyperVVirtualSwitch.ps1](New-HyperVVirtualSwitch.ps1) | [md](New-HyperVVirtualSwitch.md) | Erstellt virtuelle Switches. |
| [Resize-HyperVVirtualDisk.ps1](Resize-HyperVVirtualDisk.ps1) | [md](Resize-HyperVVirtualDisk.md) | Aendert die Groesse virtueller Datentraeger. |
| [Set-HyperVReplicationSettings.ps1](Set-HyperVReplicationSettings.ps1) | [md](Set-HyperVReplicationSettings.md) | Aendert Replikationseinstellungen. |
| [Set-HyperVVirtualSwitch.ps1](Set-HyperVVirtualSwitch.ps1) | [md](Set-HyperVVirtualSwitch.md) | Aendert Eigenschaften virtueller Switches. |
| [Set-HyperVVmNetwork.ps1](Set-HyperVVmNetwork.ps1) | [md](Set-HyperVVmNetwork.md) | Konfiguriert VM-Netzwerk und VLANs. |
| [Set-HyperVVmResources.ps1](Set-HyperVVmResources.ps1) | [md](Set-HyperVVmResources.md) | Aendert CPU-, RAM- und Dynamic-Memory-Einstellungen. |
| [Set-HyperVVmStartupOrder.ps1](Set-HyperVVmStartupOrder.ps1) | [md](Set-HyperVVmStartupOrder.md) | Setzt Startreihenfolge und Startverzoegerungen. |

## Migrierte Bereitstellungsaufgaben

- `Import-HyperVVirtualMachine.ps1` importiert VMs aus Backup- oder Exportverzeichnissen.
- `New-HyperVVirtualMachineFromCheckpoint.ps1` erstellt eine VM-Kopie und stellt darin einen Checkpoint wieder her.
