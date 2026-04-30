# HyperV/audit

Dieser Ordner enthaelt Pruefskripte fuer Hyper-V-Umgebungen. Sie bewerten Zustand, Kapazitaet, Konfigurationsabweichungen und Risiken, ohne Reparaturen direkt auszufuehren.

Replikationsskripte, die automatisch Resyncs starten, liegen bewusst in `maintenance/`, weil sie den Betriebszustand veraendern.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Test-HyperVCheckpoints.ps1](Test-HyperVCheckpoints.ps1) | [md](Test-HyperVCheckpoints.md) | Prueft vorhandene Checkpoints auf Alter und Risiken. |
| [Test-HyperVHostCapacity.ps1](Test-HyperVHostCapacity.ps1) | [md](Test-HyperVHostCapacity.md) | Prueft Host-Kapazitaeten fuer CPU, RAM und Speicher. |
| [Test-HyperVIntegrationServices.ps1](Test-HyperVIntegrationServices.ps1) | [md](Test-HyperVIntegrationServices.md) | Prueft Integrationsdienste virtueller Maschinen. |
| [Test-HyperVReplicationHealth.ps1](Test-HyperVReplicationHealth.ps1) | [md](Test-HyperVReplicationHealth.md) | Prueft den Zustand der Hyper-V-Replikation ohne automatische Reparatur. |
| [Test-HyperVSnapshotAge.ps1](Test-HyperVSnapshotAge.ps1) | [md](Test-HyperVSnapshotAge.md) | Findet alte Snapshots beziehungsweise Checkpoints. |
| [Test-HyperVStoragePath.ps1](Test-HyperVStoragePath.ps1) | [md](Test-HyperVStoragePath.md) | Prueft VM-Speicherpfade auf Erreichbarkeit und Kapazitaet. |
| [Test-HyperVVhdFragmentation.ps1](Test-HyperVVhdFragmentation.ps1) | [md](Test-HyperVVhdFragmentation.md) | Prueft virtuelle Datentraeger auf Fragmentierung. |
| [Test-HyperVVirtualSwitch.ps1](Test-HyperVVirtualSwitch.ps1) | [md](Test-HyperVVirtualSwitch.md) | Prueft virtuelle Switches, VLANs und Adapterbindungen. |
| [Test-HyperVVmResourceAllocation.ps1](Test-HyperVVmResourceAllocation.ps1) | [md](Test-HyperVVmResourceAllocation.md) | Prueft CPU-, RAM- und Dynamic-Memory-Zuweisungen. |
