# WindowsServer/maintenance

Diese Skripte decken Wartung, Deaktivierung und Rueckbau auf Windows Servern ab. Sie bereinigen Protokolle und Datentraeger, entfernen Regeln, Zertifikate, Tasks, Rollen oder Gruppen und starten Dienste bei Bedarf kontrolliert.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Clear-WindowsEventLogsArchive.ps1](Clear-WindowsEventLogsArchive.ps1) | [md](Clear-WindowsEventLogsArchive.md) | Bereinigt Windows Event Logs Archive nach definierten Regeln. |
| [Disable-WindowsFeatureSet.ps1](Disable-WindowsFeatureSet.ps1) | [md](Disable-WindowsFeatureSet.md) | Deaktiviert Windows Feature Set kontrolliert nach Vorgabe. |
| [Disable-WindowsService.ps1](Disable-WindowsService.ps1) | [md](Disable-WindowsService.md) | Deaktiviert Windows Service kontrolliert nach Vorgabe. |
| [Invoke-WindowsDiskCleanup.ps1](Invoke-WindowsDiskCleanup.ps1) | [md](Invoke-WindowsDiskCleanup.md) | Fuehrt Windows Disk Cleanup als gebuendelte Betriebsaufgabe aus. |
| [Invoke-WindowsServerMaintenance.ps1](Invoke-WindowsServerMaintenance.ps1) | [md](Invoke-WindowsServerMaintenance.md) | Fuehrt Windows Server Maintenance als gebuendelte Betriebsaufgabe aus. |
| [Invoke-WindowsUpdateMaintenance.ps1](Invoke-WindowsUpdateMaintenance.ps1) | [md](Invoke-WindowsUpdateMaintenance.md) | Fuehrt Windows Update Maintenance als gebuendelte Betriebsaufgabe aus. |
| [Remove-WindowsCertificateBinding.ps1](Remove-WindowsCertificateBinding.ps1) | [md](Remove-WindowsCertificateBinding.md) | Entfernt Windows Certificate Binding kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsDriveLetter.ps1](Remove-WindowsDriveLetter.ps1) | [md](Remove-WindowsDriveLetter.md) | Entfernt Windows Drive Letter kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsEventSubscription.ps1](Remove-WindowsEventSubscription.ps1) | [md](Remove-WindowsEventSubscription.md) | Entfernt Windows Event Subscription kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsFirewallRule.ps1](Remove-WindowsFirewallRule.ps1) | [md](Remove-WindowsFirewallRule.md) | Entfernt Windows Firewall Rule kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsLocalAdminGroup.ps1](Remove-WindowsLocalAdminGroup.ps1) | [md](Remove-WindowsLocalAdminGroup.md) | Entfernt Windows Local Admin Group kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsLocalGroupMember.ps1](Remove-WindowsLocalGroupMember.ps1) | [md](Remove-WindowsLocalGroupMember.md) | Entfernt Windows Local Group Member kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsScheduledTask.ps1](Remove-WindowsScheduledTask.ps1) | [md](Remove-WindowsScheduledTask.md) | Entfernt Windows Scheduled Task kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-WindowsServerCertificate.ps1](Remove-WindowsServerCertificate.ps1) | [md](Remove-WindowsServerCertificate.md) | Entfernt Windows Server Certificate kontrolliert nach Freigabe oder Rueckbauplan. |
| [Restart-WindowsServiceIfStopped.ps1](Restart-WindowsServiceIfStopped.ps1) | [md](Restart-WindowsServiceIfStopped.md) | Startet Windows Service If Stopped kontrolliert neu. |
| [Uninstall-WindowsServerRole.ps1](Uninstall-WindowsServerRole.ps1) | [md](Uninstall-WindowsServerRole.md) | Deinstalliert Windows Server Role nach Rueckbauplan. |
