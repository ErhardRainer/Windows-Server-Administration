# Restart-HyperVVirtualMachineIfStopped.ps1

Prueft definierte Hyper-V-VMs und startet sie, wenn sie nicht laufen. Optional werden E-Mail-Einstellungen aus einer XML-Konfigurationsdatei geladen.

## Herkunft

Migriert aus `powershell_HyperV/HyperV_restart.ps1` und an das Namensschema dieses Repositories angepasst.

## Verwendung

```powershell
.\Restart-HyperVVirtualMachineIfStopped.ps1 -VMNames "MS BI", "SQL Server" -ConfigPath "mysettings.xml"
```

## Hinweise

Das Skript hat Seiteneffekte, weil es VMs startet. Es gehoert deshalb in `maintenance/`.
