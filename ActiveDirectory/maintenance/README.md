# ActiveDirectory/maintenance

Diese Skripte decken laufende Pflege, Bereinigung und Rueckbau im AD ab. Sie sollten besonders kontrolliert eingesetzt werden, weil sie Konten, Gruppen, OUs, DNS-Eintraege oder GPO-Links deaktivieren oder entfernen koennen.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Disable-ADInactiveUsers.ps1](Disable-ADInactiveUsers.ps1) | [md](Disable-ADInactiveUsers.md) | Deaktiviert AD Inactive Users kontrolliert nach Vorgabe. |
| [Invoke-ADMaintenance.ps1](Invoke-ADMaintenance.ps1) | [md](Invoke-ADMaintenance.md) | Fuehrt AD Maintenance als gebuendelte Betriebsaufgabe aus. |
| [Invoke-ADRecycleBinCleanup.ps1](Invoke-ADRecycleBinCleanup.ps1) | [md](Invoke-ADRecycleBinCleanup.md) | Fuehrt AD Recycle Bin Cleanup als gebuendelte Betriebsaufgabe aus. |
| [Remove-ADComputerAccount.ps1](Remove-ADComputerAccount.ps1) | [md](Remove-ADComputerAccount.md) | Entfernt AD Computer Account kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-ADDnsRecord.ps1](Remove-ADDnsRecord.ps1) | [md](Remove-ADDnsRecord.md) | Entfernt AD DNS Record kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-ADGpoLink.ps1](Remove-ADGpoLink.ps1) | [md](Remove-ADGpoLink.md) | Entfernt AD GPO Link kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-ADGroup.ps1](Remove-ADGroup.ps1) | [md](Remove-ADGroup.md) | Entfernt AD Group kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-ADOrganizationalUnit.ps1](Remove-ADOrganizationalUnit.ps1) | [md](Remove-ADOrganizationalUnit.md) | Entfernt AD Organizational Unit kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-ADServiceAccount.ps1](Remove-ADServiceAccount.ps1) | [md](Remove-ADServiceAccount.md) | Entfernt AD Service Account kontrolliert nach Freigabe oder Rueckbauplan. |
| [Remove-ADUser.ps1](Remove-ADUser.ps1) | [md](Remove-ADUser.md) | Entfernt AD User kontrolliert nach Freigabe oder Rueckbauplan. |
| [Reset-ADExpiredServiceAccountPassword.ps1](Reset-ADExpiredServiceAccountPassword.ps1) | [md](Reset-ADExpiredServiceAccountPassword.md) | Setzt AD Expired Service Account Password kontrolliert auf einen definierten Zustand zurueck. |
