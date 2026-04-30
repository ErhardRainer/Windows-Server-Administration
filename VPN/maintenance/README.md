# VPN/maintenance

Diese Skripte bereinigen Sitzungen, Zertifikate, Richtlinien, Profile, Gruppen, Routen und Adresspools. Sie unterstuetzen Wartungsfenster, Rueckbau und regelmaessige Betriebsbereinigung.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Clear-VpnStaleSessions.ps1](Clear-VpnStaleSessions.ps1) | [md](Clear-VpnStaleSessions.md) | Bereinigt VPN Stale Sessions nach definierten Regeln. |
| [Invoke-RrasServiceRestart.ps1](Invoke-RrasServiceRestart.ps1) | [md](Invoke-RrasServiceRestart.md) | Fuehrt RRAS Service Restart als gebuendelte Betriebsaufgabe aus. |
| [Invoke-VpnMaintenance.ps1](Invoke-VpnMaintenance.ps1) | [md](Invoke-VpnMaintenance.md) | Fuehrt VPN Maintenance als gebuendelte Betriebsaufgabe aus. |
| [Remove-NpsVpnPolicy.ps1](Remove-NpsVpnPolicy.ps1) | [md](Remove-NpsVpnPolicy.md) | Entfernt NPS VPN Policy kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnAddressPool.ps1](Remove-VpnAddressPool.ps1) | [md](Remove-VpnAddressPool.md) | Entfernt VPN Address Pool kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnCertificateBinding.ps1](Remove-VpnCertificateBinding.ps1) | [md](Remove-VpnCertificateBinding.md) | Entfernt VPN Certificate Binding kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnClientProfile.ps1](Remove-VpnClientProfile.ps1) | [md](Remove-VpnClientProfile.md) | Entfernt VPN Client Profile kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnConfiguration.ps1](Remove-VpnConfiguration.ps1) | [md](Remove-VpnConfiguration.md) | Entfernt VPN Configuration kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnExpiredCertificates.ps1](Remove-VpnExpiredCertificates.ps1) | [md](Remove-VpnExpiredCertificates.md) | Entfernt VPN Expired Certificates kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnRoute.ps1](Remove-VpnRoute.ps1) | [md](Remove-VpnRoute.md) | Entfernt VPN Route kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnUserFromGroup.ps1](Remove-VpnUserFromGroup.ps1) | [md](Remove-VpnUserFromGroup.md) | Entfernt VPN User From Group kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-VpnUserGroup.ps1](Remove-VpnUserGroup.ps1) | [md](Remove-VpnUserGroup.md) | Entfernt VPN User Group kontrolliert nach Freigabe oder Rueckbauplan. |
| [Rotate-VpnCertificates.ps1](Rotate-VpnCertificates.ps1) | [md](Rotate-VpnCertificates.md) | Wechselt VPN Certificates im Rahmen eines geplanten Rotationsprozesses. |
