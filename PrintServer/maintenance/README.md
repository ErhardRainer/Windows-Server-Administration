# PrintServer/maintenance

Diese Skripte halten Druckserver sauber und betriebsbereit. Sie leeren Queues, entfernen alte Jobs, Ports, Treiber oder Drucker und starten Warteschlangen beziehungsweise Spooler kontrolliert neu.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Clear-OldPrintJobs.ps1](Clear-OldPrintJobs.ps1) | [md](Clear-OldPrintJobs.md) | Bereinigt Old Print Jobs nach definierten Regeln. |
| [Clear-PrintQueue.ps1](Clear-PrintQueue.ps1) | [md](Clear-PrintQueue.md) | Bereinigt Print Queue nach definierten Regeln. |
| [Disable-PrinterSharing.ps1](Disable-PrinterSharing.ps1) | [md](Disable-PrinterSharing.md) | Deaktiviert Printer Sharing kontrolliert nach Vorgabe. |
| [Invoke-PrintServerCleanup.ps1](Invoke-PrintServerCleanup.ps1) | [md](Invoke-PrintServerCleanup.md) | Fuehrt Print Server Cleanup als gebuendelte Betriebsaufgabe aus. |
| [Remove-PrintDriver.ps1](Remove-PrintDriver.ps1) | [md](Remove-PrintDriver.md) | Entfernt Print Driver kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-Printer.ps1](Remove-Printer.ps1) | [md](Remove-Printer.md) | Entfernt Printer kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-PrinterPermission.ps1](Remove-PrinterPermission.ps1) | [md](Remove-PrinterPermission.md) | Entfernt Printer Permission kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-PrinterPort.ps1](Remove-PrinterPort.ps1) | [md](Remove-PrinterPort.md) | Entfernt Printer Port kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-PrintQueue.ps1](Remove-PrintQueue.ps1) | [md](Remove-PrintQueue.md) | Entfernt Print Queue kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-UnusedPrintDrivers.ps1](Remove-UnusedPrintDrivers.ps1) | [md](Remove-UnusedPrintDrivers.md) | Entfernt Unused Print Drivers kontrolliert nach Freigabe oder Rueckbauplan. |
| [Restart-PrinterQueue.ps1](Restart-PrinterQueue.ps1) | [md](Restart-PrinterQueue.md) | Startet Printer Queue kontrolliert neu. |
| [Restart-PrintSpoolerSafely.ps1](Restart-PrintSpoolerSafely.ps1) | [md](Restart-PrintSpoolerSafely.md) | Startet Print Spooler Safely kontrolliert neu. |
