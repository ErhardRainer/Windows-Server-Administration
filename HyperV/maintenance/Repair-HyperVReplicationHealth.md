# Repair-HyperVReplicationHealth.ps1

Prueft Hyper-V-Replikationen, schreibt Replication-Logs, versendet bei Problemen einen HTML-Bericht per E-Mail und versucht kritische Replikationen neu zu synchronisieren.

## Herkunft

Migriert aus `powershell_HyperV/HyperV_Check_Replication.ps1`. Das Skript wurde nicht nach `audit/` gelegt, weil es mit `Resume-VMReplication` aktiv in den Betrieb eingreift.

## Voraussetzungen

- Hyper-V-Rolle und Hyper-V-PowerShell-Modul
- Konfigurationsdatei `mysettings.xml`
- Gueltige E-Mail- und Logpfade in der XML-Konfiguration

## Verwendung

```powershell
.\Repair-HyperVReplicationHealth.ps1
```

## Hinweise

Vor dem produktiven Einsatz muessen Zugangsdaten, SMTP-Server und Logpfade in der XML-Konfiguration geprueft werden.
