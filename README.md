# Windows-Server-Administration

PowerShell-Skripte rund um typische Aufgaben in Windows-Server-Umgebungen.

Das Repository ist fachlich nach Serverrollen beziehungsweise Administrationsbereichen gegliedert. Innerhalb jeder Rolle werden Skripte nach ihrem Zweck sortiert: Dokumentation, Bereitstellung, Pruefung und Wartung.

## Struktur

| Ordner | Zweck |
|---|---|
| [`ActiveDirectory/`](#activedirectory) | Benutzer, Gruppen, OUs, GPOs, Berechtigungen und AD-Dokumentation. |
| [`HyperV/`](#hyperv) | Hyper-V-Hosts, virtuelle Maschinen, Checkpoints, Replikation und VM-Betrieb. |
| [`PrintServer/`](#printserver) | Druckwarteschlangen, Treiber, Ports, Berechtigungen und Clienttests. |
| [`FileServer/`](#fileserver) | Freigaben, NTFS-Rechte, Volumes, Dateiserver-Checks und Wartung. |
| [`VPN/`](#vpn) | RRAS/VPN-Konfiguration, Audit, Zertifikate und Remotezugriff. |
| [`WindowsServer/`](#windowsserver) | Rollenuebergreifende Serverinventarisierung, Baseline-Checks und allgemeine Serverwartung. |
| [`Common/`](#common) | Wiederverwendbare Bausteine fuer Logging, Export und Remoting. |
| [`docs/`](#docs) | Uebergeordnete Dokumentation zum Repository und zu Betriebsentscheidungen. |
| [`examples/`](#examples) | Beispielaufrufe, Musterparameter und kleine Demo-Szenarien. |

## Zweckordner je Rolle

| Unterordner | Bedeutung |
|---|---|
| `documentation/` | Read-only-Skripte zur Inventarisierung und Dokumentation. |
| `provisioning/` | Skripte, die Objekte, Rollen oder Konfigurationen anlegen. |
| `audit/` | Pruefskripte fuer Abweichungen, Risiken und Betriebszustand. |
| `maintenance/` | Wartungs- und Betriebsaufgaben. |

## Skriptuebersicht

Die folgenden Tabellen listen die vorhandenen Skripte und Skript-Ideen je fachlichem Ordner. Innerhalb der grossen Bereiche sind die Tabellen nach Unterordnern gegliedert, damit Dokumentation, Pruefung, Bereitstellung und Wartung leichter unterscheidbar bleiben.

### ActiveDirectory

Dieser Bereich sammelt Skripte fuer Verzeichnisdienste, Identitaeten und AD-nahe Infrastruktur. Die Unterabschnitte trennen Inventarisierung, Pruefung, Bereitstellung und kontrollierte Rueckbau- beziehungsweise Wartungsaufgaben.

#### [`documentation/`](ActiveDirectory/documentation/README.md)

Diese Skripte lesen AD-Strukturen und AD-nahe Konfigurationen aus, ohne Zielobjekte zu veraendern. Sie sind fuer Inventare, Uebergaben, Audits und regelmaessige Betriebsdokumentation gedacht.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `documentation/Export-ActiveDirectoryDocumentation.ps1` | [ps1](ActiveDirectory/documentation/Export-ActiveDirectoryDocumentation.ps1) | [md](ActiveDirectory/documentation/Export-ActiveDirectoryDocumentation.md) | Liest Active Directory Documentation aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADComputerInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADComputerInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADComputerInventory.md) | Liest AD Computer Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADDelegationReport.ps1` | [ps1](ActiveDirectory/documentation/Export-ADDelegationReport.ps1) | [md](ActiveDirectory/documentation/Export-ADDelegationReport.md) | Liest AD Delegation Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADDnsZoneInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADDnsZoneInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADDnsZoneInventory.md) | Liest AD DNS Zone Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADFineGrainedPasswordPolicy.ps1` | [ps1](ActiveDirectory/documentation/Export-ADFineGrainedPasswordPolicy.ps1) | [md](ActiveDirectory/documentation/Export-ADFineGrainedPasswordPolicy.md) | Liest AD Fine Grained Password Policy aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADGpoReport.ps1` | [ps1](ActiveDirectory/documentation/Export-ADGpoReport.ps1) | [md](ActiveDirectory/documentation/Export-ADGpoReport.md) | Liest AD GPO Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADGroupInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADGroupInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADGroupInventory.md) | Liest AD Group Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADGroupPolicyLinkInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADGroupPolicyLinkInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADGroupPolicyLinkInventory.md) | Liest AD Group Policy Link Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADOrganizationalUnitInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADOrganizationalUnitInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADOrganizationalUnitInventory.md) | Liest AD Organizational Unit Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADPrivilegedGroupInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADPrivilegedGroupInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADPrivilegedGroupInventory.md) | Liest AD Privileged Group Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADServiceAccountInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADServiceAccountInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADServiceAccountInventory.md) | Liest AD Service Account Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADUserInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADUserInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADUserInventory.md) | Liest AD User Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADTrustInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADTrustInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADTrustInventory.md) | Liest AD-Vertrauensstellungen (Forest- und Domain-Trusts) aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADSiteInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADSiteInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADSiteInventory.md) | Liest AD Sites, Subnetze und Standortverknuepfungen aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADSchemaInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADSchemaInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADSchemaInventory.md) | Liest AD-Schema-Version und benutzerdefinierte Schema-Erweiterungen aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADAuditPolicy.ps1` | [ps1](ActiveDirectory/documentation/Export-ADAuditPolicy.ps1) | [md](ActiveDirectory/documentation/Export-ADAuditPolicy.md) | Liest die konfigurierten Auditrichtlinien auf Domaincontrollern aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADDefaultDomainPolicy.ps1` | [ps1](ActiveDirectory/documentation/Export-ADDefaultDomainPolicy.ps1) | [md](ActiveDirectory/documentation/Export-ADDefaultDomainPolicy.md) | Liest die Standarddomaenenrichtlinie und Standarddomaenencontrollerrichtlinie aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADDomainControllerInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADDomainControllerInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADDomainControllerInventory.md) | Liest Domaincontroller, Rollen, Site-Zuordnung und Betriebssystemstaende aus und erstellt eine Uebersicht. |
| `documentation/Export-ADFsmORoleInventory.ps1` | [ps1](ActiveDirectory/documentation/Export-ADFsmORoleInventory.ps1) | [md](ActiveDirectory/documentation/Export-ADFsmORoleInventory.md) | Liest FSMO-Rolleninhaber und Rollenverteilung aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-ADGpoBackupReport.ps1` | [ps1](ActiveDirectory/documentation/Export-ADGpoBackupReport.ps1) | [md](ActiveDirectory/documentation/Export-ADGpoBackupReport.md) | Dokumentiert vorhandene GPO-Backups mit Version, Datum und Zielpfad. |
| `documentation/Export-ADGroupNestingReport.ps1` | [ps1](ActiveDirectory/documentation/Export-ADGroupNestingReport.ps1) | [md](ActiveDirectory/documentation/Export-ADGroupNestingReport.md) | Erstellt eine Uebersicht verschachtelter Gruppen und Mitgliedschaftspfade. |

#### [`audit/`](ActiveDirectory/audit/README.md)

Diese Skripte pruefen Active Directory auf Abweichungen, Risiken und Betriebsprobleme. Im Fokus stehen Replikation, Kontozustaende, Kennwortrichtlinien, Delegationen und privilegierte Nutzung.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `audit/Test-ADAccountLockoutSources.ps1` | [ps1](ActiveDirectory/audit/Test-ADAccountLockoutSources.ps1) | [md](ActiveDirectory/audit/Test-ADAccountLockoutSources.md) | Prueft AD Account Lockout Sources auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADDelegationRisks.ps1` | [ps1](ActiveDirectory/audit/Test-ADDelegationRisks.ps1) | [md](ActiveDirectory/audit/Test-ADDelegationRisks.md) | Prueft AD Delegation Risks auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADDnsRecordAging.ps1` | [ps1](ActiveDirectory/audit/Test-ADDnsRecordAging.ps1) | [md](ActiveDirectory/audit/Test-ADDnsRecordAging.md) | Prueft AD DNS Record Aging auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADDomainControllerServices.ps1` | [ps1](ActiveDirectory/audit/Test-ADDomainControllerServices.ps1) | [md](ActiveDirectory/audit/Test-ADDomainControllerServices.md) | Prueft AD Domain Controller Services auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADGroupMembership.ps1` | [ps1](ActiveDirectory/audit/Test-ADGroupMembership.ps1) | [md](ActiveDirectory/audit/Test-ADGroupMembership.md) | Prueft AD Group Membership auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADPasswordPolicy.ps1` | [ps1](ActiveDirectory/audit/Test-ADPasswordPolicy.ps1) | [md](ActiveDirectory/audit/Test-ADPasswordPolicy.md) | Prueft AD Password Policy auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADPrivilegedAccountUsage.ps1` | [ps1](ActiveDirectory/audit/Test-ADPrivilegedAccountUsage.ps1) | [md](ActiveDirectory/audit/Test-ADPrivilegedAccountUsage.md) | Prueft AD Privileged Account Usage auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADReplicationHealth.ps1` | [ps1](ActiveDirectory/audit/Test-ADReplicationHealth.ps1) | [md](ActiveDirectory/audit/Test-ADReplicationHealth.md) | Prueft AD Replication Health auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADStaleComputerAccounts.ps1` | [ps1](ActiveDirectory/audit/Test-ADStaleComputerAccounts.ps1) | [md](ActiveDirectory/audit/Test-ADStaleComputerAccounts.md) | Prueft AD Stale Computer Accounts auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-ADTrustHealth.ps1` | [ps1](ActiveDirectory/audit/Test-ADTrustHealth.ps1) | [md](ActiveDirectory/audit/Test-ADTrustHealth.md) | Prueft AD-Vertrauensstellungen auf Erreichbarkeit, Kerberos-Funktionstuechtigkeit und bekannte Fehlermuster. |
| `audit/Test-ADKerberosHealth.ps1` | [ps1](ActiveDirectory/audit/Test-ADKerberosHealth.ps1) | [md](ActiveDirectory/audit/Test-ADKerberosHealth.md) | Prueft Kerberos-Dienste auf Domaincontrollern auf Zustand und typische Konfigurationsfehler. |
| `audit/Test-ADSitesTopology.ps1` | [ps1](ActiveDirectory/audit/Test-ADSitesTopology.ps1) | [md](ActiveDirectory/audit/Test-ADSitesTopology.md) | Prueft AD Sites, Subnetze und Standortverknuepfungen auf Konsistenz und Abweichungen. |
| `audit/Test-ADGpoSettings.ps1` | [ps1](ActiveDirectory/audit/Test-ADGpoSettings.ps1) | [md](ActiveDirectory/audit/Test-ADGpoSettings.md) | Prueft GPO-Konfigurationen auf fehlende Verknuepfungen, deaktivierte Richtlinien und bekannte Risikokonfigurationen. |
| `audit/Test-ADSchemaVersion.ps1` | [ps1](ActiveDirectory/audit/Test-ADSchemaVersion.ps1) | [md](ActiveDirectory/audit/Test-ADSchemaVersion.md) | Prueft die AD-Schema-Version auf erwarteten Stand und Konsistenz zwischen den Domaincontrollern. |
| `audit/Test-ADSysvolReplication.ps1` | [ps1](ActiveDirectory/audit/Test-ADSysvolReplication.ps1) | [md](ActiveDirectory/audit/Test-ADSysvolReplication.md) | Prueft die SYSVOL-Replikation (DFSR) auf Zustand, Rueckstand und Fehlermuster. |
| `audit/Test-ADDomainControllerHealth.ps1` | [ps1](ActiveDirectory/audit/Test-ADDomainControllerHealth.ps1) | [md](ActiveDirectory/audit/Test-ADDomainControllerHealth.md) | Prueft Domaincontroller auf Erreichbarkeit, Dienste, Replikation und kritische Ereignisse. |
| `audit/Test-ADDuplicateSpn.ps1` | [ps1](ActiveDirectory/audit/Test-ADDuplicateSpn.ps1) | [md](ActiveDirectory/audit/Test-ADDuplicateSpn.md) | Prueft doppelte oder fehlerhafte Service Principal Names auf Konflikte und Betriebsrisiken. |
| `audit/Test-ADLdapSecurity.ps1` | [ps1](ActiveDirectory/audit/Test-ADLdapSecurity.ps1) | [md](ActiveDirectory/audit/Test-ADLdapSecurity.md) | Prueft LDAP Signing, Channel Binding und unsichere LDAP-Bindungen. |
| `audit/Test-ADPrivilegedGroupNesting.ps1` | [ps1](ActiveDirectory/audit/Test-ADPrivilegedGroupNesting.ps1) | [md](ActiveDirectory/audit/Test-ADPrivilegedGroupNesting.md) | Prueft verschachtelte Mitgliedschaften in privilegierten Gruppen auf unerwuenschte Eskalationspfade. |
| `audit/Test-ADTimeSynchronization.ps1` | [ps1](ActiveDirectory/audit/Test-ADTimeSynchronization.ps1) | [md](ActiveDirectory/audit/Test-ADTimeSynchronization.md) | Prueft Zeitabweichungen zwischen Domaincontrollern, PDC Emulator und Referenzzeitquelle. |

#### [`provisioning/`](ActiveDirectory/provisioning/README.md)

Diese Skripte legen AD-Objekte an oder aendern definierte Eigenschaften. Sie eignen sich fuer standardisierte Benutzer-, Gruppen-, OU-, DNS- und GPO-Arbeiten mit nachvollziehbaren Parametern.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `provisioning/Add-ADDnsRecord.ps1` | [ps1](ActiveDirectory/provisioning/Add-ADDnsRecord.ps1) | [md](ActiveDirectory/provisioning/Add-ADDnsRecord.md) | Fuegt AD DNS Record zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-ADGroupMemberFromCsv.ps1` | [ps1](ActiveDirectory/provisioning/Add-ADGroupMemberFromCsv.ps1) | [md](ActiveDirectory/provisioning/Add-ADGroupMemberFromCsv.md) | Fuegt AD Group Member From CSV zu einer bestehenden Konfiguration hinzu. |
| `provisioning/New-ADComputerJoinAccount.ps1` | [ps1](ActiveDirectory/provisioning/New-ADComputerJoinAccount.ps1) | [md](ActiveDirectory/provisioning/New-ADComputerJoinAccount.md) | Legt AD Computer Join Account nach definierten Standardvorgaben an. |
| `provisioning/New-ADGpoLink.ps1` | [ps1](ActiveDirectory/provisioning/New-ADGpoLink.ps1) | [md](ActiveDirectory/provisioning/New-ADGpoLink.md) | Legt AD GPO Link nach definierten Standardvorgaben an. |
| `provisioning/New-ADGroupStructure.ps1` | [ps1](ActiveDirectory/provisioning/New-ADGroupStructure.ps1) | [md](ActiveDirectory/provisioning/New-ADGroupStructure.md) | Legt AD Group Structure nach definierten Standardvorgaben an. |
| `provisioning/New-ADOrganizationalUnitStructure.ps1` | [ps1](ActiveDirectory/provisioning/New-ADOrganizationalUnitStructure.ps1) | [md](ActiveDirectory/provisioning/New-ADOrganizationalUnitStructure.md) | Legt AD Organizational Unit Structure nach definierten Standardvorgaben an. |
| `provisioning/New-ADServiceAccount.ps1` | [ps1](ActiveDirectory/provisioning/New-ADServiceAccount.ps1) | [md](ActiveDirectory/provisioning/New-ADServiceAccount.md) | Legt AD Service Account nach definierten Standardvorgaben an. |
| `provisioning/New-ADUserFromTemplate.ps1` | [ps1](ActiveDirectory/provisioning/New-ADUserFromTemplate.ps1) | [md](ActiveDirectory/provisioning/New-ADUserFromTemplate.md) | Legt AD User From Template nach definierten Standardvorgaben an. |
| `provisioning/Set-ADComputerDescription.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADComputerDescription.ps1) | [md](ActiveDirectory/provisioning/Set-ADComputerDescription.md) | Aendert AD Computer Description anhand definierter Vorgaben. |
| `provisioning/Set-ADDnsRecord.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADDnsRecord.ps1) | [md](ActiveDirectory/provisioning/Set-ADDnsRecord.md) | Aendert AD DNS Record anhand definierter Vorgaben. |
| `provisioning/Set-ADGpoLink.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADGpoLink.ps1) | [md](ActiveDirectory/provisioning/Set-ADGpoLink.md) | Aendert AD GPO Link anhand definierter Vorgaben. |
| `provisioning/Set-ADGroupProperties.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADGroupProperties.ps1) | [md](ActiveDirectory/provisioning/Set-ADGroupProperties.md) | Aendert AD Group Properties anhand definierter Vorgaben. |
| `provisioning/Set-ADOrganizationalUnitDelegation.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADOrganizationalUnitDelegation.ps1) | [md](ActiveDirectory/provisioning/Set-ADOrganizationalUnitDelegation.md) | Aendert AD Organizational Unit Delegation anhand definierter Vorgaben. |
| `provisioning/Set-ADUserAttributes.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADUserAttributes.ps1) | [md](ActiveDirectory/provisioning/Set-ADUserAttributes.md) | Aendert AD User Attributes anhand definierter Vorgaben. |
| `provisioning/Set-ADUserHomeDrive.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADUserHomeDrive.ps1) | [md](ActiveDirectory/provisioning/Set-ADUserHomeDrive.md) | Aendert AD User Home Drive anhand definierter Vorgaben. |
| `provisioning/New-ADUser.ps1` | [ps1](ActiveDirectory/provisioning/New-ADUser.ps1) | [md](ActiveDirectory/provisioning/New-ADUser.md) | Legt einen einzelnen AD-Benutzer ohne Vorlage nach definierten Standardvorgaben an. |
| `provisioning/New-ADGroup.ps1` | [ps1](ActiveDirectory/provisioning/New-ADGroup.ps1) | [md](ActiveDirectory/provisioning/New-ADGroup.md) | Legt eine einzelne AD-Gruppe nach definierten Standardvorgaben an. |
| `provisioning/New-ADFineGrainedPasswordPolicy.ps1` | [ps1](ActiveDirectory/provisioning/New-ADFineGrainedPasswordPolicy.ps1) | [md](ActiveDirectory/provisioning/New-ADFineGrainedPasswordPolicy.md) | Legt eine feingranulare Kennwortrichtlinie (PSO) nach definierten Standardvorgaben an. |
| `provisioning/Enable-ADRecycleBin.ps1` | [ps1](ActiveDirectory/provisioning/Enable-ADRecycleBin.ps1) | [md](ActiveDirectory/provisioning/Enable-ADRecycleBin.md) | Aktiviert den AD-Papierkorb auf Forestebene, sofern noch nicht aktiv. |
| `provisioning/Set-ADUserPassword.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADUserPassword.ps1) | [md](ActiveDirectory/provisioning/Set-ADUserPassword.md) | Setzt das Passwort eines AD-Benutzers auf einen definierten Zustand oder erzwingt das Zuruecksetzen. |
| `provisioning/New-ADContact.ps1` | [ps1](ActiveDirectory/provisioning/New-ADContact.ps1) | [md](ActiveDirectory/provisioning/New-ADContact.md) | Legt ein AD-Kontaktobjekt fuer externe Personen oder Systeme nach definierten Standardvorgaben an. |
| `provisioning/Add-ADGroupMember.ps1` | [ps1](ActiveDirectory/provisioning/Add-ADGroupMember.ps1) | [md](ActiveDirectory/provisioning/Add-ADGroupMember.md) | Fuegt einen Benutzer, Computer oder eine Gruppe gezielt einer AD-Gruppe hinzu. |
| `provisioning/New-ADGmsa.ps1` | [ps1](ActiveDirectory/provisioning/New-ADGmsa.ps1) | [md](ActiveDirectory/provisioning/New-ADGmsa.md) | Legt ein gruppenverwaltetes Dienstkonto mit erlaubten Hosts nach definierten Vorgaben an. |
| `provisioning/New-ADOrganizationalUnit.ps1` | [ps1](ActiveDirectory/provisioning/New-ADOrganizationalUnit.ps1) | [md](ActiveDirectory/provisioning/New-ADOrganizationalUnit.md) | Legt eine einzelne OU mit optionalem Schutz vor versehentlichem Loeschen und Beschreibung an. |
| `provisioning/Set-ADAccountExpiration.ps1` | [ps1](ActiveDirectory/provisioning/Set-ADAccountExpiration.ps1) | [md](ActiveDirectory/provisioning/Set-ADAccountExpiration.md) | Setzt oder entfernt Ablaufdaten fuer AD-Konten nach Vorgabe. |

#### [`maintenance/`](ActiveDirectory/maintenance/README.md)

Diese Skripte decken laufende Pflege, Bereinigung und Rueckbau im AD ab. Sie sollten besonders kontrolliert eingesetzt werden, weil sie Konten, Gruppen, OUs, DNS-Eintraege oder GPO-Links deaktivieren oder entfernen koennen.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `maintenance/Disable-ADInactiveUsers.ps1` | [ps1](ActiveDirectory/maintenance/Disable-ADInactiveUsers.ps1) | [md](ActiveDirectory/maintenance/Disable-ADInactiveUsers.md) | Deaktiviert AD Inactive Users kontrolliert nach Vorgabe. |
| `maintenance/Invoke-ADMaintenance.ps1` | [ps1](ActiveDirectory/maintenance/Invoke-ADMaintenance.ps1) | [md](ActiveDirectory/maintenance/Invoke-ADMaintenance.md) | Fuehrt AD Maintenance als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Invoke-ADRecycleBinCleanup.ps1` | [ps1](ActiveDirectory/maintenance/Invoke-ADRecycleBinCleanup.ps1) | [md](ActiveDirectory/maintenance/Invoke-ADRecycleBinCleanup.md) | Fuehrt AD Recycle Bin Cleanup als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Remove-ADComputerAccount.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADComputerAccount.ps1) | [md](ActiveDirectory/maintenance/Remove-ADComputerAccount.md) | Entfernt AD Computer Account kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-ADDnsRecord.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADDnsRecord.ps1) | [md](ActiveDirectory/maintenance/Remove-ADDnsRecord.md) | Entfernt AD DNS Record kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-ADGpoLink.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADGpoLink.ps1) | [md](ActiveDirectory/maintenance/Remove-ADGpoLink.md) | Entfernt AD GPO Link kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-ADGroup.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADGroup.ps1) | [md](ActiveDirectory/maintenance/Remove-ADGroup.md) | Entfernt AD Group kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-ADOrganizationalUnit.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADOrganizationalUnit.ps1) | [md](ActiveDirectory/maintenance/Remove-ADOrganizationalUnit.md) | Entfernt AD Organizational Unit kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-ADServiceAccount.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADServiceAccount.ps1) | [md](ActiveDirectory/maintenance/Remove-ADServiceAccount.md) | Entfernt AD Service Account kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-ADUser.ps1` | [ps1](ActiveDirectory/maintenance/Remove-ADUser.ps1) | [md](ActiveDirectory/maintenance/Remove-ADUser.md) | Entfernt AD User kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Reset-ADExpiredServiceAccountPassword.ps1` | [ps1](ActiveDirectory/maintenance/Reset-ADExpiredServiceAccountPassword.ps1) | [md](ActiveDirectory/maintenance/Reset-ADExpiredServiceAccountPassword.md) | Setzt AD Expired Service Account Password kontrolliert auf einen definierten Zustand zurueck. |
| `maintenance/Disable-ADInactiveComputers.ps1` | [ps1](ActiveDirectory/maintenance/Disable-ADInactiveComputers.ps1) | [md](ActiveDirectory/maintenance/Disable-ADInactiveComputers.md) | Deaktiviert inaktive Computerkonten nach definierten Inaktivitaetsschwellenwerten kontrolliert. |
| `maintenance/Move-ADComputerToOU.ps1` | [ps1](ActiveDirectory/maintenance/Move-ADComputerToOU.ps1) | [md](ActiveDirectory/maintenance/Move-ADComputerToOU.md) | Verschiebt ein Computerkonto in eine andere OU nach definierten Vorgaben. |
| `maintenance/Move-ADUserToOU.ps1` | [ps1](ActiveDirectory/maintenance/Move-ADUserToOU.ps1) | [md](ActiveDirectory/maintenance/Move-ADUserToOU.md) | Verschiebt ein Benutzerkonto in eine andere OU nach definierten Vorgaben. |
| `maintenance/Sync-ADGroupMembership.ps1` | [ps1](ActiveDirectory/maintenance/Sync-ADGroupMembership.ps1) | [md](ActiveDirectory/maintenance/Sync-ADGroupMembership.md) | Gleicht Gruppenmitgliedschaften aus einer Quellliste oder einem Template ab und korrigiert Abweichungen kontrolliert. |
| `maintenance/Purge-ADDeletedObjects.ps1` | [ps1](ActiveDirectory/maintenance/Purge-ADDeletedObjects.ps1) | [md](ActiveDirectory/maintenance/Purge-ADDeletedObjects.md) | Entfernt geloeschte Objekte unwiderruflich aus dem AD-Papierkorb nach Ablauf der Aufbewahrungsfrist. |
| `maintenance/Backup-ADGpo.ps1` | [ps1](ActiveDirectory/maintenance/Backup-ADGpo.ps1) | [md](ActiveDirectory/maintenance/Backup-ADGpo.md) | Sichert eine oder mehrere GPOs in ein definiertes Backup-Ziel. |
| `maintenance/Disable-ADUserAccount.ps1` | [ps1](ActiveDirectory/maintenance/Disable-ADUserAccount.ps1) | [md](ActiveDirectory/maintenance/Disable-ADUserAccount.md) | Deaktiviert ein Benutzerkonto kontrolliert mit optionaler Beschreibung und Protokollierung. |
| `maintenance/Repair-ADComputerSecureChannel.ps1` | [ps1](ActiveDirectory/maintenance/Repair-ADComputerSecureChannel.ps1) | [md](ActiveDirectory/maintenance/Repair-ADComputerSecureChannel.md) | Prueft und repariert den Secure Channel eines Computerkontos kontrolliert. |
| `maintenance/Restore-ADGpo.ps1` | [ps1](ActiveDirectory/maintenance/Restore-ADGpo.ps1) | [md](ActiveDirectory/maintenance/Restore-ADGpo.md) | Stellt eine GPO aus einem Backup kontrolliert wieder her. |
| `maintenance/Unlock-ADUserAccount.ps1` | [ps1](ActiveDirectory/maintenance/Unlock-ADUserAccount.ps1) | [md](ActiveDirectory/maintenance/Unlock-ADUserAccount.md) | Entsperrt ein Benutzerkonto nach Pruefung und optionaler Protokollierung. |

### Common

Dieser Bereich enthaelt wiederverwendbare Bausteine, die von fachlichen Skripten genutzt werden koennen. Die Unterabschnitte decken Ausgabeformate, Protokollierung und Remoting ab.

#### [`export/`](Common/export/README.md)

Diese Skripte standardisieren Ausgabeformate und Ablageorte fuer Admin-Ergebnisse. Sie helfen dabei, Berichte konsistent als CSV, JSON, HTML, Markdown oder andere wiederverwendbare Formate bereitzustellen.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `export/ConvertTo-AdminHtmlReport.ps1` | [ps1](Common/export/ConvertTo-AdminHtmlReport.ps1) | [md](Common/export/ConvertTo-AdminHtmlReport.md) | Wandelt Admin HTML Report in ein definiertes Zielformat um. |
| `export/ConvertTo-AdminJsonReport.ps1` | [ps1](Common/export/ConvertTo-AdminJsonReport.ps1) | [md](Common/export/ConvertTo-AdminJsonReport.md) | Wandelt Admin JSON Report in ein definiertes Zielformat um. |
| `export/Export-AdminCsvReport.ps1` | [ps1](Common/export/Export-AdminCsvReport.ps1) | [md](Common/export/Export-AdminCsvReport.md) | Liest Admin CSV Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `export/Export-AdminExcelReport.ps1` | [ps1](Common/export/Export-AdminExcelReport.ps1) | [md](Common/export/Export-AdminExcelReport.md) | Liest Admin Excel Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `export/Export-AdminMarkdownReport.ps1` | [ps1](Common/export/Export-AdminMarkdownReport.ps1) | [md](Common/export/Export-AdminMarkdownReport.md) | Liest Admin Markdown Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `export/Export-AdminResult.ps1` | [ps1](Common/export/Export-AdminResult.ps1) | [md](Common/export/Export-AdminResult.md) | Liest Admin Result aus und erstellt eine Dokumentation oder einen Bericht. |
| `export/Get-AdminReportFolder.ps1` | [ps1](Common/export/Get-AdminReportFolder.ps1) | [md](Common/export/Get-AdminReportFolder.md) | Liest Admin Report Folder aus und stellt die aktuelle Konfiguration bereit. |
| `export/New-AdminReportFolder.ps1` | [ps1](Common/export/New-AdminReportFolder.ps1) | [md](Common/export/New-AdminReportFolder.md) | Legt Admin Report Folder nach definierten Standardvorgaben an. |
| `export/Remove-AdminReportFolder.ps1` | [ps1](Common/export/Remove-AdminReportFolder.ps1) | [md](Common/export/Remove-AdminReportFolder.md) | Entfernt Admin Report Folder kontrolliert nach Freigabe oder Rueckbauplan. |
| `export/Set-AdminReportFolder.ps1` | [ps1](Common/export/Set-AdminReportFolder.ps1) | [md](Common/export/Set-AdminReportFolder.md) | Aendert Admin Report Folder anhand definierter Vorgaben. |
| `export/ConvertTo-AdminXmlReport.ps1` | [ps1](Common/export/ConvertTo-AdminXmlReport.ps1) | [md](Common/export/ConvertTo-AdminXmlReport.md) | Wandelt Admin-Ergebnisse in ein standardisiertes XML-Zielformat um. |
| `export/Export-AdminPdfReport.ps1` | [ps1](Common/export/Export-AdminPdfReport.ps1) | [md](Common/export/Export-AdminPdfReport.md) | Erstellt einen Admin-Bericht als PDF-Datei fuer Dokumentation und Uebergaben. |
| `export/ConvertTo-AdminCliXmlReport.ps1` | [ps1](Common/export/ConvertTo-AdminCliXmlReport.ps1) | [md](Common/export/ConvertTo-AdminCliXmlReport.md) | Wandelt Admin-Ergebnisse in ein CliXML-Format fuer spaetere PowerShell-Auswertung um. |
| `export/Export-AdminReportBundle.ps1` | [ps1](Common/export/Export-AdminReportBundle.ps1) | [md](Common/export/Export-AdminReportBundle.md) | Buendelt mehrere Admin-Berichte in ein Zielverzeichnis mit Manifest. |

#### [`logging/`](Common/logging/README.md)

Diese Skripte kapseln Protokollierung, Transcripts, Fehlerausgabe und Log-Aufbewahrung. Sie sorgen dafuer, dass fachliche Skripte einheitlich nachvollziehbar bleiben.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `logging/Clear-AdminLogArchive.ps1` | [ps1](Common/logging/Clear-AdminLogArchive.ps1) | [md](Common/logging/Clear-AdminLogArchive.md) | Bereinigt Admin Log Archive nach definierten Regeln. |
| `logging/Get-AdminLogConfiguration.ps1` | [ps1](Common/logging/Get-AdminLogConfiguration.ps1) | [md](Common/logging/Get-AdminLogConfiguration.md) | Liest Admin Log Configuration aus und stellt die aktuelle Konfiguration bereit. |
| `logging/New-AdminLogScope.ps1` | [ps1](Common/logging/New-AdminLogScope.ps1) | [md](Common/logging/New-AdminLogScope.md) | Legt Admin Log Scope nach definierten Standardvorgaben an. |
| `logging/Set-AdminLogRetention.ps1` | [ps1](Common/logging/Set-AdminLogRetention.ps1) | [md](Common/logging/Set-AdminLogRetention.md) | Aendert Admin Log Retention anhand definierter Vorgaben. |
| `logging/Start-AdminTranscript.ps1` | [ps1](Common/logging/Start-AdminTranscript.ps1) | [md](Common/logging/Start-AdminTranscript.md) | Startet Admin Transcript fuer eine nachvollziehbare Betriebsaktion. |
| `logging/Stop-AdminTranscript.ps1` | [ps1](Common/logging/Stop-AdminTranscript.ps1) | [md](Common/logging/Stop-AdminTranscript.md) | Beendet Admin Transcript kontrolliert und nachvollziehbar. |
| `logging/Write-AdminErrorRecord.ps1` | [ps1](Common/logging/Write-AdminErrorRecord.ps1) | [md](Common/logging/Write-AdminErrorRecord.md) | Schreibt Admin Error Record in ein einheitliches Ausgabe- oder Logformat. |
| `logging/Write-AdminLogEntry.ps1` | [ps1](Common/logging/Write-AdminLogEntry.ps1) | [md](Common/logging/Write-AdminLogEntry.md) | Schreibt Admin Log Entry in ein einheitliches Ausgabe- oder Logformat. |
| `logging/Write-AdminVerboseMessage.ps1` | [ps1](Common/logging/Write-AdminVerboseMessage.ps1) | [md](Common/logging/Write-AdminVerboseMessage.md) | Schreibt Admin Verbose Message in ein einheitliches Ausgabe- oder Logformat. |
| `logging/Write-AdminWarningMessage.ps1` | [ps1](Common/logging/Write-AdminWarningMessage.ps1) | [md](Common/logging/Write-AdminWarningMessage.md) | Schreibt eine Admin-Warnmeldung in ein einheitliches Ausgabe- oder Logformat. |
| `logging/Write-AdminInfoMessage.ps1` | [ps1](Common/logging/Write-AdminInfoMessage.ps1) | [md](Common/logging/Write-AdminInfoMessage.md) | Schreibt eine Admin-Informationsmeldung in ein einheitliches Ausgabe- oder Logformat. |
| `logging/Get-AdminTranscriptPath.ps1` | [ps1](Common/logging/Get-AdminTranscriptPath.ps1) | [md](Common/logging/Get-AdminTranscriptPath.md) | Liest den konfigurierten Transcript-Pfad fuer die aktuelle Admin-Session aus. |
| `logging/Archive-AdminLog.ps1` | [ps1](Common/logging/Archive-AdminLog.ps1) | [md](Common/logging/Archive-AdminLog.md) | Archiviert Admin-Logdateien nach definierten Aufbewahrungsregeln und Zielverzeichnissen. |
| `logging/Rotate-AdminTranscript.ps1` | [ps1](Common/logging/Rotate-AdminTranscript.ps1) | [md](Common/logging/Rotate-AdminTranscript.md) | Rotiert und archiviert abgeschlossene Admin-Transcripts nach definierten Aufbewahrungsregeln. |
| `logging/Get-AdminLogSummary.ps1` | [ps1](Common/logging/Get-AdminLogSummary.ps1) | [md](Common/logging/Get-AdminLogSummary.md) | Erstellt eine kurze Zusammenfassung aus Admin-Logs fuer Review und Uebergabe. |
| `logging/New-AdminLogFile.ps1` | [ps1](Common/logging/New-AdminLogFile.ps1) | [md](Common/logging/New-AdminLogFile.md) | Erstellt eine neue Logdatei mit Standardnamen, Zielpfad und Metadaten. |

#### [`remoting/`](Common/remoting/README.md)

Diese Skripte buendeln PowerShell-Remoting-Aufgaben fuer entfernte Server. Sie decken Verbindungstests, Sitzungsaufbau, Remote-Ausfuehrung, Job-Ergebnisse und Sitzungsabbau ab.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `remoting/Enter-AdminRemoteSession.ps1` | [ps1](Common/remoting/Enter-AdminRemoteSession.ps1) | [md](Common/remoting/Enter-AdminRemoteSession.md) | Oeffnet Admin Remote Session fuer administrative Remote-Arbeiten. |
| `remoting/Invoke-AdminRemoteCommand.ps1` | [ps1](Common/remoting/Invoke-AdminRemoteCommand.ps1) | [md](Common/remoting/Invoke-AdminRemoteCommand.md) | Fuehrt Admin Remote Command als gebuendelte Betriebsaufgabe aus. |
| `remoting/New-AdminPSSessionSet.ps1` | [ps1](Common/remoting/New-AdminPSSessionSet.ps1) | [md](Common/remoting/New-AdminPSSessionSet.md) | Legt Admin PS Session Set nach definierten Standardvorgaben an. |
| `remoting/Receive-AdminRemoteJob.ps1` | [ps1](Common/remoting/Receive-AdminRemoteJob.ps1) | [md](Common/remoting/Receive-AdminRemoteJob.md) | Sammelt Admin Remote Job ein und bereitet die Ergebnisse auf. |
| `remoting/Remove-AdminPSSessionSet.ps1` | [ps1](Common/remoting/Remove-AdminPSSessionSet.ps1) | [md](Common/remoting/Remove-AdminPSSessionSet.md) | Entfernt Admin PS Session Set kontrolliert nach Freigabe oder Rueckbauplan. |
| `remoting/Test-AdminRemotingEndpoint.ps1` | [ps1](Common/remoting/Test-AdminRemotingEndpoint.ps1) | [md](Common/remoting/Test-AdminRemotingEndpoint.md) | Prueft Admin Remoting Endpoint auf Zustand, Abweichungen oder Risiken. |
| `remoting/Test-AdminWinRmConfiguration.ps1` | [ps1](Common/remoting/Test-AdminWinRmConfiguration.ps1) | [md](Common/remoting/Test-AdminWinRmConfiguration.md) | Prueft WinRM-Konfiguration, Listener und Authentifizierungseinstellungen auf Zielservern. |
| `remoting/Invoke-AdminParallelRemoteCommand.ps1` | [ps1](Common/remoting/Invoke-AdminParallelRemoteCommand.ps1) | [md](Common/remoting/Invoke-AdminParallelRemoteCommand.md) | Fuehrt einen Befehl gleichzeitig auf mehreren Zielservern aus und aggregiert die Ergebnisse. |
| `remoting/Test-AdminPSRemotingPrerequisites.ps1` | [ps1](Common/remoting/Test-AdminPSRemotingPrerequisites.ps1) | [md](Common/remoting/Test-AdminPSRemotingPrerequisites.md) | Prueft alle Voraussetzungen fuer PowerShell-Remoting (CredSSP, HTTPS, Auth, Firewall) auf Zielservern. |
| `remoting/Copy-AdminItemToRemoteHost.ps1` | [ps1](Common/remoting/Copy-AdminItemToRemoteHost.ps1) | [md](Common/remoting/Copy-AdminItemToRemoteHost.md) | Kopiert Dateien oder Ordner auf entfernte Zielserver fuer Admin-Aufgaben. |
| `remoting/Invoke-AdminRemoteScriptFile.ps1` | [ps1](Common/remoting/Invoke-AdminRemoteScriptFile.ps1) | [md](Common/remoting/Invoke-AdminRemoteScriptFile.md) | Fuehrt eine lokale Skriptdatei kontrolliert auf entfernten Zielservern aus. |

### FileServer

Dieser Bereich buendelt Aufgaben rund um SMB-Freigaben, NTFS-Rechte, FSRM, Volumes und Home-Verzeichnisse. Die Unterabschnitte unterscheiden zwischen Auslesen, Pruefen, Einrichten und Bereinigen.

#### [`documentation/`](FileServer/documentation/README.md)

Diese Skripte lesen Freigaben, Volumes, NTFS-Rechte, FSRM-Konfigurationen, Schattenkopien und Home-Verzeichnisse aus. Sie bilden die Basis fuer Berechtigungskonzepte, Kapazitaetsplanung und Betriebsdokumentation.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `documentation/Export-FileScreenInventory.ps1` | [ps1](FileServer/documentation/Export-FileScreenInventory.ps1) | [md](FileServer/documentation/Export-FileScreenInventory.md) | Liest File Screen Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FileServerDeduplicationReport.ps1` | [ps1](FileServer/documentation/Export-FileServerDeduplicationReport.ps1) | [md](FileServer/documentation/Export-FileServerDeduplicationReport.md) | Liest File Server Deduplication Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FileServerDocumentation.ps1` | [ps1](FileServer/documentation/Export-FileServerDocumentation.ps1) | [md](FileServer/documentation/Export-FileServerDocumentation.md) | Liest File Server Documentation aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FileServerShadowCopyInventory.ps1` | [ps1](FileServer/documentation/Export-FileServerShadowCopyInventory.ps1) | [md](FileServer/documentation/Export-FileServerShadowCopyInventory.md) | Liest File Server Shadow Copy Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FileServerVolumeInventory.ps1` | [ps1](FileServer/documentation/Export-FileServerVolumeInventory.ps1) | [md](FileServer/documentation/Export-FileServerVolumeInventory.md) | Liest File Server Volume Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FileShareInventory.ps1` | [ps1](FileServer/documentation/Export-FileShareInventory.ps1) | [md](FileServer/documentation/Export-FileShareInventory.md) | Liest File Share Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FsrmQuotaReport.ps1` | [ps1](FileServer/documentation/Export-FsrmQuotaReport.ps1) | [md](FileServer/documentation/Export-FsrmQuotaReport.md) | Liest FSRM Quota Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-HomeDirectoryInventory.ps1` | [ps1](FileServer/documentation/Export-HomeDirectoryInventory.ps1) | [md](FileServer/documentation/Export-HomeDirectoryInventory.md) | Liest Home Directory Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-NtfsPermissionReport.ps1` | [ps1](FileServer/documentation/Export-NtfsPermissionReport.ps1) | [md](FileServer/documentation/Export-NtfsPermissionReport.md) | Liest NTFS Permission Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-SmbSessionInventory.ps1` | [ps1](FileServer/documentation/Export-SmbSessionInventory.ps1) | [md](FileServer/documentation/Export-SmbSessionInventory.md) | Liest aktive SMB-Sitzungen und verbundene Benutzer aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-SmbOpenFilesInventory.ps1` | [ps1](FileServer/documentation/Export-SmbOpenFilesInventory.ps1) | [md](FileServer/documentation/Export-SmbOpenFilesInventory.md) | Liest aktuell geoeffnete Dateien ueber SMB-Freigaben aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-DfsNamespaceInventory.ps1` | [ps1](FileServer/documentation/Export-DfsNamespaceInventory.ps1) | [md](FileServer/documentation/Export-DfsNamespaceInventory.md) | Liest DFS-Namespace-Konfiguration, Ordner und Ziele aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-DfsReplicationInventory.ps1` | [ps1](FileServer/documentation/Export-DfsReplicationInventory.ps1) | [md](FileServer/documentation/Export-DfsReplicationInventory.md) | Liest DFS-Replikationsgruppen, Mitglieder und Verbindungen aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-FileServerCapacityReport.ps1` | [ps1](FileServer/documentation/Export-FileServerCapacityReport.ps1) | [md](FileServer/documentation/Export-FileServerCapacityReport.md) | Erstellt einen Kapazitaetsbericht zu Volumes, Freigaben und Wachstum. |
| `documentation/Export-FileServerLargeFilesReport.ps1` | [ps1](FileServer/documentation/Export-FileServerLargeFilesReport.ps1) | [md](FileServer/documentation/Export-FileServerLargeFilesReport.md) | Listet grosse Dateien nach Pfad, Besitzer und Alter fuer Kapazitaetsanalysen. |
| `documentation/Export-FileShareEffectiveAccessReport.ps1` | [ps1](FileServer/documentation/Export-FileShareEffectiveAccessReport.ps1) | [md](FileServer/documentation/Export-FileShareEffectiveAccessReport.md) | Dokumentiert effektive Zugriffe auf Freigaben fuer definierte Benutzer oder Gruppen. |
| `documentation/Export-FsrmFileScreenTemplateInventory.ps1` | [ps1](FileServer/documentation/Export-FsrmFileScreenTemplateInventory.ps1) | [md](FileServer/documentation/Export-FsrmFileScreenTemplateInventory.md) | Liest FSRM File-Screen-Vorlagen und Dateigruppen aus und erstellt eine Dokumentation. |

#### [`audit/`](FileServer/audit/README.md)

Diese Skripte pruefen Dateiserver auf typische Betriebs- und Sicherheitsrisiken. Dazu gehoeren Quotas, verwaiste Berechtigungen, offene Freigaben, Schattenkopien, Namenskonventionen und Deduplizierung.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `audit/Test-FileServerDeduplicationHealth.ps1` | [ps1](FileServer/audit/Test-FileServerDeduplicationHealth.ps1) | [md](FileServer/audit/Test-FileServerDeduplicationHealth.md) | Prueft File Server Deduplication Health auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-FileServerQuota.ps1` | [ps1](FileServer/audit/Test-FileServerQuota.ps1) | [md](FileServer/audit/Test-FileServerQuota.md) | Prueft File Server Quota auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-FileServerShadowCopies.ps1` | [ps1](FileServer/audit/Test-FileServerShadowCopies.ps1) | [md](FileServer/audit/Test-FileServerShadowCopies.md) | Prueft File Server Shadow Copies auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-FileShareAnonymousAccess.ps1` | [ps1](FileServer/audit/Test-FileShareAnonymousAccess.ps1) | [md](FileServer/audit/Test-FileShareAnonymousAccess.md) | Prueft File Share Anonymous Access auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-FileShareNamingConvention.ps1` | [ps1](FileServer/audit/Test-FileShareNamingConvention.ps1) | [md](FileServer/audit/Test-FileShareNamingConvention.md) | Prueft File Share Naming Convention auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-FileSharePermissions.ps1` | [ps1](FileServer/audit/Test-FileSharePermissions.ps1) | [md](FileServer/audit/Test-FileSharePermissions.md) | Prueft File Share Permissions auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-NtfsInheritance.ps1` | [ps1](FileServer/audit/Test-NtfsInheritance.ps1) | [md](FileServer/audit/Test-NtfsInheritance.md) | Prueft NTFS Inheritance auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-OrphanedNtfsPermissions.ps1` | [ps1](FileServer/audit/Test-OrphanedNtfsPermissions.ps1) | [md](FileServer/audit/Test-OrphanedNtfsPermissions.md) | Prueft Orphaned NTFS Permissions auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-FileServerSmb1Status.ps1` | [ps1](FileServer/audit/Test-FileServerSmb1Status.ps1) | [md](FileServer/audit/Test-FileServerSmb1Status.md) | Prueft, ob das unsichere SMB1-Protokoll auf dem Dateiserver aktiv ist. |
| `audit/Test-FileServerOpenSessions.ps1` | [ps1](FileServer/audit/Test-FileServerOpenSessions.ps1) | [md](FileServer/audit/Test-FileServerOpenSessions.md) | Prueft aktive SMB-Sitzungen auf ungewoehnliche Verbindungsquellen oder Mengen. |
| `audit/Test-FileServerAccessBasedEnumeration.ps1` | [ps1](FileServer/audit/Test-FileServerAccessBasedEnumeration.ps1) | [md](FileServer/audit/Test-FileServerAccessBasedEnumeration.md) | Prueft, ob Access-Based Enumeration auf Freigaben korrekt aktiviert und konfiguriert ist. |
| `audit/Test-FileShareStalePermissions.ps1` | [ps1](FileServer/audit/Test-FileShareStalePermissions.ps1) | [md](FileServer/audit/Test-FileShareStalePermissions.md) | Prueft Freigabe- und NTFS-Berechtigungen auf veraltete, geloeschte oder nicht mehr vorhandene Konten. |
| `audit/Test-FileServerVolumeConsistency.ps1` | [ps1](FileServer/audit/Test-FileServerVolumeConsistency.ps1) | [md](FileServer/audit/Test-FileServerVolumeConsistency.md) | Prueft Volumes auf Dateisystemfehler, Inkonsistenzen und CHKDSK-Bedarf. |
| `audit/Test-DfsNamespaceTargets.ps1` | [ps1](FileServer/audit/Test-DfsNamespaceTargets.ps1) | [md](FileServer/audit/Test-DfsNamespaceTargets.md) | Prueft DFS-Namespace-Ziele auf Erreichbarkeit und Konsistenz. |
| `audit/Test-DfsReplicationHealth.ps1` | [ps1](FileServer/audit/Test-DfsReplicationHealth.ps1) | [md](FileServer/audit/Test-DfsReplicationHealth.md) | Prueft DFSR-Replikationsgruppen auf Rueckstand, Fehler und deaktivierte Verbindungen. |
| `audit/Test-FileServerBackupReadiness.ps1` | [ps1](FileServer/audit/Test-FileServerBackupReadiness.ps1) | [md](FileServer/audit/Test-FileServerBackupReadiness.md) | Prueft, ob Freigaben, Volumes und Schattenkopien fuer Backup geeignet sind. |
| `audit/Test-SmbShareEncryption.ps1` | [ps1](FileServer/audit/Test-SmbShareEncryption.ps1) | [md](FileServer/audit/Test-SmbShareEncryption.md) | Prueft SMB-Freigaben auf aktivierte Verschluesselung und Abweichungen. |
| `audit/Test-SmbSigningConfiguration.ps1` | [ps1](FileServer/audit/Test-SmbSigningConfiguration.ps1) | [md](FileServer/audit/Test-SmbSigningConfiguration.md) | Prueft SMB-Signing-Einstellungen auf Server- und Clientseite. |

#### [`provisioning/`](FileServer/provisioning/README.md)

Diese Skripte erstellen oder aendern Freigaben, Ordner, Quotas, File Screens, Schattenkopien und Berechtigungen. Sie sind fuer wiederholbare Bereitstellung nach Vorlagen und Standardrollen gedacht.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `provisioning/Add-FileShareAccessRule.ps1` | [ps1](FileServer/provisioning/Add-FileShareAccessRule.ps1) | [md](FileServer/provisioning/Add-FileShareAccessRule.md) | Fuegt File Share Access Rule zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-NtfsPermission.ps1` | [ps1](FileServer/provisioning/Add-NtfsPermission.ps1) | [md](FileServer/provisioning/Add-NtfsPermission.md) | Fuegt NTFS Permission zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Enable-FileServerShadowCopy.ps1` | [ps1](FileServer/provisioning/Enable-FileServerShadowCopy.ps1) | [md](FileServer/provisioning/Enable-FileServerShadowCopy.md) | Aktiviert File Server Shadow Copy mit standardisierten Einstellungen. |
| `provisioning/New-DepartmentFileShare.ps1` | [ps1](FileServer/provisioning/New-DepartmentFileShare.ps1) | [md](FileServer/provisioning/New-DepartmentFileShare.md) | Legt Department File Share nach definierten Standardvorgaben an. |
| `provisioning/New-FileScreen.ps1` | [ps1](FileServer/provisioning/New-FileScreen.ps1) | [md](FileServer/provisioning/New-FileScreen.md) | Legt File Screen nach definierten Standardvorgaben an. |
| `provisioning/New-FileShare.ps1` | [ps1](FileServer/provisioning/New-FileShare.ps1) | [md](FileServer/provisioning/New-FileShare.md) | Legt File Share nach definierten Standardvorgaben an. |
| `provisioning/New-FsrmQuota.ps1` | [ps1](FileServer/provisioning/New-FsrmQuota.ps1) | [md](FileServer/provisioning/New-FsrmQuota.md) | Legt FSRM Quota nach definierten Standardvorgaben an. |
| `provisioning/New-FsrmQuotaTemplate.ps1` | [ps1](FileServer/provisioning/New-FsrmQuotaTemplate.ps1) | [md](FileServer/provisioning/New-FsrmQuotaTemplate.md) | Legt FSRM Quota Template nach definierten Standardvorgaben an. |
| `provisioning/New-HomeDirectory.ps1` | [ps1](FileServer/provisioning/New-HomeDirectory.ps1) | [md](FileServer/provisioning/New-HomeDirectory.md) | Legt Home Directory nach definierten Standardvorgaben an. |
| `provisioning/New-ProjectFileShare.ps1` | [ps1](FileServer/provisioning/New-ProjectFileShare.ps1) | [md](FileServer/provisioning/New-ProjectFileShare.md) | Legt Project File Share nach definierten Standardvorgaben an. |
| `provisioning/Set-FileScreen.ps1` | [ps1](FileServer/provisioning/Set-FileScreen.ps1) | [md](FileServer/provisioning/Set-FileScreen.md) | Aendert File Screen anhand definierter Vorgaben. |
| `provisioning/Set-FileServerShadowCopySchedule.ps1` | [ps1](FileServer/provisioning/Set-FileServerShadowCopySchedule.ps1) | [md](FileServer/provisioning/Set-FileServerShadowCopySchedule.md) | Aendert File Server Shadow Copy Schedule anhand definierter Vorgaben. |
| `provisioning/Set-FileShareAclFromTemplate.ps1` | [ps1](FileServer/provisioning/Set-FileShareAclFromTemplate.ps1) | [md](FileServer/provisioning/Set-FileShareAclFromTemplate.md) | Aendert File Share ACL From Template anhand definierter Vorgaben. |
| `provisioning/Set-FileShareProperties.ps1` | [ps1](FileServer/provisioning/Set-FileShareProperties.ps1) | [md](FileServer/provisioning/Set-FileShareProperties.md) | Aendert File Share Properties anhand definierter Vorgaben. |
| `provisioning/Set-FolderOwnerFromCsv.ps1` | [ps1](FileServer/provisioning/Set-FolderOwnerFromCsv.ps1) | [md](FileServer/provisioning/Set-FolderOwnerFromCsv.md) | Aendert Folder Owner From CSV anhand definierter Vorgaben. |
| `provisioning/Set-FsrmQuota.ps1` | [ps1](FileServer/provisioning/Set-FsrmQuota.ps1) | [md](FileServer/provisioning/Set-FsrmQuota.md) | Aendert FSRM Quota anhand definierter Vorgaben. |
| `provisioning/New-DfsNamespace.ps1` | [ps1](FileServer/provisioning/New-DfsNamespace.ps1) | [md](FileServer/provisioning/New-DfsNamespace.md) | Legt einen neuen DFS-Namespace nach definierten Standardvorgaben an. |
| `provisioning/Add-DfsNamespaceFolder.ps1` | [ps1](FileServer/provisioning/Add-DfsNamespaceFolder.ps1) | [md](FileServer/provisioning/Add-DfsNamespaceFolder.md) | Fuegt einem bestehenden DFS-Namespace einen Ordner mit Zielen hinzu. |
| `provisioning/Enable-AccessBasedEnumeration.ps1` | [ps1](FileServer/provisioning/Enable-AccessBasedEnumeration.ps1) | [md](FileServer/provisioning/Enable-AccessBasedEnumeration.md) | Aktiviert Access-Based Enumeration auf einer oder mehreren SMB-Freigaben. |
| `provisioning/Set-NtfsPermission.ps1` | [ps1](FileServer/provisioning/Set-NtfsPermission.ps1) | [md](FileServer/provisioning/Set-NtfsPermission.md) | Setzt NTFS-Berechtigungen auf einem Ordner vollstaendig nach definierten Vorgaben (ueberschreibend). |
| `provisioning/Enable-FileServerDeduplication.ps1` | [ps1](FileServer/provisioning/Enable-FileServerDeduplication.ps1) | [md](FileServer/provisioning/Enable-FileServerDeduplication.md) | Aktiviert Dateideduplizierung auf einem Volume mit optimierten Einstellungen fuer den jeweiligen Verwendungszweck. |
| `provisioning/Add-DfsReplicationMember.ps1` | [ps1](FileServer/provisioning/Add-DfsReplicationMember.ps1) | [md](FileServer/provisioning/Add-DfsReplicationMember.md) | Fuegt einer DFS-Replikationsgruppe ein Mitglied hinzu. |
| `provisioning/New-DfsReplicationGroup.ps1` | [ps1](FileServer/provisioning/New-DfsReplicationGroup.ps1) | [md](FileServer/provisioning/New-DfsReplicationGroup.md) | Legt eine DFS-Replikationsgruppe mit Mitgliedern und Topologie an. |
| `provisioning/New-FsrmFileScreenTemplate.ps1` | [ps1](FileServer/provisioning/New-FsrmFileScreenTemplate.ps1) | [md](FileServer/provisioning/New-FsrmFileScreenTemplate.md) | Erstellt eine FSRM File-Screen-Vorlage nach Standardvorgaben. |
| `provisioning/Set-SmbShareEncryption.ps1` | [ps1](FileServer/provisioning/Set-SmbShareEncryption.ps1) | [md](FileServer/provisioning/Set-SmbShareEncryption.md) | Aktiviert oder deaktiviert SMB-Verschluesselung fuer definierte Freigaben. |

#### [`maintenance/`](FileServer/maintenance/README.md)

Diese Skripte bereinigen, archivieren oder entfernen Dateiserver-Ressourcen. Sie adressieren alte Dateien, Rechte, Freigaben, Quotas, File Screens, Home-Verzeichnisse und Schattenkopien.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `maintenance/Clear-FileServerTempFiles.ps1` | [ps1](FileServer/maintenance/Clear-FileServerTempFiles.ps1) | [md](FileServer/maintenance/Clear-FileServerTempFiles.md) | Bereinigt File Server Temp Files nach definierten Regeln. |
| `maintenance/Disable-FileServerShadowCopy.ps1` | [ps1](FileServer/maintenance/Disable-FileServerShadowCopy.ps1) | [md](FileServer/maintenance/Disable-FileServerShadowCopy.md) | Deaktiviert File Server Shadow Copy kontrolliert nach Vorgabe. |
| `maintenance/Invoke-FileArchiveJob.ps1` | [ps1](FileServer/maintenance/Invoke-FileArchiveJob.ps1) | [md](FileServer/maintenance/Invoke-FileArchiveJob.md) | Fuehrt File Archive Job als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Invoke-FileServerMaintenance.ps1` | [ps1](FileServer/maintenance/Invoke-FileServerMaintenance.ps1) | [md](FileServer/maintenance/Invoke-FileServerMaintenance.md) | Fuehrt File Server Maintenance als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Invoke-FileServerPermissionCleanup.ps1` | [ps1](FileServer/maintenance/Invoke-FileServerPermissionCleanup.ps1) | [md](FileServer/maintenance/Invoke-FileServerPermissionCleanup.md) | Fuehrt File Server Permission Cleanup als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Remove-FileScreen.ps1` | [ps1](FileServer/maintenance/Remove-FileScreen.ps1) | [md](FileServer/maintenance/Remove-FileScreen.md) | Entfernt File Screen kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-FileShare.ps1` | [ps1](FileServer/maintenance/Remove-FileShare.ps1) | [md](FileServer/maintenance/Remove-FileShare.md) | Entfernt File Share kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-FileShareAccessRule.ps1` | [ps1](FileServer/maintenance/Remove-FileShareAccessRule.ps1) | [md](FileServer/maintenance/Remove-FileShareAccessRule.md) | Entfernt File Share Access Rule kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-FsrmQuota.ps1` | [ps1](FileServer/maintenance/Remove-FsrmQuota.ps1) | [md](FileServer/maintenance/Remove-FsrmQuota.md) | Entfernt FSRM Quota kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-HomeDirectory.ps1` | [ps1](FileServer/maintenance/Remove-HomeDirectory.ps1) | [md](FileServer/maintenance/Remove-HomeDirectory.md) | Entfernt Home Directory kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-NtfsPermission.ps1` | [ps1](FileServer/maintenance/Remove-NtfsPermission.ps1) | [md](FileServer/maintenance/Remove-NtfsPermission.md) | Entfernt NTFS Permission kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Move-HomeDirectory.ps1` | [ps1](FileServer/maintenance/Move-HomeDirectory.ps1) | [md](FileServer/maintenance/Move-HomeDirectory.md) | Verschiebt ein Home-Verzeichnis auf ein neues Zielvolume und passt den AD-Pfad entsprechend an. |
| `maintenance/Repair-HomeDirectoryPermissions.ps1` | [ps1](FileServer/maintenance/Repair-HomeDirectoryPermissions.ps1) | [md](FileServer/maintenance/Repair-HomeDirectoryPermissions.md) | Stellt korrekte NTFS-Berechtigungen auf Home-Verzeichnissen nach Vorlage wieder her. |
| `maintenance/Remove-FileServerStaleLocks.ps1` | [ps1](FileServer/maintenance/Remove-FileServerStaleLocks.ps1) | [md](FileServer/maintenance/Remove-FileServerStaleLocks.md) | Entfernt veraltete Dateisperren und verwaiste SMB-Handles auf dem Dateiserver kontrolliert. |
| `maintenance/Invoke-FileServerOrphanedAclCleanup.ps1` | [ps1](FileServer/maintenance/Invoke-FileServerOrphanedAclCleanup.ps1) | [md](FileServer/maintenance/Invoke-FileServerOrphanedAclCleanup.md) | Entfernt ACEs, die auf geloeschte oder nicht mehr vorhandene Konten verweisen, kontrolliert aus NTFS-ACLs. |
| `maintenance/Archive-FileServerColdData.ps1` | [ps1](FileServer/maintenance/Archive-FileServerColdData.ps1) | [md](FileServer/maintenance/Archive-FileServerColdData.md) | Verschiebt alte Dateien nach definierten Regeln in ein Archivziel. |
| `maintenance/Clear-FileServerRecycleBin.ps1` | [ps1](FileServer/maintenance/Clear-FileServerRecycleBin.ps1) | [md](FileServer/maintenance/Clear-FileServerRecycleBin.md) | Bereinigt Papierkorb- oder Archivbereiche nach Alter und Pfad. |
| `maintenance/Invoke-FileShareMigration.ps1` | [ps1](FileServer/maintenance/Invoke-FileShareMigration.ps1) | [md](FileServer/maintenance/Invoke-FileShareMigration.md) | Migriert eine Freigabe mit Daten, ACLs und optionalem Abschlussbericht. |
| `maintenance/Remove-EmptyFileServerFolders.ps1` | [ps1](FileServer/maintenance/Remove-EmptyFileServerFolders.ps1) | [md](FileServer/maintenance/Remove-EmptyFileServerFolders.md) | Entfernt leere Verzeichnisse nach Freigabe und definierten Regeln. |
| `maintenance/Repair-DfsReplicationBacklog.ps1` | [ps1](FileServer/maintenance/Repair-DfsReplicationBacklog.ps1) | [md](FileServer/maintenance/Repair-DfsReplicationBacklog.md) | Fuehrt definierte Reparaturschritte bei DFSR-Rueckstand aus. |

### HyperV

Dieser Bereich deckt Hyper-V-Hosts, virtuelle Maschinen, virtuelle Switches, Datentraeger, Checkpoints und Replikation ab. Die Unterabschnitte helfen dabei, Inventar, Zustand, Aufbau und Betrieb getrennt zu betrachten. Weitere Details stehen in [HyperV/README.md](HyperV/README.md).

#### [`documentation/`](HyperV/documentation/README.md)

Diese Skripte inventarisieren Hyper-V-Hosts, Cluster, virtuelle Maschinen, Switches, Datentraeger, Checkpoints und Replikation. Sie liefern eine belastbare Grundlage fuer Betrieb, Migration und Kapazitaetsplanung.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `documentation/Export-HyperVCheckpointInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVCheckpointInventory.ps1) | [md](HyperV/documentation/Export-HyperVCheckpointInventory.md) | Listet Hyper-V-Checkpoints/Snapshots fuer VMs auf. |
| `documentation/Export-HyperVClusterInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVClusterInventory.ps1) | [md](HyperV/documentation/Export-HyperVClusterInventory.md) | Inventarisiert Hyper-V-Cluster, Nodes und Rollen. |
| `documentation/Export-HyperVDocumentation.ps1` | [ps1](HyperV/documentation/Export-HyperVDocumentation.ps1) | [md](HyperV/documentation/Export-HyperVDocumentation.md) | Erstellt eine allgemeine Hyper-V-Dokumentation. |
| `documentation/Export-HyperVHostInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVHostInventory.ps1) | [md](HyperV/documentation/Export-HyperVHostInventory.md) | Inventarisiert Hyper-V-Hosts, Netzwerke und Speicherorte. |
| `documentation/Export-HyperVReplicationConfiguration.ps1` | [ps1](HyperV/documentation/Export-HyperVReplicationConfiguration.ps1) | [md](HyperV/documentation/Export-HyperVReplicationConfiguration.md) | Dokumentiert Hyper-V-Replikationskonfigurationen. |
| `documentation/Export-HyperVVirtualDiskInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVVirtualDiskInventory.ps1) | [md](HyperV/documentation/Export-HyperVVirtualDiskInventory.md) | Inventarisiert virtuelle Datentraeger, Groessen und Speicherpfade. |
| `documentation/Export-HyperVVirtualMachineInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVVirtualMachineInventory.ps1) | [md](HyperV/documentation/Export-HyperVVirtualMachineInventory.md) | Dokumentiert virtuelle Maschinen, Generationen, Ressourcen und Status. |
| `documentation/Export-HyperVVirtualSwitchInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVVirtualSwitchInventory.ps1) | [md](HyperV/documentation/Export-HyperVVirtualSwitchInventory.md) | Dokumentiert virtuelle Switches, Uplinks, VLANs und Teams. |
| `documentation/Export-HyperVNetworkAdapterInventory.ps1` | [ps1](HyperV/documentation/Export-HyperVNetworkAdapterInventory.ps1) | [md](HyperV/documentation/Export-HyperVNetworkAdapterInventory.md) | Liest virtuelle Netzwerkadapter, VLAN-Konfigurationen und Bandbreitenlimits aller VMs aus und erstellt einen Bericht. |
| `documentation/Export-HyperVVmConfigurationReport.ps1` | [ps1](HyperV/documentation/Export-HyperVVmConfigurationReport.ps1) | [md](HyperV/documentation/Export-HyperVVmConfigurationReport.md) | Erstellt einen ausfuehrlichen Konfigurationsbericht zu einzelnen oder allen VMs eines Hosts. |
| `documentation/Export-HyperVBackupReadinessReport.ps1` | [ps1](HyperV/documentation/Export-HyperVBackupReadinessReport.ps1) | [md](HyperV/documentation/Export-HyperVBackupReadinessReport.md) | Erstellt einen Bericht zu VM-Backupfaehigkeit, Checkpoints und Speicherpfaden. |
| `documentation/Export-HyperVLiveMigrationConfiguration.ps1` | [ps1](HyperV/documentation/Export-HyperVLiveMigrationConfiguration.ps1) | [md](HyperV/documentation/Export-HyperVLiveMigrationConfiguration.md) | Dokumentiert Live-Migration-Einstellungen, Netzwerke und Authentifizierung. |

#### [`audit/`](HyperV/audit/README.md)

Diese Skripte pruefen Hyper-V-Umgebungen auf Zustand, Kapazitaet und Risiken. Im Mittelpunkt stehen Checkpoints, Replikation, Storage-Pfade, virtuelle Switches, Ressourcenverteilung und Integrationsdienste.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `audit/Test-HyperVCheckpoints.ps1` | [ps1](HyperV/audit/Test-HyperVCheckpoints.ps1) | [md](HyperV/audit/Test-HyperVCheckpoints.md) | Prueft vorhandene Checkpoints auf Alter und Betriebsrisiken. |
| `audit/Test-HyperVHostCapacity.ps1` | [ps1](HyperV/audit/Test-HyperVHostCapacity.ps1) | [md](HyperV/audit/Test-HyperVHostCapacity.md) | Bewertet CPU-, Speicher- und Speicherplatzreserven auf Hyper-V-Hosts. |
| `audit/Test-HyperVIntegrationServices.ps1` | [ps1](HyperV/audit/Test-HyperVIntegrationServices.ps1) | [md](HyperV/audit/Test-HyperVIntegrationServices.md) | Prueft Integrationsdienste und Gastkomponenten virtueller Maschinen. |
| `audit/Test-HyperVReplicationHealth.ps1` | [ps1](HyperV/audit/Test-HyperVReplicationHealth.ps1) | [md](HyperV/audit/Test-HyperVReplicationHealth.md) | Prueft den Zustand der Hyper-V-Replikation ohne automatische Reparatur. |
| `audit/Test-HyperVSnapshotAge.ps1` | [ps1](HyperV/audit/Test-HyperVSnapshotAge.ps1) | [md](HyperV/audit/Test-HyperVSnapshotAge.md) | Findet alte Snapshots beziehungsweise Checkpoints mit Betriebsrisiko. |
| `audit/Test-HyperVStoragePath.ps1` | [ps1](HyperV/audit/Test-HyperVStoragePath.ps1) | [md](HyperV/audit/Test-HyperVStoragePath.md) | Prueft VM-Speicherpfade auf Erreichbarkeit und freie Kapazitaet. |
| `audit/Test-HyperVVhdFragmentation.ps1` | [ps1](HyperV/audit/Test-HyperVVhdFragmentation.ps1) | [md](HyperV/audit/Test-HyperVVhdFragmentation.md) | Prueft virtuelle Datentraeger auf Fragmentierung und Optimierungsbedarf. |
| `audit/Test-HyperVVirtualSwitch.ps1` | [ps1](HyperV/audit/Test-HyperVVirtualSwitch.ps1) | [md](HyperV/audit/Test-HyperVVirtualSwitch.md) | Prueft virtuelle Switches, VLANs und Adapterbindungen. |
| `audit/Test-HyperVVmResourceAllocation.ps1` | [ps1](HyperV/audit/Test-HyperVVmResourceAllocation.ps1) | [md](HyperV/audit/Test-HyperVVmResourceAllocation.md) | Prueft CPU-, RAM- und Dynamic-Memory-Zuweisungen. |
| `audit/Test-HyperVSecureBoot.ps1` | [ps1](HyperV/audit/Test-HyperVSecureBoot.ps1) | [md](HyperV/audit/Test-HyperVSecureBoot.md) | Prueft, ob Secure Boot bei Generation-2-VMs korrekt aktiviert und konfiguriert ist. |
| `audit/Test-HyperVDynamicMemory.ps1` | [ps1](HyperV/audit/Test-HyperVDynamicMemory.ps1) | [md](HyperV/audit/Test-HyperVDynamicMemory.md) | Prueft Dynamic-Memory-Konfiguration und Speicherdruck auf VMs und Hosts. |
| `audit/Test-HyperVNetworkQos.ps1` | [ps1](HyperV/audit/Test-HyperVNetworkQos.ps1) | [md](HyperV/audit/Test-HyperVNetworkQos.md) | Prueft QoS-Einstellungen (Bandbreitenlimits, Gewichtungen) auf virtuellen Netzwerkadaptern. |
| `audit/Test-HyperVLiveMigrationReadiness.ps1` | [ps1](HyperV/audit/Test-HyperVLiveMigrationReadiness.ps1) | [md](HyperV/audit/Test-HyperVLiveMigrationReadiness.md) | Prueft Voraussetzungen fuer Live Migration auf Hosts und VMs (Netzwerk, Speicher, Kerberos). |
| `audit/Test-HyperVBackupAge.ps1` | [ps1](HyperV/audit/Test-HyperVBackupAge.ps1) | [md](HyperV/audit/Test-HyperVBackupAge.md) | Prueft VM-Backups oder Exportziele auf Alter und Vollstaendigkeit. |
| `audit/Test-HyperVClusterSharedVolume.ps1` | [ps1](HyperV/audit/Test-HyperVClusterSharedVolume.ps1) | [md](HyperV/audit/Test-HyperVClusterSharedVolume.md) | Prueft CSV-Zustand, freie Kapazitaet und umgeleitete Zugriffe. |
| `audit/Test-HyperVOrphanedVirtualDisks.ps1` | [ps1](HyperV/audit/Test-HyperVOrphanedVirtualDisks.ps1) | [md](HyperV/audit/Test-HyperVOrphanedVirtualDisks.md) | Findet VHD- und VHDX-Dateien ohne zugeordnete virtuelle Maschine. |
| `audit/Test-HyperVReplicationFailoverReadiness.ps1` | [ps1](HyperV/audit/Test-HyperVReplicationFailoverReadiness.ps1) | [md](HyperV/audit/Test-HyperVReplicationFailoverReadiness.md) | Prueft Voraussetzungen fuer geplanten oder Test-Failover replizierter VMs. |

#### [`provisioning/`](HyperV/provisioning/README.md)

Diese Skripte bauen oder aendern Hyper-V-Ressourcen wie VMs, Switches, Datentraeger, Netzwerkadapter, VM-Importe und Replikation. Sie helfen, neue virtuelle Infrastruktur reproduzierbar und konsistent bereitzustellen.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `provisioning/Add-HyperVDataDisk.ps1` | [ps1](HyperV/provisioning/Add-HyperVDataDisk.ps1) | [md](HyperV/provisioning/Add-HyperVDataDisk.md) | Fuegt virtuellen Maschinen standardisierte Datentraeger hinzu. |
| `provisioning/Add-HyperVNetworkAdapter.ps1` | [ps1](HyperV/provisioning/Add-HyperVNetworkAdapter.ps1) | [md](HyperV/provisioning/Add-HyperVNetworkAdapter.md) | Fuegt virtuellen Maschinen zusaetzliche Netzwerkadapter hinzu. |
| `provisioning/Enable-HyperVReplication.ps1` | [ps1](HyperV/provisioning/Enable-HyperVReplication.ps1) | [md](HyperV/provisioning/Enable-HyperVReplication.md) | Aktiviert Replikation fuer virtuelle Maschinen. |
| `provisioning/Import-HyperVVirtualMachine.ps1` | [ps1](HyperV/provisioning/Import-HyperVVirtualMachine.ps1) | [md](HyperV/provisioning/Import-HyperVVirtualMachine.md) | Importiert VMs aus Backup- oder Exportverzeichnissen. |
| `provisioning/New-HyperVGeneration2Vm.ps1` | [ps1](HyperV/provisioning/New-HyperVGeneration2Vm.ps1) | [md](HyperV/provisioning/New-HyperVGeneration2Vm.md) | Erstellt Generation-2-VMs mit einheitlichen Grundeinstellungen. |
| `provisioning/New-HyperVVirtualMachine.ps1` | [ps1](HyperV/provisioning/New-HyperVVirtualMachine.ps1) | [md](HyperV/provisioning/New-HyperVVirtualMachine.md) | Erstellt eine neue virtuelle Maschine mit Standardparametern. |
| `provisioning/New-HyperVVirtualMachineFromCheckpoint.ps1` | [ps1](HyperV/provisioning/New-HyperVVirtualMachineFromCheckpoint.ps1) | [md](HyperV/provisioning/New-HyperVVirtualMachineFromCheckpoint.md) | Erstellt eine VM-Kopie und stellt darin einen Checkpoint wieder her. |
| `provisioning/New-HyperVVirtualSwitch.ps1` | [ps1](HyperV/provisioning/New-HyperVVirtualSwitch.ps1) | [md](HyperV/provisioning/New-HyperVVirtualSwitch.md) | Erstellt virtuelle Switches mit einheitlicher Benennung und Bindung. |
| `provisioning/Resize-HyperVVirtualDisk.ps1` | [ps1](HyperV/provisioning/Resize-HyperVVirtualDisk.ps1) | [md](HyperV/provisioning/Resize-HyperVVirtualDisk.md) | Aendert die Groesse virtueller Datentraeger. |
| `provisioning/Set-HyperVReplicationSettings.ps1` | [ps1](HyperV/provisioning/Set-HyperVReplicationSettings.ps1) | [md](HyperV/provisioning/Set-HyperVReplicationSettings.md) | Aendert Replikationsintervall, Ziel und Aufbewahrung. |
| `provisioning/Set-HyperVVirtualSwitch.ps1` | [ps1](HyperV/provisioning/Set-HyperVVirtualSwitch.ps1) | [md](HyperV/provisioning/Set-HyperVVirtualSwitch.md) | Aendert Eigenschaften virtueller Switches und Uplink-Bindungen. |
| `provisioning/Set-HyperVVmNetwork.ps1` | [ps1](HyperV/provisioning/Set-HyperVVmNetwork.ps1) | [md](HyperV/provisioning/Set-HyperVVmNetwork.md) | Konfiguriert Netzwerkanbindung und VLANs fuer VMs. |
| `provisioning/Set-HyperVVmResources.ps1` | [ps1](HyperV/provisioning/Set-HyperVVmResources.ps1) | [md](HyperV/provisioning/Set-HyperVVmResources.md) | Aendert CPU-, RAM- und Dynamic-Memory-Einstellungen von VMs. |
| `provisioning/Set-HyperVVmStartupOrder.ps1` | [ps1](HyperV/provisioning/Set-HyperVVmStartupOrder.ps1) | [md](HyperV/provisioning/Set-HyperVVmStartupOrder.md) | Setzt Startreihenfolge und Startverzoegerungen fuer VMs. |
| `provisioning/Set-HyperVCheckpointType.ps1` | [ps1](HyperV/provisioning/Set-HyperVCheckpointType.ps1) | [md](HyperV/provisioning/Set-HyperVCheckpointType.md) | Setzt den Checkpoint-Typ (Standard oder Produktion) fuer eine oder mehrere VMs. |
| `provisioning/New-HyperVVlanConfiguration.ps1` | [ps1](HyperV/provisioning/New-HyperVVlanConfiguration.ps1) | [md](HyperV/provisioning/New-HyperVVlanConfiguration.md) | Konfiguriert VLAN-IDs und Trunk-Einstellungen auf virtuellen Netzwerkadaptern. |
| `provisioning/Set-HyperVHostSettings.ps1` | [ps1](HyperV/provisioning/Set-HyperVHostSettings.ps1) | [md](HyperV/provisioning/Set-HyperVHostSettings.md) | Setzt Host-weite Standardpfade fuer VMs, virtuelle Datentraeger und Snapshots. |
| `provisioning/Enable-HyperVDynamicMemory.ps1` | [ps1](HyperV/provisioning/Enable-HyperVDynamicMemory.ps1) | [md](HyperV/provisioning/Enable-HyperVDynamicMemory.md) | Aktiviert Dynamic Memory auf einer VM mit definierten Minimum-, Maximum- und Pufferwerten. |
| `provisioning/New-HyperVVmFromTemplate.ps1` | [ps1](HyperV/provisioning/New-HyperVVmFromTemplate.ps1) | [md](HyperV/provisioning/New-HyperVVmFromTemplate.md) | Erstellt eine neue VM aus einem gesysprepped Referenzimage oder einer VHDX-Vorlage. |
| `provisioning/Enable-HyperVHostReplication.ps1` | [ps1](HyperV/provisioning/Enable-HyperVHostReplication.ps1) | [md](HyperV/provisioning/Enable-HyperVHostReplication.md) | Aktiviert Host-weite Hyper-V-Replikationseinstellungen. |
| `provisioning/New-HyperVExternalSwitch.ps1` | [ps1](HyperV/provisioning/New-HyperVExternalSwitch.ps1) | [md](HyperV/provisioning/New-HyperVExternalSwitch.md) | Erstellt einen externen virtuellen Switch mit Uplink und Management-Option. |
| `provisioning/Set-HyperVLiveMigrationSettings.ps1` | [ps1](HyperV/provisioning/Set-HyperVLiveMigrationSettings.ps1) | [md](HyperV/provisioning/Set-HyperVLiveMigrationSettings.md) | Konfiguriert Live-Migration-Netzwerke, Authentifizierung und Limits. |
| `provisioning/Set-HyperVVmAutomaticAction.ps1` | [ps1](HyperV/provisioning/Set-HyperVVmAutomaticAction.ps1) | [md](HyperV/provisioning/Set-HyperVVmAutomaticAction.md) | Setzt automatische Start- und Stoppaktionen fuer virtuelle Maschinen. |

#### [`maintenance/`](HyperV/maintenance/README.md)

Diese Skripte unterstuetzen den laufenden VM-Betrieb, Backup, Restore, Optimierung, Reparatur und Rueckbau. Sie bewegen Storage, optimieren Datentraeger, verwalten Checkpoints, sichern VMs und entfernen nicht mehr benoetigte Ressourcen.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `maintenance/Backup-HyperVVirtualMachine.ps1` | [ps1](HyperV/maintenance/Backup-HyperVVirtualMachine.ps1) | [md](HyperV/maintenance/Backup-HyperVVirtualMachine.md) | Exportiert Hyper-V-VMs in ein Backup-Ziel. |
| `maintenance/Checkpoint-HyperVVirtualMachine.ps1` | [ps1](HyperV/maintenance/Checkpoint-HyperVVirtualMachine.ps1) | [md](HyperV/maintenance/Checkpoint-HyperVVirtualMachine.md) | Erstellt kontrollierte VM-Checkpoints fuer Wartungsfenster. |
| `maintenance/Disable-HyperVReplication.ps1` | [ps1](HyperV/maintenance/Disable-HyperVReplication.ps1) | [md](HyperV/maintenance/Disable-HyperVReplication.md) | Deaktiviert Replikation fuer virtuelle Maschinen kontrolliert. |
| `maintenance/Merge-HyperVVirtualDisk.ps1` | [ps1](HyperV/maintenance/Merge-HyperVVirtualDisk.ps1) | [md](HyperV/maintenance/Merge-HyperVVirtualDisk.md) | Fuehrt AVHDX-Differenzdatentraeger in ihre Eltern-VHDX zusammen. |
| `maintenance/Move-HyperVVirtualMachineStorage.ps1` | [ps1](HyperV/maintenance/Move-HyperVVirtualMachineStorage.ps1) | [md](HyperV/maintenance/Move-HyperVVirtualMachineStorage.md) | Verschiebt VM-Speicher auf definierte Zielpfade. |
| `maintenance/Optimize-HyperVDisk.ps1` | [ps1](HyperV/maintenance/Optimize-HyperVDisk.ps1) | [md](HyperV/maintenance/Optimize-HyperVDisk.md) | Optimiert virtuelle Datentraeger nach Wartungsfenster oder Vorgabe. |
| `maintenance/Remove-HyperVCheckpoint.ps1` | [ps1](HyperV/maintenance/Remove-HyperVCheckpoint.ps1) | [md](HyperV/maintenance/Remove-HyperVCheckpoint.md) | Entfernt einzelne Hyper-V-Checkpoints gezielt. |
| `maintenance/Remove-HyperVDataDisk.ps1` | [ps1](HyperV/maintenance/Remove-HyperVDataDisk.ps1) | [md](HyperV/maintenance/Remove-HyperVDataDisk.md) | Entfernt Datentraeger aus virtuellen Maschinen. |
| `maintenance/Remove-HyperVNetworkAdapter.ps1` | [ps1](HyperV/maintenance/Remove-HyperVNetworkAdapter.ps1) | [md](HyperV/maintenance/Remove-HyperVNetworkAdapter.md) | Entfernt virtuelle Netzwerkadapter von VMs. |
| `maintenance/Remove-HyperVVirtualMachine.ps1` | [ps1](HyperV/maintenance/Remove-HyperVVirtualMachine.ps1) | [md](HyperV/maintenance/Remove-HyperVVirtualMachine.md) | Entfernt virtuelle Maschinen nach definierter Freigabe. |
| `maintenance/Remove-HyperVVirtualSwitch.ps1` | [ps1](HyperV/maintenance/Remove-HyperVVirtualSwitch.ps1) | [md](HyperV/maintenance/Remove-HyperVVirtualSwitch.md) | Entfernt nicht mehr verwendete virtuelle Switches. |
| `maintenance/Remove-OldHyperVCheckpoints.ps1` | [ps1](HyperV/maintenance/Remove-OldHyperVCheckpoints.ps1) | [md](HyperV/maintenance/Remove-OldHyperVCheckpoints.md) | Entfernt alte Checkpoints nach definierten Sicherheitsregeln. |
| `maintenance/Repair-HyperVReplicationHealth.ps1` | [ps1](HyperV/maintenance/Repair-HyperVReplicationHealth.ps1) | [md](HyperV/maintenance/Repair-HyperVReplicationHealth.md) | Prueft Replikationen, meldet Fehler und startet Resync fuer kritische Faelle. |
| `maintenance/Restart-HyperVVirtualMachineIfStopped.ps1` | [ps1](HyperV/maintenance/Restart-HyperVVirtualMachineIfStopped.ps1) | [md](HyperV/maintenance/Restart-HyperVVirtualMachineIfStopped.md) | Startet gestoppte virtuelle Maschinen nach definierten Kriterien neu. |
| `maintenance/Restore-HyperVCheckpoint.ps1` | [ps1](HyperV/maintenance/Restore-HyperVCheckpoint.ps1) | [md](HyperV/maintenance/Restore-HyperVCheckpoint.md) | Stellt einen angegebenen Hyper-V-Checkpoint wieder her. |
| `maintenance/Update-HyperVIntegrationServices.ps1` | [ps1](HyperV/maintenance/Update-HyperVIntegrationServices.ps1) | [md](HyperV/maintenance/Update-HyperVIntegrationServices.md) | Aktualisiert Integrationskomponenten in unterstuetzten Gastumgebungen. |
| `maintenance/Move-HyperVVirtualMachine.ps1` | [ps1](HyperV/maintenance/Move-HyperVVirtualMachine.ps1) | [md](HyperV/maintenance/Move-HyperVVirtualMachine.md) | Fuehrt eine Live Migration einer laufenden VM auf einen anderen Hyper-V-Host durch. |
| `maintenance/Start-HyperVVirtualMachine.ps1` | [ps1](HyperV/maintenance/Start-HyperVVirtualMachine.ps1) | [md](HyperV/maintenance/Start-HyperVVirtualMachine.md) | Startet eine oder mehrere virtuelle Maschinen kontrolliert nach definierten Vorgaben. |
| `maintenance/Stop-HyperVVirtualMachine.ps1` | [ps1](HyperV/maintenance/Stop-HyperVVirtualMachine.ps1) | [md](HyperV/maintenance/Stop-HyperVVirtualMachine.md) | Faehrt eine oder mehrere virtuelle Maschinen kontrolliert herunter (Save, Shutdown oder Turn Off). |
| `maintenance/Invoke-HyperVReplicaFailover.ps1` | [ps1](HyperV/maintenance/Invoke-HyperVReplicaFailover.ps1) | [md](HyperV/maintenance/Invoke-HyperVReplicaFailover.md) | Fuehrt einen geplanten oder ungeplanten Failover fuer replizierte VMs aus. |
| `maintenance/Invoke-HyperVReplicaTestFailover.ps1` | [ps1](HyperV/maintenance/Invoke-HyperVReplicaTestFailover.ps1) | [md](HyperV/maintenance/Invoke-HyperVReplicaTestFailover.md) | Startet einen kontrollierten Test-Failover fuer replizierte VMs. |
| `maintenance/Remove-HyperVOrphanedVirtualDisk.ps1` | [ps1](HyperV/maintenance/Remove-HyperVOrphanedVirtualDisk.ps1) | [md](HyperV/maintenance/Remove-HyperVOrphanedVirtualDisk.md) | Entfernt verwaiste virtuelle Datentraeger nach Freigabe. |
| `maintenance/Restore-HyperVVirtualMachineBackup.ps1` | [ps1](HyperV/maintenance/Restore-HyperVVirtualMachineBackup.ps1) | [md](HyperV/maintenance/Restore-HyperVVirtualMachineBackup.md) | Importiert oder stellt eine VM aus einem Backup-Ziel wieder her. |

### PrintServer

Dieser Bereich umfasst Drucker, Druckwarteschlangen, Ports, Treiber, Berechtigungen und Spooler-Betrieb. Die Unterabschnitte ordnen die Skripte nach Dokumentation, Gesundheitspruefung, Bereitstellung und Wartung.

#### [`documentation/`](PrintServer/documentation/README.md)

Diese Skripte dokumentieren Drucker, Queues, Treiber, Ports und Berechtigungen. Sie sind nuetzlich fuer Migrationen, Treiberbereinigung, Standortuebersichten und Support-Uebergaben.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `documentation/Export-PrintDriverInventory.ps1` | [ps1](PrintServer/documentation/Export-PrintDriverInventory.ps1) | [md](PrintServer/documentation/Export-PrintDriverInventory.md) | Liest Print Driver Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-PrinterInventory.ps1` | [ps1](PrintServer/documentation/Export-PrinterInventory.ps1) | [md](PrintServer/documentation/Export-PrinterInventory.md) | Liest Printer Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-PrinterPermissionReport.ps1` | [ps1](PrintServer/documentation/Export-PrinterPermissionReport.ps1) | [md](PrintServer/documentation/Export-PrinterPermissionReport.md) | Liest Printer Permission Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-PrinterPortInventory.ps1` | [ps1](PrintServer/documentation/Export-PrinterPortInventory.ps1) | [md](PrintServer/documentation/Export-PrinterPortInventory.md) | Liest Printer Port Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-PrintQueueInventory.ps1` | [ps1](PrintServer/documentation/Export-PrintQueueInventory.ps1) | [md](PrintServer/documentation/Export-PrintQueueInventory.md) | Liest Print Queue Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsPrintServerAudit.ps1` | [ps1](PrintServer/documentation/Export-WindowsPrintServerAudit.ps1) | [md](PrintServer/documentation/Export-WindowsPrintServerAudit.md) | Liest Windows Print Server Audit aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-PrintServerConfiguration.ps1` | [ps1](PrintServer/documentation/Export-PrintServerConfiguration.ps1) | [md](PrintServer/documentation/Export-PrintServerConfiguration.md) | Liest die Gesamtkonfiguration des Druckservers (Rollen, Dienste, Freigaben) aus und erstellt einen Bericht. |
| `documentation/Export-PrintJobHistory.ps1` | [ps1](PrintServer/documentation/Export-PrintJobHistory.ps1) | [md](PrintServer/documentation/Export-PrintJobHistory.md) | Liest das Druckauftrags-Ereignisprotokoll aus und erstellt eine historische Uebersicht nach Drucker oder Benutzer. |
| `documentation/Export-PrinterGpoDeploymentReport.ps1` | [ps1](PrintServer/documentation/Export-PrinterGpoDeploymentReport.ps1) | [md](PrintServer/documentation/Export-PrinterGpoDeploymentReport.md) | Dokumentiert GPO- oder Gruppen-basierte Druckerzuweisungen. |
| `documentation/Export-PrintServerMigrationPackage.ps1` | [ps1](PrintServer/documentation/Export-PrintServerMigrationPackage.ps1) | [md](PrintServer/documentation/Export-PrintServerMigrationPackage.md) | Exportiert Druckserverkonfiguration fuer Migration oder Wiederherstellung. |

#### [`audit/`](PrintServer/audit/README.md)

Diese Skripte pruefen Druckserver und Clients auf Erreichbarkeit, Sicherheit und Betriebszustand. Sie betrachten Warteschlangen, Offline-Drucker, Ports, Treiberversionen und den Spooler-Dienst.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `audit/Test-PrintDriverVersion.ps1` | [ps1](PrintServer/audit/Test-PrintDriverVersion.ps1) | [md](PrintServer/audit/Test-PrintDriverVersion.md) | Prueft Print Driver Version auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-PrinterOfflineStatus.ps1` | [ps1](PrintServer/audit/Test-PrinterOfflineStatus.ps1) | [md](PrintServer/audit/Test-PrinterOfflineStatus.md) | Prueft Printer Offline Status auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-PrinterPortReachability.ps1` | [ps1](PrintServer/audit/Test-PrinterPortReachability.ps1) | [md](PrintServer/audit/Test-PrinterPortReachability.md) | Prueft Printer Port Reachability auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-PrinterSecurity.ps1` | [ps1](PrintServer/audit/Test-PrinterSecurity.ps1) | [md](PrintServer/audit/Test-PrinterSecurity.md) | Prueft Printer Security auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-PrintQueueHealth.ps1` | [ps1](PrintServer/audit/Test-PrintQueueHealth.ps1) | [md](PrintServer/audit/Test-PrintQueueHealth.md) | Prueft Print Queue Health auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-PrintSpoolerService.ps1` | [ps1](PrintServer/audit/Test-PrintSpoolerService.ps1) | [md](PrintServer/audit/Test-PrintSpoolerService.md) | Prueft Print Spooler Service auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsPrintServerClient.ps1` | [ps1](PrintServer/audit/Test-WindowsPrintServerClient.ps1) | [md](PrintServer/audit/Test-WindowsPrintServerClient.md) | Prueft Windows Print Server Client auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-PrinterDriverSignature.ps1` | [ps1](PrintServer/audit/Test-PrinterDriverSignature.ps1) | [md](PrintServer/audit/Test-PrinterDriverSignature.md) | Prueft, ob installierte Druckertreiber gueltige digitale Signaturen besitzen. |
| `audit/Test-PrintSpoolerEventLog.ps1` | [ps1](PrintServer/audit/Test-PrintSpoolerEventLog.ps1) | [md](PrintServer/audit/Test-PrintSpoolerEventLog.md) | Wertet das Spooler-Ereignisprotokoll auf Fehler, Abstuerze und wiederkehrende Probleme aus. |
| `audit/Test-PrinterDriverIsolation.ps1` | [ps1](PrintServer/audit/Test-PrinterDriverIsolation.ps1) | [md](PrintServer/audit/Test-PrinterDriverIsolation.md) | Prueft Treiberisolation und potenziell riskante Treibermodi. |
| `audit/Test-PrinterPublishedInDirectory.ps1` | [ps1](PrintServer/audit/Test-PrinterPublishedInDirectory.ps1) | [md](PrintServer/audit/Test-PrinterPublishedInDirectory.md) | Prueft, ob freigegebene Drucker korrekt im Verzeichnis veroeffentlicht sind. |
| `audit/Test-PrintNightmareMitigation.ps1` | [ps1](PrintServer/audit/Test-PrintNightmareMitigation.ps1) | [md](PrintServer/audit/Test-PrintNightmareMitigation.md) | Prueft Point-and-Print- und Treiberinstallationsrichtlinien auf bekannte Risiken. |

#### [`provisioning/`](PrintServer/provisioning/README.md)

Diese Skripte legen Drucker, Ports, Treiber, Queues, Freigaben und Berechtigungen an oder passen sie an. Sie sind fuer standardisierte Rollouts und wiederkehrende Druckserver-Aenderungen gedacht.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `provisioning/Add-PrintDriverFromRepository.ps1` | [ps1](PrintServer/provisioning/Add-PrintDriverFromRepository.ps1) | [md](PrintServer/provisioning/Add-PrintDriverFromRepository.md) | Fuegt Print Driver From Repository zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-PrinterFromCsv.ps1` | [ps1](PrintServer/provisioning/Add-PrinterFromCsv.ps1) | [md](PrintServer/provisioning/Add-PrinterFromCsv.md) | Fuegt Printer From CSV zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-PrinterPermission.ps1` | [ps1](PrintServer/provisioning/Add-PrinterPermission.ps1) | [md](PrintServer/provisioning/Add-PrinterPermission.md) | Fuegt Printer Permission zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-PrintQueue.ps1` | [ps1](PrintServer/provisioning/Add-PrintQueue.ps1) | [md](PrintServer/provisioning/Add-PrintQueue.md) | Fuegt Print Queue zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Enable-PrinterSharing.ps1` | [ps1](PrintServer/provisioning/Enable-PrinterSharing.ps1) | [md](PrintServer/provisioning/Enable-PrinterSharing.md) | Aktiviert Printer Sharing mit standardisierten Einstellungen. |
| `provisioning/New-PrinterPort.ps1` | [ps1](PrintServer/provisioning/New-PrinterPort.ps1) | [md](PrintServer/provisioning/New-PrinterPort.md) | Legt Printer Port nach definierten Standardvorgaben an. |
| `provisioning/Set-PrinterDefaultSettings.ps1` | [ps1](PrintServer/provisioning/Set-PrinterDefaultSettings.ps1) | [md](PrintServer/provisioning/Set-PrinterDefaultSettings.md) | Aendert Printer Default Settings anhand definierter Vorgaben. |
| `provisioning/Set-PrinterPermissions.ps1` | [ps1](PrintServer/provisioning/Set-PrinterPermissions.ps1) | [md](PrintServer/provisioning/Set-PrinterPermissions.md) | Aendert Printer Permissions anhand definierter Vorgaben. |
| `provisioning/Set-PrinterPort.ps1` | [ps1](PrintServer/provisioning/Set-PrinterPort.ps1) | [md](PrintServer/provisioning/Set-PrinterPort.md) | Aendert Printer Port anhand definierter Vorgaben. |
| `provisioning/Set-PrinterProperties.ps1` | [ps1](PrintServer/provisioning/Set-PrinterProperties.ps1) | [md](PrintServer/provisioning/Set-PrinterProperties.md) | Aendert Printer Properties anhand definierter Vorgaben. |
| `provisioning/Set-PrintQueueProperties.ps1` | [ps1](PrintServer/provisioning/Set-PrintQueueProperties.ps1) | [md](PrintServer/provisioning/Set-PrintQueueProperties.md) | Aendert Print Queue Properties anhand definierter Vorgaben. |
| `provisioning/New-PrintServer.ps1` | [ps1](PrintServer/provisioning/New-PrintServer.ps1) | [md](PrintServer/provisioning/New-PrintServer.md) | Installiert und konfiguriert die Druckserver-Rolle nach definierten Standardvorgaben. |
| `provisioning/Add-PrinterByAdGroup.ps1` | [ps1](PrintServer/provisioning/Add-PrinterByAdGroup.ps1) | [md](PrintServer/provisioning/Add-PrinterByAdGroup.md) | Verbindet Drucker mit AD-Sicherheitsgruppen und setzt Berechtigungen nach Gruppenmitgliedschaft. |
| `provisioning/Set-PrinterLocation.ps1` | [ps1](PrintServer/provisioning/Set-PrinterLocation.ps1) | [md](PrintServer/provisioning/Set-PrinterLocation.md) | Setzt den Standort-Kommentar eines Druckers fuer Verzeichnis- und Suchdienste. |
| `provisioning/Import-PrintServerMigrationPackage.ps1` | [ps1](PrintServer/provisioning/Import-PrintServerMigrationPackage.ps1) | [md](PrintServer/provisioning/Import-PrintServerMigrationPackage.md) | Importiert eine zuvor exportierte Druckserverkonfiguration. |
| `provisioning/Publish-PrinterToDirectory.ps1` | [ps1](PrintServer/provisioning/Publish-PrinterToDirectory.ps1) | [md](PrintServer/provisioning/Publish-PrinterToDirectory.md) | Veroeffentlicht Drucker kontrolliert im Verzeichnisdienst. |
| `provisioning/Set-PrinterDriverIsolation.ps1` | [ps1](PrintServer/provisioning/Set-PrinterDriverIsolation.ps1) | [md](PrintServer/provisioning/Set-PrinterDriverIsolation.md) | Setzt Treiberisolation fuer definierte Druckertreiber. |

#### [`maintenance/`](PrintServer/maintenance/README.md)

Diese Skripte halten Druckserver sauber und betriebsbereit. Sie leeren Queues, entfernen alte Jobs, Ports, Treiber oder Drucker und starten Warteschlangen beziehungsweise Spooler kontrolliert neu.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `maintenance/Clear-OldPrintJobs.ps1` | [ps1](PrintServer/maintenance/Clear-OldPrintJobs.ps1) | [md](PrintServer/maintenance/Clear-OldPrintJobs.md) | Bereinigt Old Print Jobs nach definierten Regeln. |
| `maintenance/Clear-PrintQueue.ps1` | [ps1](PrintServer/maintenance/Clear-PrintQueue.ps1) | [md](PrintServer/maintenance/Clear-PrintQueue.md) | Bereinigt Print Queue nach definierten Regeln. |
| `maintenance/Disable-PrinterSharing.ps1` | [ps1](PrintServer/maintenance/Disable-PrinterSharing.ps1) | [md](PrintServer/maintenance/Disable-PrinterSharing.md) | Deaktiviert Printer Sharing kontrolliert nach Vorgabe. |
| `maintenance/Invoke-PrintServerCleanup.ps1` | [ps1](PrintServer/maintenance/Invoke-PrintServerCleanup.ps1) | [md](PrintServer/maintenance/Invoke-PrintServerCleanup.md) | Fuehrt Print Server Cleanup als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Remove-PrintDriver.ps1` | [ps1](PrintServer/maintenance/Remove-PrintDriver.ps1) | [md](PrintServer/maintenance/Remove-PrintDriver.md) | Entfernt Print Driver kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-Printer.ps1` | [ps1](PrintServer/maintenance/Remove-Printer.ps1) | [md](PrintServer/maintenance/Remove-Printer.md) | Entfernt Printer kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-PrinterPermission.ps1` | [ps1](PrintServer/maintenance/Remove-PrinterPermission.ps1) | [md](PrintServer/maintenance/Remove-PrinterPermission.md) | Entfernt Printer Permission kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-PrinterPort.ps1` | [ps1](PrintServer/maintenance/Remove-PrinterPort.ps1) | [md](PrintServer/maintenance/Remove-PrinterPort.md) | Entfernt Printer Port kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-PrintQueue.ps1` | [ps1](PrintServer/maintenance/Remove-PrintQueue.ps1) | [md](PrintServer/maintenance/Remove-PrintQueue.md) | Entfernt Print Queue kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-UnusedPrintDrivers.ps1` | [ps1](PrintServer/maintenance/Remove-UnusedPrintDrivers.ps1) | [md](PrintServer/maintenance/Remove-UnusedPrintDrivers.md) | Entfernt Unused Print Drivers kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Restart-PrinterQueue.ps1` | [ps1](PrintServer/maintenance/Restart-PrinterQueue.ps1) | [md](PrintServer/maintenance/Restart-PrinterQueue.md) | Startet Printer Queue kontrolliert neu. |
| `maintenance/Restart-PrintSpoolerSafely.ps1` | [ps1](PrintServer/maintenance/Restart-PrintSpoolerSafely.ps1) | [md](PrintServer/maintenance/Restart-PrintSpoolerSafely.md) | Startet Print Spooler Safely kontrolliert neu. |
| `maintenance/Invoke-PrintServerMaintenance.ps1` | [ps1](PrintServer/maintenance/Invoke-PrintServerMaintenance.ps1) | [md](PrintServer/maintenance/Invoke-PrintServerMaintenance.md) | Fuehrt eine gebuendelte Druckserver-Wartungsroutine aus (Queue-Bereinigung, Treiberpruefung, Spooler-Check). |
| `maintenance/Backup-PrintServerConfiguration.ps1` | [ps1](PrintServer/maintenance/Backup-PrintServerConfiguration.ps1) | [md](PrintServer/maintenance/Backup-PrintServerConfiguration.md) | Sichert Druckserverkonfiguration fuer Migration oder Rueckfall. |
| `maintenance/Clear-PrintSpoolerFiles.ps1` | [ps1](PrintServer/maintenance/Clear-PrintSpoolerFiles.ps1) | [md](PrintServer/maintenance/Clear-PrintSpoolerFiles.md) | Bereinigt Spooler-Dateien nach kontrolliertem Stopp des Dienstes. |
| `maintenance/Remove-StalePrinterQueues.ps1` | [ps1](PrintServer/maintenance/Remove-StalePrinterQueues.ps1) | [md](PrintServer/maintenance/Remove-StalePrinterQueues.md) | Entfernt nicht mehr verwendete Warteschlangen nach definierten Kriterien. |
| `maintenance/Restore-PrintServerConfiguration.ps1` | [ps1](PrintServer/maintenance/Restore-PrintServerConfiguration.ps1) | [md](PrintServer/maintenance/Restore-PrintServerConfiguration.md) | Stellt Druckserverkonfiguration aus einer Sicherung wieder her. |

### VPN

Dieser Bereich behandelt RRAS, NPS, VPN-Profile, Zertifikate, Adresspools, Routen und Zugriffsgruppen. Die Unterabschnitte trennen Bestandsaufnahme, technische Pruefung, Konfigurationsaufbau und Rueckbau.

#### [`documentation/`](VPN/documentation/README.md)

Diese Skripte dokumentieren RRAS, NPS, Zertifikate, Clientprofile, Adresspools, Routen und Benutzergruppen. Sie schaffen Transparenz fuer Betrieb, Security Reviews und VPN-Migrationen.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `documentation/Export-NpsConfigurationReport.ps1` | [ps1](VPN/documentation/Export-NpsConfigurationReport.ps1) | [md](VPN/documentation/Export-NpsConfigurationReport.md) | Liest NPS Configuration Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-RrasConfigurationReport.ps1` | [ps1](VPN/documentation/Export-RrasConfigurationReport.ps1) | [md](VPN/documentation/Export-RrasConfigurationReport.md) | Liest RRAS Configuration Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnAddressPoolInventory.ps1` | [ps1](VPN/documentation/Export-VpnAddressPoolInventory.ps1) | [md](VPN/documentation/Export-VpnAddressPoolInventory.md) | Liest VPN Address Pool Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnCertificateInventory.ps1` | [ps1](VPN/documentation/Export-VpnCertificateInventory.ps1) | [md](VPN/documentation/Export-VpnCertificateInventory.md) | Liest VPN Certificate Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnClientProfile.ps1` | [ps1](VPN/documentation/Export-VpnClientProfile.ps1) | [md](VPN/documentation/Export-VpnClientProfile.md) | Liest VPN Client Profile aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnRouteInventory.ps1` | [ps1](VPN/documentation/Export-VpnRouteInventory.ps1) | [md](VPN/documentation/Export-VpnRouteInventory.md) | Liest VPN Route Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnUserAccessReport.ps1` | [ps1](VPN/documentation/Export-VpnUserAccessReport.ps1) | [md](VPN/documentation/Export-VpnUserAccessReport.md) | Liest VPN User Access Report aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnUserGroupInventory.ps1` | [ps1](VPN/documentation/Export-VpnUserGroupInventory.ps1) | [md](VPN/documentation/Export-VpnUserGroupInventory.md) | Liest VPN User Group Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsVpnAudit.ps1` | [ps1](VPN/documentation/Export-WindowsVpnAudit.ps1) | [md](VPN/documentation/Export-WindowsVpnAudit.md) | Liest Windows VPN Audit aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-VpnActiveSessionReport.ps1` | [ps1](VPN/documentation/Export-VpnActiveSessionReport.ps1) | [md](VPN/documentation/Export-VpnActiveSessionReport.md) | Liest aktuell aktive VPN-Verbindungen mit Benutzer, IP und Dauer aus und erstellt einen Bericht. |
| `documentation/Export-VpnConnectionLog.ps1` | [ps1](VPN/documentation/Export-VpnConnectionLog.ps1) | [md](VPN/documentation/Export-VpnConnectionLog.md) | Wertet RRAS-Verbindungslogs aus und erstellt eine historische Uebersicht nach Benutzer und Zeitraum. |
| `documentation/Export-RrasRouteInventory.ps1` | [ps1](VPN/documentation/Export-RrasRouteInventory.ps1) | [md](VPN/documentation/Export-RrasRouteInventory.md) | Liest die RRAS-Routingtabelle und statische Routen aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-NpsAccountingReport.ps1` | [ps1](VPN/documentation/Export-NpsAccountingReport.ps1) | [md](VPN/documentation/Export-NpsAccountingReport.md) | Erstellt Bericht aus NPS-Accounting-Daten nach Zeitraum und Benutzer. |
| `documentation/Export-NpsRadiusClientInventory.ps1` | [ps1](VPN/documentation/Export-NpsRadiusClientInventory.ps1) | [md](VPN/documentation/Export-NpsRadiusClientInventory.md) | Liest RADIUS-Clients und Shared-Secret-Metadaten ohne Geheimniswerte aus. |
| `documentation/Export-VpnMfaConfiguration.ps1` | [ps1](VPN/documentation/Export-VpnMfaConfiguration.ps1) | [md](VPN/documentation/Export-VpnMfaConfiguration.md) | Dokumentiert NPS/MFA-Erweiterung und relevante Richtlinien. |

#### [`audit/`](VPN/audit/README.md)

Diese Skripte pruefen VPN- und Remotezugriffskomponenten auf Funktion und Sicherheitslage. Sie betrachten Dienste, Zertifikate, Firewallregeln, DNS, Routing, NPS-Richtlinien und Adressbereiche.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `audit/Test-RrasServiceHealth.ps1` | [ps1](VPN/audit/Test-RrasServiceHealth.ps1) | [md](VPN/audit/Test-RrasServiceHealth.md) | Prueft RRAS Service Health auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnAddressPool.ps1` | [ps1](VPN/audit/Test-VpnAddressPool.ps1) | [md](VPN/audit/Test-VpnAddressPool.md) | Prueft VPN Address Pool auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnCertificateExpiry.ps1` | [ps1](VPN/audit/Test-VpnCertificateExpiry.ps1) | [md](VPN/audit/Test-VpnCertificateExpiry.md) | Prueft VPN Certificate Expiry auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnDnsRegistration.ps1` | [ps1](VPN/audit/Test-VpnDnsRegistration.ps1) | [md](VPN/audit/Test-VpnDnsRegistration.md) | Prueft VPN DNS Registration auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnFirewallRules.ps1` | [ps1](VPN/audit/Test-VpnFirewallRules.ps1) | [md](VPN/audit/Test-VpnFirewallRules.md) | Prueft VPN Firewall Rules auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnNpsPolicy.ps1` | [ps1](VPN/audit/Test-VpnNpsPolicy.ps1) | [md](VPN/audit/Test-VpnNpsPolicy.md) | Prueft VPN NPS Policy auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnRoutingConfiguration.ps1` | [ps1](VPN/audit/Test-VpnRoutingConfiguration.ps1) | [md](VPN/audit/Test-VpnRoutingConfiguration.md) | Prueft VPN Routing Configuration auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsVpnConfiguration.ps1` | [ps1](VPN/audit/Test-WindowsVpnConfiguration.ps1) | [md](VPN/audit/Test-WindowsVpnConfiguration.md) | Prueft Windows VPN Configuration auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-VpnTunnelHealth.ps1` | [ps1](VPN/audit/Test-VpnTunnelHealth.ps1) | [md](VPN/audit/Test-VpnTunnelHealth.md) | Prueft aktive VPN-Tunnel auf Verbindungsstatus, Protokoll und Fehlerraten. |
| `audit/Test-VpnActiveSessions.ps1` | [ps1](VPN/audit/Test-VpnActiveSessions.ps1) | [md](VPN/audit/Test-VpnActiveSessions.md) | Prueft aktive VPN-Verbindungen auf Anzahl, Alter und ungewoehnliche Quellen. |
| `audit/Test-NpsConnectionRequestPolicy.ps1` | [ps1](VPN/audit/Test-NpsConnectionRequestPolicy.ps1) | [md](VPN/audit/Test-NpsConnectionRequestPolicy.md) | Prueft NPS-Verbindungsanforderungsrichtlinien auf Vollstaendigkeit und Sicherheitskonfiguration. |
| `audit/Test-RrasAccountingConfiguration.ps1` | [ps1](VPN/audit/Test-RrasAccountingConfiguration.ps1) | [md](VPN/audit/Test-RrasAccountingConfiguration.md) | Prueft RRAS/NPS-Accounting auf Aktivierung, Ziel und Schreibbarkeit. |
| `audit/Test-VpnCertificateChain.ps1` | [ps1](VPN/audit/Test-VpnCertificateChain.ps1) | [md](VPN/audit/Test-VpnCertificateChain.md) | Prueft Zertifikatkette, Sperrlisten und Vertrauensstellung fuer VPN-Zertifikate. |
| `audit/Test-VpnEapTlsConfiguration.ps1` | [ps1](VPN/audit/Test-VpnEapTlsConfiguration.ps1) | [md](VPN/audit/Test-VpnEapTlsConfiguration.md) | Prueft EAP-TLS-Konfiguration, Zertifikatketten und Clientauthentifizierung. |
| `audit/Test-VpnMfaExtension.ps1` | [ps1](VPN/audit/Test-VpnMfaExtension.ps1) | [md](VPN/audit/Test-VpnMfaExtension.md) | Prueft NPS MFA Extension, Registrierung und Ereignisprotokolle. |

#### [`provisioning/`](VPN/provisioning/README.md)

Diese Skripte erstellen oder aendern VPN-Konfigurationen, Profile, Policies, Zertifikatsbindungen, Routen, Adresspools und Gruppenmitgliedschaften. Sie sind fuer nachvollziehbare VPN-Bereitstellung und kontrollierte Aenderungen gedacht.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `provisioning/Add-VpnAddressPool.ps1` | [ps1](VPN/provisioning/Add-VpnAddressPool.ps1) | [md](VPN/provisioning/Add-VpnAddressPool.md) | Fuegt VPN Address Pool zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-VpnRoute.ps1` | [ps1](VPN/provisioning/Add-VpnRoute.ps1) | [md](VPN/provisioning/Add-VpnRoute.md) | Fuegt VPN Route zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Add-VpnUserToGroup.ps1` | [ps1](VPN/provisioning/Add-VpnUserToGroup.ps1) | [md](VPN/provisioning/Add-VpnUserToGroup.md) | Fuegt VPN User To Group zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Import-VpnCertificate.ps1` | [ps1](VPN/provisioning/Import-VpnCertificate.ps1) | [md](VPN/provisioning/Import-VpnCertificate.md) | Importiert VPN Certificate fuer Bereitstellung oder Betrieb. |
| `provisioning/New-NpsVpnPolicy.ps1` | [ps1](VPN/provisioning/New-NpsVpnPolicy.ps1) | [md](VPN/provisioning/New-NpsVpnPolicy.md) | Legt NPS VPN Policy nach definierten Standardvorgaben an. |
| `provisioning/New-VpnClientProfile.ps1` | [ps1](VPN/provisioning/New-VpnClientProfile.ps1) | [md](VPN/provisioning/New-VpnClientProfile.md) | Legt VPN Client Profile nach definierten Standardvorgaben an. |
| `provisioning/New-VpnConfiguration.ps1` | [ps1](VPN/provisioning/New-VpnConfiguration.ps1) | [md](VPN/provisioning/New-VpnConfiguration.md) | Legt VPN Configuration nach definierten Standardvorgaben an. |
| `provisioning/New-VpnUserGroup.ps1` | [ps1](VPN/provisioning/New-VpnUserGroup.ps1) | [md](VPN/provisioning/New-VpnUserGroup.md) | Legt VPN User Group nach definierten Standardvorgaben an. |
| `provisioning/Set-NpsVpnPolicy.ps1` | [ps1](VPN/provisioning/Set-NpsVpnPolicy.ps1) | [md](VPN/provisioning/Set-NpsVpnPolicy.md) | Aendert NPS VPN Policy anhand definierter Vorgaben. |
| `provisioning/Set-VpnAddressPool.ps1` | [ps1](VPN/provisioning/Set-VpnAddressPool.ps1) | [md](VPN/provisioning/Set-VpnAddressPool.md) | Aendert VPN Address Pool anhand definierter Vorgaben. |
| `provisioning/Set-VpnCertificateBinding.ps1` | [ps1](VPN/provisioning/Set-VpnCertificateBinding.ps1) | [md](VPN/provisioning/Set-VpnCertificateBinding.md) | Aendert VPN Certificate Binding anhand definierter Vorgaben. |
| `provisioning/Set-VpnClientProfile.ps1` | [ps1](VPN/provisioning/Set-VpnClientProfile.ps1) | [md](VPN/provisioning/Set-VpnClientProfile.md) | Aendert VPN Client Profile anhand definierter Vorgaben. |
| `provisioning/Set-VpnConfiguration.ps1` | [ps1](VPN/provisioning/Set-VpnConfiguration.ps1) | [md](VPN/provisioning/Set-VpnConfiguration.md) | Aendert VPN Configuration anhand definierter Vorgaben. |
| `provisioning/Set-VpnDnsSuffix.ps1` | [ps1](VPN/provisioning/Set-VpnDnsSuffix.ps1) | [md](VPN/provisioning/Set-VpnDnsSuffix.md) | Aendert VPN DNS Suffix anhand definierter Vorgaben. |
| `provisioning/Set-VpnRoute.ps1` | [ps1](VPN/provisioning/Set-VpnRoute.ps1) | [md](VPN/provisioning/Set-VpnRoute.md) | Aendert VPN Route anhand definierter Vorgaben. |
| `provisioning/Enable-VpnProtocol.ps1` | [ps1](VPN/provisioning/Enable-VpnProtocol.ps1) | [md](VPN/provisioning/Enable-VpnProtocol.md) | Aktiviert oder deaktiviert VPN-Protokolle (IKEv2, SSTP, L2TP) auf dem RRAS-Server. |
| `provisioning/New-RrasServer.ps1` | [ps1](VPN/provisioning/New-RrasServer.ps1) | [md](VPN/provisioning/New-RrasServer.md) | Installiert und grundkonfiguriert RRAS als VPN-Server nach definierten Standardvorgaben. |
| `provisioning/Set-VpnAuthenticationMethod.ps1` | [ps1](VPN/provisioning/Set-VpnAuthenticationMethod.ps1) | [md](VPN/provisioning/Set-VpnAuthenticationMethod.md) | Konfiguriert die Authentifizierungsmethoden (EAP, MS-CHAPv2, Zertifikat) fuer VPN-Verbindungen. |
| `provisioning/New-NpsRadiusClient.ps1` | [ps1](VPN/provisioning/New-NpsRadiusClient.ps1) | [md](VPN/provisioning/New-NpsRadiusClient.md) | Legt einen RADIUS-Client mit Name, Adresse und Secret-Vorgabe an. |
| `provisioning/Set-NpsAccounting.ps1` | [ps1](VPN/provisioning/Set-NpsAccounting.ps1) | [md](VPN/provisioning/Set-NpsAccounting.md) | Konfiguriert NPS-Accounting-Ziel, Format und Aufbewahrung. |
| `provisioning/Set-VpnMfaExtension.ps1` | [ps1](VPN/provisioning/Set-VpnMfaExtension.ps1) | [md](VPN/provisioning/Set-VpnMfaExtension.md) | Konfiguriert die NPS MFA Extension fuer VPN-Anmeldungen. |
| `provisioning/Set-VpnSplitTunneling.ps1` | [ps1](VPN/provisioning/Set-VpnSplitTunneling.ps1) | [md](VPN/provisioning/Set-VpnSplitTunneling.md) | Konfiguriert Split-Tunneling-Einstellungen fuer VPN-Profile. |

#### [`maintenance/`](VPN/maintenance/README.md)

Diese Skripte bereinigen Sitzungen, Zertifikate, Richtlinien, Profile, Gruppen, Routen und Adresspools. Sie unterstuetzen Wartungsfenster, Rueckbau und regelmaessige Betriebsbereinigung.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `maintenance/Clear-VpnStaleSessions.ps1` | [ps1](VPN/maintenance/Clear-VpnStaleSessions.ps1) | [md](VPN/maintenance/Clear-VpnStaleSessions.md) | Bereinigt VPN Stale Sessions nach definierten Regeln. |
| `maintenance/Invoke-RrasServiceRestart.ps1` | [ps1](VPN/maintenance/Invoke-RrasServiceRestart.ps1) | [md](VPN/maintenance/Invoke-RrasServiceRestart.md) | Fuehrt RRAS Service Restart als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Invoke-VpnMaintenance.ps1` | [ps1](VPN/maintenance/Invoke-VpnMaintenance.ps1) | [md](VPN/maintenance/Invoke-VpnMaintenance.md) | Fuehrt VPN Maintenance als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Remove-NpsVpnPolicy.ps1` | [ps1](VPN/maintenance/Remove-NpsVpnPolicy.ps1) | [md](VPN/maintenance/Remove-NpsVpnPolicy.md) | Entfernt NPS VPN Policy kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnAddressPool.ps1` | [ps1](VPN/maintenance/Remove-VpnAddressPool.ps1) | [md](VPN/maintenance/Remove-VpnAddressPool.md) | Entfernt VPN Address Pool kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnCertificateBinding.ps1` | [ps1](VPN/maintenance/Remove-VpnCertificateBinding.ps1) | [md](VPN/maintenance/Remove-VpnCertificateBinding.md) | Entfernt VPN Certificate Binding kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnClientProfile.ps1` | [ps1](VPN/maintenance/Remove-VpnClientProfile.ps1) | [md](VPN/maintenance/Remove-VpnClientProfile.md) | Entfernt VPN Client Profile kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnConfiguration.ps1` | [ps1](VPN/maintenance/Remove-VpnConfiguration.ps1) | [md](VPN/maintenance/Remove-VpnConfiguration.md) | Entfernt VPN Configuration kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnExpiredCertificates.ps1` | [ps1](VPN/maintenance/Remove-VpnExpiredCertificates.ps1) | [md](VPN/maintenance/Remove-VpnExpiredCertificates.md) | Entfernt VPN Expired Certificates kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnRoute.ps1` | [ps1](VPN/maintenance/Remove-VpnRoute.ps1) | [md](VPN/maintenance/Remove-VpnRoute.md) | Entfernt VPN Route kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnUserFromGroup.ps1` | [ps1](VPN/maintenance/Remove-VpnUserFromGroup.ps1) | [md](VPN/maintenance/Remove-VpnUserFromGroup.md) | Entfernt VPN User From Group kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-VpnUserGroup.ps1` | [ps1](VPN/maintenance/Remove-VpnUserGroup.ps1) | [md](VPN/maintenance/Remove-VpnUserGroup.md) | Entfernt VPN User Group kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Rotate-VpnCertificates.ps1` | [ps1](VPN/maintenance/Rotate-VpnCertificates.ps1) | [md](VPN/maintenance/Rotate-VpnCertificates.md) | Wechselt VPN Certificates im Rahmen eines geplanten Rotationsprozesses. |
| `maintenance/Invoke-VpnLogRotation.ps1` | [ps1](VPN/maintenance/Invoke-VpnLogRotation.ps1) | [md](VPN/maintenance/Invoke-VpnLogRotation.md) | Archiviert und rotiert RRAS-Verbindungslogs nach definierten Aufbewahrungsregeln. |
| `maintenance/Reset-VpnUserSession.ps1` | [ps1](VPN/maintenance/Reset-VpnUserSession.ps1) | [md](VPN/maintenance/Reset-VpnUserSession.md) | Beendet eine aktive VPN-Sitzung eines Benutzers kontrolliert auf dem RRAS-Server. |
| `maintenance/Rotate-NpsSharedSecret.ps1` | [ps1](VPN/maintenance/Rotate-NpsSharedSecret.ps1) | [md](VPN/maintenance/Rotate-NpsSharedSecret.md) | Rotiert den RADIUS-Shared-Secret zwischen NPS-Server und angebundenen Clients nach definierten Vorgaben. |
| `maintenance/Clear-NpsAccountingLogs.ps1` | [ps1](VPN/maintenance/Clear-NpsAccountingLogs.ps1) | [md](VPN/maintenance/Clear-NpsAccountingLogs.md) | Bereinigt oder archiviert NPS-Accounting-Logs nach Regeln. |
| `maintenance/Disable-VpnUserAccess.ps1` | [ps1](VPN/maintenance/Disable-VpnUserAccess.ps1) | [md](VPN/maintenance/Disable-VpnUserAccess.md) | Entzieht einem Benutzer kontrolliert den VPN-Zugriff. |
| `maintenance/Remove-NpsRadiusClient.ps1` | [ps1](VPN/maintenance/Remove-NpsRadiusClient.ps1) | [md](VPN/maintenance/Remove-NpsRadiusClient.md) | Entfernt einen RADIUS-Client kontrolliert nach Freigabe. |

### WindowsServer

Dieser Bereich enthaelt rollenuebergreifende Serveraufgaben fuer Betriebssystem, Rollen, Features, Dienste, Firewall, Zertifikate, Updates, Tasks und lokale Gruppen. Die Unterabschnitte machen sichtbar, welche Skripte nur lesen, welche pruefen und welche Systeme gezielt veraendern.

#### [`documentation/`](WindowsServer/documentation/README.md)

Diese Skripte lesen rollenuebergreifende Windows-Server-Konfigurationen aus. Sie dokumentieren Rollen, Features, Dienste, Firewallregeln, Zertifikate, Tasks, Updates, Datentraeger, Gruppen und Ereignisweiterleitungen.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `documentation/Export-WindowsCertificateBindingInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsCertificateBindingInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsCertificateBindingInventory.md) | Liest Windows Certificate Binding Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsDiskInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsDiskInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsDiskInventory.md) | Liest Windows Disk Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsEventSubscriptionInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsEventSubscriptionInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsEventSubscriptionInventory.md) | Liest Windows Event Subscription Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsFeatureSet.ps1` | [ps1](WindowsServer/documentation/Export-WindowsFeatureSet.ps1) | [md](WindowsServer/documentation/Export-WindowsFeatureSet.md) | Liest Windows Feature Set aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsFirewallRuleInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsFirewallRuleInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsFirewallRuleInventory.md) | Liest Windows Firewall Rule Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsLocalGroupInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsLocalGroupInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsLocalGroupInventory.md) | Liest Windows Local Group Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsScheduledTaskInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsScheduledTaskInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsScheduledTaskInventory.md) | Liest Windows Scheduled Task Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsServerCertificateInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsServerCertificateInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsServerCertificateInventory.md) | Liest Windows Server Certificate Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsServerInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsServerInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsServerInventory.md) | Liest Windows Server Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsServerRoleInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsServerRoleInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsServerRoleInventory.md) | Liest Windows Server Role Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsServiceConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsServiceConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsServiceConfiguration.md) | Liest Windows Service Configuration aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsServiceInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsServiceInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsServiceInventory.md) | Liest Windows Service Inventory aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsUpdatePolicy.ps1` | [ps1](WindowsServer/documentation/Export-WindowsUpdatePolicy.ps1) | [md](WindowsServer/documentation/Export-WindowsUpdatePolicy.md) | Liest Windows Update Policy aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsInstalledSoftwareInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsInstalledSoftwareInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsInstalledSoftwareInventory.md) | Liest installierte Software (MSI, Appx, Chocolatey) aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsHotfixInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsHotfixInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsHotfixInventory.md) | Liest installierte Windows-Updates und Hotfixes aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsNetworkConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsNetworkConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsNetworkConfiguration.md) | Liest Netzwerkadapter, IP-Konfigurationen und DNS-Eintraege aus und erstellt eine Dokumentation oder einen Bericht. |
| `documentation/Export-WindowsRegistryBaseline.ps1` | [ps1](WindowsServer/documentation/Export-WindowsRegistryBaseline.ps1) | [md](WindowsServer/documentation/Export-WindowsRegistryBaseline.md) | Exportiert definierte Registry-Schluessel als Sicherheits- oder Konfigurationsbaseline. |
| `documentation/Export-WindowsProcessInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsProcessInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsProcessInventory.md) | Liest laufende Prozesse mit Pfad, PID und Dienstkonto aus und erstellt eine Momentaufnahme. |
| `documentation/Export-WindowsBackupStatus.ps1` | [ps1](WindowsServer/documentation/Export-WindowsBackupStatus.ps1) | [md](WindowsServer/documentation/Export-WindowsBackupStatus.md) | Liest Windows-Backup-Status, letzte Sicherungen und Zielinformationen aus. |
| `documentation/Export-WindowsCertificateAuthorityConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsCertificateAuthorityConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsCertificateAuthorityConfiguration.md) | Liest AD-CS- beziehungsweise CA-Konfiguration, Templates, CRL- und AIA-Pfade aus. |
| `documentation/Export-WindowsDhcpServerConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsDhcpServerConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsDhcpServerConfiguration.md) | Liest DHCP-Scopes, Optionen, Reservierungen und Failover-Konfigurationen aus. |
| `documentation/Export-WindowsDnsServerConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsDnsServerConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsDnsServerConfiguration.md) | Liest DNS-Zonen, Forwarder, Scavenging und Servereinstellungen aus. |
| `documentation/Export-WindowsIisConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsIisConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsIisConfiguration.md) | Liest IIS-Sites, App Pools, Bindings und Zertifikatsbindungen aus. |
| `documentation/Export-WindowsLocalUserInventory.ps1` | [ps1](WindowsServer/documentation/Export-WindowsLocalUserInventory.ps1) | [md](WindowsServer/documentation/Export-WindowsLocalUserInventory.md) | Liest lokale Benutzerkonten, Status und Gruppenmitgliedschaften aus. |
| `documentation/Export-WindowsTlsConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsTlsConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsTlsConfiguration.md) | Liest SCHANNEL-, TLS- und Cipher-Suite-Konfigurationen aus. |
| `documentation/Export-WindowsVssWriterStatus.ps1` | [ps1](WindowsServer/documentation/Export-WindowsVssWriterStatus.ps1) | [md](WindowsServer/documentation/Export-WindowsVssWriterStatus.md) | Liest VSS-Writer-Zustaende und letzte Fehler fuer Backup-Reviews aus. |
| `documentation/Export-WindowsWsusConfiguration.ps1` | [ps1](WindowsServer/documentation/Export-WindowsWsusConfiguration.ps1) | [md](WindowsServer/documentation/Export-WindowsWsusConfiguration.md) | Liest WSUS-Synchronisation, Produkte, Klassifizierungen und Zielgruppen aus. |

#### [`audit/`](WindowsServer/audit/README.md)

Diese Skripte pruefen Windows Server auf Baseline-, Sicherheits- und Betriebsabweichungen. Dazu gehoeren Updates, Firewall, Dienste, Ereignisprotokolle, Speicherplatz, Zertifikate, RDP, Zeitdienst und Neustartstatus.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `audit/Test-WindowsCertificateExpiry.ps1` | [ps1](WindowsServer/audit/Test-WindowsCertificateExpiry.ps1) | [md](WindowsServer/audit/Test-WindowsCertificateExpiry.md) | Prueft Windows Certificate Expiry auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsDiskSpace.ps1` | [ps1](WindowsServer/audit/Test-WindowsDiskSpace.ps1) | [md](WindowsServer/audit/Test-WindowsDiskSpace.md) | Prueft Windows Disk Space auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsDnsClientSettings.ps1` | [ps1](WindowsServer/audit/Test-WindowsDnsClientSettings.ps1) | [md](WindowsServer/audit/Test-WindowsDnsClientSettings.md) | Prueft Windows DNS Client Settings auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsEventLogErrors.ps1` | [ps1](WindowsServer/audit/Test-WindowsEventLogErrors.ps1) | [md](WindowsServer/audit/Test-WindowsEventLogErrors.md) | Prueft Windows Event Log Errors auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsFirewallProfile.ps1` | [ps1](WindowsServer/audit/Test-WindowsFirewallProfile.ps1) | [md](WindowsServer/audit/Test-WindowsFirewallProfile.md) | Prueft Windows Firewall Profile auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsLocalAdministratorMembership.ps1` | [ps1](WindowsServer/audit/Test-WindowsLocalAdministratorMembership.ps1) | [md](WindowsServer/audit/Test-WindowsLocalAdministratorMembership.md) | Prueft Windows Local Administrator Membership auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsNtpConfiguration.ps1` | [ps1](WindowsServer/audit/Test-WindowsNtpConfiguration.ps1) | [md](WindowsServer/audit/Test-WindowsNtpConfiguration.md) | Prueft Windows NTP Configuration auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsPendingReboot.ps1` | [ps1](WindowsServer/audit/Test-WindowsPendingReboot.ps1) | [md](WindowsServer/audit/Test-WindowsPendingReboot.md) | Prueft Windows Pending Reboot auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsRdpConfiguration.ps1` | [ps1](WindowsServer/audit/Test-WindowsRdpConfiguration.ps1) | [md](WindowsServer/audit/Test-WindowsRdpConfiguration.md) | Prueft Windows RDP Configuration auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsSecurityOptions.ps1` | [ps1](WindowsServer/audit/Test-WindowsSecurityOptions.ps1) | [md](WindowsServer/audit/Test-WindowsSecurityOptions.md) | Prueft Windows Security Options auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsServerBaseline.ps1` | [ps1](WindowsServer/audit/Test-WindowsServerBaseline.ps1) | [md](WindowsServer/audit/Test-WindowsServerBaseline.md) | Prueft Windows Server Baseline auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsServiceState.ps1` | [ps1](WindowsServer/audit/Test-WindowsServiceState.ps1) | [md](WindowsServer/audit/Test-WindowsServiceState.md) | Prueft Windows Service State auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsTaskSchedulerHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsTaskSchedulerHealth.ps1) | [md](WindowsServer/audit/Test-WindowsTaskSchedulerHealth.md) | Prueft Windows Task Scheduler Health auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsUpdateCompliance.ps1` | [ps1](WindowsServer/audit/Test-WindowsUpdateCompliance.ps1) | [md](WindowsServer/audit/Test-WindowsUpdateCompliance.md) | Prueft Windows Update Compliance auf Zustand, Abweichungen oder Risiken. |
| `audit/Test-WindowsBitLockerStatus.ps1` | [ps1](WindowsServer/audit/Test-WindowsBitLockerStatus.ps1) | [md](WindowsServer/audit/Test-WindowsBitLockerStatus.md) | Prueft den BitLocker-Verschluesselungsstatus aller Volumes und meldet unverschluesselte Laufwerke. |
| `audit/Test-WindowsDefenderStatus.ps1` | [ps1](WindowsServer/audit/Test-WindowsDefenderStatus.ps1) | [md](WindowsServer/audit/Test-WindowsDefenderStatus.md) | Prueft Windows Defender/AV-Schutzstatus, Signaturen und Echtzeitschutz auf Servern. |
| `audit/Test-WindowsSmb1Status.ps1` | [ps1](WindowsServer/audit/Test-WindowsSmb1Status.ps1) | [md](WindowsServer/audit/Test-WindowsSmb1Status.md) | Prueft, ob das unsichere SMB1-Protokoll server-weit aktiv ist. |
| `audit/Test-WindowsAuditPolicy.ps1` | [ps1](WindowsServer/audit/Test-WindowsAuditPolicy.ps1) | [md](WindowsServer/audit/Test-WindowsAuditPolicy.md) | Prueft die konfigurierten Auditrichtlinien auf Vollstaendigkeit und Sicherheits-Baseline-Konformitaet. |
| `audit/Test-WindowsOpenPorts.ps1` | [ps1](WindowsServer/audit/Test-WindowsOpenPorts.ps1) | [md](WindowsServer/audit/Test-WindowsOpenPorts.md) | Prueft lauschende Ports und Prozesse auf unerwartete oder nicht autorisierte Bindungen. |
| `audit/Test-WindowsLapsConfiguration.ps1` | [ps1](WindowsServer/audit/Test-WindowsLapsConfiguration.ps1) | [md](WindowsServer/audit/Test-WindowsLapsConfiguration.md) | Prueft, ob LAPS korrekt installiert, konfiguriert und fuer Computerkonten aktiv ist. |
| `audit/Test-WindowsRemoteManagement.ps1` | [ps1](WindowsServer/audit/Test-WindowsRemoteManagement.ps1) | [md](WindowsServer/audit/Test-WindowsRemoteManagement.md) | Prueft WinRM-Konfiguration, Listener, Authentifizierungseinstellungen und Firewall-Regeln. |
| `audit/Test-WindowsCredentialGuardStatus.ps1` | [ps1](WindowsServer/audit/Test-WindowsCredentialGuardStatus.ps1) | [md](WindowsServer/audit/Test-WindowsCredentialGuardStatus.md) | Prueft, ob Credential Guard aktiviert ist und korrekt auf unterstuetzten Systemen laeuft. |
| `audit/Test-WindowsUacConfiguration.ps1` | [ps1](WindowsServer/audit/Test-WindowsUacConfiguration.ps1) | [md](WindowsServer/audit/Test-WindowsUacConfiguration.md) | Prueft UAC-Einstellungen auf Konformitaet mit der definierten Sicherheits-Baseline. |
| `audit/Test-WindowsBackupStatus.ps1` | [ps1](WindowsServer/audit/Test-WindowsBackupStatus.ps1) | [md](WindowsServer/audit/Test-WindowsBackupStatus.md) | Prueft Windows-Backups auf Alter, Fehler und fehlende Sicherungen. |
| `audit/Test-WindowsCertificateAuthorityHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsCertificateAuthorityHealth.ps1) | [md](WindowsServer/audit/Test-WindowsCertificateAuthorityHealth.md) | Prueft CA-Dienste, CRL/AIA-Erreichbarkeit und Zertifizierungsstellenzustand. |
| `audit/Test-WindowsDhcpScopeUtilization.ps1` | [ps1](WindowsServer/audit/Test-WindowsDhcpScopeUtilization.ps1) | [md](WindowsServer/audit/Test-WindowsDhcpScopeUtilization.md) | Prueft DHCP-Scopes auf Auslastung, freie Adressen und Reservierungskonflikte. |
| `audit/Test-WindowsDnsServerHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsDnsServerHealth.ps1) | [md](WindowsServer/audit/Test-WindowsDnsServerHealth.md) | Prueft DNS-Dienst, Zonenladung, Forwarder und kritische DNS-Ereignisse. |
| `audit/Test-WindowsEventForwarding.ps1` | [ps1](WindowsServer/audit/Test-WindowsEventForwarding.ps1) | [md](WindowsServer/audit/Test-WindowsEventForwarding.md) | Prueft Windows Event Forwarding auf Abonnements, Quellen und Sammlerzustand. |
| `audit/Test-WindowsIisSiteHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsIisSiteHealth.ps1) | [md](WindowsServer/audit/Test-WindowsIisSiteHealth.md) | Prueft IIS-Sites, App Pools, Bindings und Zertifikate auf Betriebszustand. |
| `audit/Test-WindowsLocalAccountPolicy.ps1` | [ps1](WindowsServer/audit/Test-WindowsLocalAccountPolicy.ps1) | [md](WindowsServer/audit/Test-WindowsLocalAccountPolicy.md) | Prueft lokale Kontorichtlinien, Gastkonto, Kennwortalter und Sperrregeln. |
| `audit/Test-WindowsSmbSigning.ps1` | [ps1](WindowsServer/audit/Test-WindowsSmbSigning.ps1) | [md](WindowsServer/audit/Test-WindowsSmbSigning.md) | Prueft SMB-Signing-Konfiguration und Abweichungen von der Sicherheitsbaseline. |
| `audit/Test-WindowsTlsConfiguration.ps1` | [ps1](WindowsServer/audit/Test-WindowsTlsConfiguration.ps1) | [md](WindowsServer/audit/Test-WindowsTlsConfiguration.md) | Prueft TLS-Versionen, Cipher Suites und SCHANNEL-Haertung. |
| `audit/Test-WindowsUpdateServiceHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsUpdateServiceHealth.ps1) | [md](WindowsServer/audit/Test-WindowsUpdateServiceHealth.md) | Prueft Windows-Update-Dienste, Komponenten und letzte Suchlaeufe. |
| `audit/Test-WindowsVssWriterHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsVssWriterHealth.ps1) | [md](WindowsServer/audit/Test-WindowsVssWriterHealth.md) | Prueft VSS Writer auf Fehler, stabile Zustaende und Backup-Bereitschaft. |
| `audit/Test-WindowsWsusHealth.ps1` | [ps1](WindowsServer/audit/Test-WindowsWsusHealth.ps1) | [md](WindowsServer/audit/Test-WindowsWsusHealth.md) | Prueft WSUS-Synchronisation, Clients, abgelehnte Updates und Datenbankzustand. |

#### [`provisioning/`](WindowsServer/provisioning/README.md)

Diese Skripte installieren oder konfigurieren Windows-Server-Ressourcen und Betriebssystemstandards. Sie setzen Rollen, Features, Firewallregeln, Tasks, Zertifikate, lokale Gruppen, Dienste, Zeit, Updates und Datentraeger auf.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `provisioning/Add-WindowsLocalGroupMember.ps1` | [ps1](WindowsServer/provisioning/Add-WindowsLocalGroupMember.ps1) | [md](WindowsServer/provisioning/Add-WindowsLocalGroupMember.md) | Fuegt Windows Local Group Member zu einer bestehenden Konfiguration hinzu. |
| `provisioning/Enable-WindowsFeatureSet.ps1` | [ps1](WindowsServer/provisioning/Enable-WindowsFeatureSet.ps1) | [md](WindowsServer/provisioning/Enable-WindowsFeatureSet.md) | Aktiviert Windows Feature Set mit standardisierten Einstellungen. |
| `provisioning/Import-WindowsServerCertificate.ps1` | [ps1](WindowsServer/provisioning/Import-WindowsServerCertificate.ps1) | [md](WindowsServer/provisioning/Import-WindowsServerCertificate.md) | Importiert Windows Server Certificate fuer Bereitstellung oder Betrieb. |
| `provisioning/Initialize-WindowsDataDisk.ps1` | [ps1](WindowsServer/provisioning/Initialize-WindowsDataDisk.ps1) | [md](WindowsServer/provisioning/Initialize-WindowsDataDisk.md) | Initialisiert Windows Data Disk nach Standardvorgaben. |
| `provisioning/Install-WindowsServerRole.ps1` | [ps1](WindowsServer/provisioning/Install-WindowsServerRole.ps1) | [md](WindowsServer/provisioning/Install-WindowsServerRole.md) | Installiert Windows Server Role nach definiertem Bereitstellungsprozess. |
| `provisioning/New-WindowsEventSubscription.ps1` | [ps1](WindowsServer/provisioning/New-WindowsEventSubscription.ps1) | [md](WindowsServer/provisioning/New-WindowsEventSubscription.md) | Legt Windows Event Subscription nach definierten Standardvorgaben an. |
| `provisioning/New-WindowsFirewallRule.ps1` | [ps1](WindowsServer/provisioning/New-WindowsFirewallRule.ps1) | [md](WindowsServer/provisioning/New-WindowsFirewallRule.md) | Legt Windows Firewall Rule nach definierten Standardvorgaben an. |
| `provisioning/New-WindowsLocalAdminGroup.ps1` | [ps1](WindowsServer/provisioning/New-WindowsLocalAdminGroup.ps1) | [md](WindowsServer/provisioning/New-WindowsLocalAdminGroup.md) | Legt Windows Local Admin Group nach definierten Standardvorgaben an. |
| `provisioning/New-WindowsScheduledTask.ps1` | [ps1](WindowsServer/provisioning/New-WindowsScheduledTask.ps1) | [md](WindowsServer/provisioning/New-WindowsScheduledTask.md) | Legt Windows Scheduled Task nach definierten Standardvorgaben an. |
| `provisioning/Resize-WindowsVolume.ps1` | [ps1](WindowsServer/provisioning/Resize-WindowsVolume.ps1) | [md](WindowsServer/provisioning/Resize-WindowsVolume.md) | Aendert die Groesse von Windows Volume nach Kapazitaetsvorgabe. |
| `provisioning/Set-WindowsCertificateBinding.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsCertificateBinding.ps1) | [md](WindowsServer/provisioning/Set-WindowsCertificateBinding.md) | Aendert Windows Certificate Binding anhand definierter Vorgaben. |
| `provisioning/Set-WindowsEventSubscription.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsEventSubscription.ps1) | [md](WindowsServer/provisioning/Set-WindowsEventSubscription.md) | Aendert Windows Event Subscription anhand definierter Vorgaben. |
| `provisioning/Set-WindowsFirewallRule.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsFirewallRule.ps1) | [md](WindowsServer/provisioning/Set-WindowsFirewallRule.md) | Aendert Windows Firewall Rule anhand definierter Vorgaben. |
| `provisioning/Set-WindowsLocalGroupMembership.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsLocalGroupMembership.ps1) | [md](WindowsServer/provisioning/Set-WindowsLocalGroupMembership.md) | Aendert Windows Local Group Membership anhand definierter Vorgaben. |
| `provisioning/Set-WindowsScheduledTask.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsScheduledTask.ps1) | [md](WindowsServer/provisioning/Set-WindowsScheduledTask.md) | Aendert Windows Scheduled Task anhand definierter Vorgaben. |
| `provisioning/Set-WindowsServerBaseline.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsServerBaseline.ps1) | [md](WindowsServer/provisioning/Set-WindowsServerBaseline.md) | Aendert Windows Server Baseline anhand definierter Vorgaben. |
| `provisioning/Set-WindowsServiceStartupType.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsServiceStartupType.ps1) | [md](WindowsServer/provisioning/Set-WindowsServiceStartupType.md) | Aendert Windows Service Startup Type anhand definierter Vorgaben. |
| `provisioning/Set-WindowsTimeConfiguration.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsTimeConfiguration.ps1) | [md](WindowsServer/provisioning/Set-WindowsTimeConfiguration.md) | Aendert Windows Time Configuration anhand definierter Vorgaben. |
| `provisioning/Set-WindowsUpdatePolicy.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsUpdatePolicy.ps1) | [md](WindowsServer/provisioning/Set-WindowsUpdatePolicy.md) | Aendert Windows Update Policy anhand definierter Vorgaben. |
| `provisioning/Enable-WindowsBitLocker.ps1` | [ps1](WindowsServer/provisioning/Enable-WindowsBitLocker.ps1) | [md](WindowsServer/provisioning/Enable-WindowsBitLocker.md) | Aktiviert BitLocker-Laufwerkverschluesselung auf definierten Volumes mit konfigurierbarem Schutztyp. |
| `provisioning/Set-WindowsAuditPolicy.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsAuditPolicy.ps1) | [md](WindowsServer/provisioning/Set-WindowsAuditPolicy.md) | Konfiguriert Windows-Auditrichtlinien (Anmeldung, Objektzugriff, Rechteverwendung) nach Sicherheits-Baseline. |
| `provisioning/Set-WindowsRemoteManagement.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsRemoteManagement.ps1) | [md](WindowsServer/provisioning/Set-WindowsRemoteManagement.md) | Konfiguriert WinRM-Listener, Authentifizierung und HTTPS-Bindung nach definierten Vorgaben. |
| `provisioning/Set-WindowsRegistryKey.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsRegistryKey.ps1) | [md](WindowsServer/provisioning/Set-WindowsRegistryKey.md) | Setzt Registry-Schluessel und -Werte nach definierten Haertungsvorgaben auf einem oder mehreren Servern. |
| `provisioning/Set-WindowsPowerManagement.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsPowerManagement.ps1) | [md](WindowsServer/provisioning/Set-WindowsPowerManagement.md) | Konfiguriert das Energiesparprofil auf Servern (Hochleistung, Ausgewogen) nach definierten Vorgaben. |
| `provisioning/Enable-WindowsLaps.ps1` | [ps1](WindowsServer/provisioning/Enable-WindowsLaps.ps1) | [md](WindowsServer/provisioning/Enable-WindowsLaps.md) | Aktiviert und konfiguriert LAPS (Local Administrator Password Solution) fuer Computerkonten. |
| `provisioning/Set-WindowsDefenderExclusions.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsDefenderExclusions.ps1) | [md](WindowsServer/provisioning/Set-WindowsDefenderExclusions.md) | Konfiguriert Defender-Ausnahmen (Pfade, Prozesse, Erweiterungen) nach definierten Vorgaben. |
| `provisioning/Add-WindowsDhcpReservation.ps1` | [ps1](WindowsServer/provisioning/Add-WindowsDhcpReservation.ps1) | [md](WindowsServer/provisioning/Add-WindowsDhcpReservation.md) | Legt eine DHCP-Reservierung nach MAC-Adresse und Scope an. |
| `provisioning/Add-WindowsDnsRecord.ps1` | [ps1](WindowsServer/provisioning/Add-WindowsDnsRecord.ps1) | [md](WindowsServer/provisioning/Add-WindowsDnsRecord.md) | Fuegt einen DNS-Record in einer vorhandenen Zone hinzu. |
| `provisioning/Enable-WindowsBackup.ps1` | [ps1](WindowsServer/provisioning/Enable-WindowsBackup.ps1) | [md](WindowsServer/provisioning/Enable-WindowsBackup.md) | Aktiviert Windows Server Backup mit Ziel, Zeitplan und Einschlussregeln. |
| `provisioning/New-WindowsDhcpScope.ps1` | [ps1](WindowsServer/provisioning/New-WindowsDhcpScope.ps1) | [md](WindowsServer/provisioning/New-WindowsDhcpScope.md) | Legt einen DHCP-Scope mit Adressbereich, Optionen und Lease-Zeit an. |
| `provisioning/New-WindowsIisSite.ps1` | [ps1](WindowsServer/provisioning/New-WindowsIisSite.ps1) | [md](WindowsServer/provisioning/New-WindowsIisSite.md) | Legt eine IIS-Site mit Pfad, Binding und Anwendungspool an. |
| `provisioning/New-WindowsLocalUser.ps1` | [ps1](WindowsServer/provisioning/New-WindowsLocalUser.ps1) | [md](WindowsServer/provisioning/New-WindowsLocalUser.md) | Legt einen lokalen Benutzer nach definierten Vorgaben an. |
| `provisioning/Set-WindowsDnsForwarder.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsDnsForwarder.ps1) | [md](WindowsServer/provisioning/Set-WindowsDnsForwarder.md) | Konfiguriert DNS-Forwarder und optional Root-Hints nach Vorgabe. |
| `provisioning/Set-WindowsEventForwarding.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsEventForwarding.ps1) | [md](WindowsServer/provisioning/Set-WindowsEventForwarding.md) | Konfiguriert Windows Event Forwarding mit Sammler, Quelle und Abonnement. |
| `provisioning/Set-WindowsIisBinding.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsIisBinding.ps1) | [md](WindowsServer/provisioning/Set-WindowsIisBinding.md) | Setzt oder aktualisiert IIS-Bindings inklusive Zertifikatszuordnung. |
| `provisioning/Set-WindowsSmbSigning.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsSmbSigning.ps1) | [md](WindowsServer/provisioning/Set-WindowsSmbSigning.md) | Konfiguriert SMB-Signing nach Sicherheitsbaseline. |
| `provisioning/Set-WindowsTlsConfiguration.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsTlsConfiguration.ps1) | [md](WindowsServer/provisioning/Set-WindowsTlsConfiguration.md) | Konfiguriert TLS-Versionen, Cipher Suites und SCHANNEL-Einstellungen. |
| `provisioning/Set-WindowsWsusConfiguration.ps1` | [ps1](WindowsServer/provisioning/Set-WindowsWsusConfiguration.ps1) | [md](WindowsServer/provisioning/Set-WindowsWsusConfiguration.md) | Konfiguriert WSUS-Produkte, Klassifizierungen, Synchronisation und Zielgruppen. |

#### [`maintenance/`](WindowsServer/maintenance/README.md)

Diese Skripte decken Wartung, Deaktivierung und Rueckbau auf Windows Servern ab. Sie bereinigen Protokolle und Datentraeger, entfernen Regeln, Zertifikate, Tasks, Rollen oder Gruppen und starten Dienste bei Bedarf kontrolliert.

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| `maintenance/Clear-WindowsEventLogsArchive.ps1` | [ps1](WindowsServer/maintenance/Clear-WindowsEventLogsArchive.ps1) | [md](WindowsServer/maintenance/Clear-WindowsEventLogsArchive.md) | Bereinigt Windows Event Logs Archive nach definierten Regeln. |
| `maintenance/Disable-WindowsFeatureSet.ps1` | [ps1](WindowsServer/maintenance/Disable-WindowsFeatureSet.ps1) | [md](WindowsServer/maintenance/Disable-WindowsFeatureSet.md) | Deaktiviert Windows Feature Set kontrolliert nach Vorgabe. |
| `maintenance/Disable-WindowsService.ps1` | [ps1](WindowsServer/maintenance/Disable-WindowsService.ps1) | [md](WindowsServer/maintenance/Disable-WindowsService.md) | Deaktiviert Windows Service kontrolliert nach Vorgabe. |
| `maintenance/Invoke-WindowsDiskCleanup.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsDiskCleanup.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsDiskCleanup.md) | Fuehrt Windows Disk Cleanup als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Invoke-WindowsServerMaintenance.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsServerMaintenance.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsServerMaintenance.md) | Fuehrt Windows Server Maintenance als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Invoke-WindowsUpdateMaintenance.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsUpdateMaintenance.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsUpdateMaintenance.md) | Fuehrt Windows Update Maintenance als gebuendelte Betriebsaufgabe aus. |
| `maintenance/Remove-WindowsCertificateBinding.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsCertificateBinding.ps1) | [md](WindowsServer/maintenance/Remove-WindowsCertificateBinding.md) | Entfernt Windows Certificate Binding kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsDriveLetter.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsDriveLetter.ps1) | [md](WindowsServer/maintenance/Remove-WindowsDriveLetter.md) | Entfernt Windows Drive Letter kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsEventSubscription.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsEventSubscription.ps1) | [md](WindowsServer/maintenance/Remove-WindowsEventSubscription.md) | Entfernt Windows Event Subscription kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsFirewallRule.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsFirewallRule.ps1) | [md](WindowsServer/maintenance/Remove-WindowsFirewallRule.md) | Entfernt Windows Firewall Rule kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsLocalAdminGroup.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsLocalAdminGroup.ps1) | [md](WindowsServer/maintenance/Remove-WindowsLocalAdminGroup.md) | Entfernt Windows Local Admin Group kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsLocalGroupMember.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsLocalGroupMember.ps1) | [md](WindowsServer/maintenance/Remove-WindowsLocalGroupMember.md) | Entfernt Windows Local Group Member kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsScheduledTask.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsScheduledTask.ps1) | [md](WindowsServer/maintenance/Remove-WindowsScheduledTask.md) | Entfernt Windows Scheduled Task kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Remove-WindowsServerCertificate.ps1` | [ps1](WindowsServer/maintenance/Remove-WindowsServerCertificate.ps1) | [md](WindowsServer/maintenance/Remove-WindowsServerCertificate.md) | Entfernt Windows Server Certificate kontrolliert nach Freigabe oder Rueckbauplan. |
| `maintenance/Restart-WindowsServiceIfStopped.ps1` | [ps1](WindowsServer/maintenance/Restart-WindowsServiceIfStopped.ps1) | [md](WindowsServer/maintenance/Restart-WindowsServiceIfStopped.md) | Startet Windows Service If Stopped kontrolliert neu. |
| `maintenance/Uninstall-WindowsServerRole.ps1` | [ps1](WindowsServer/maintenance/Uninstall-WindowsServerRole.ps1) | [md](WindowsServer/maintenance/Uninstall-WindowsServerRole.md) | Deinstalliert Windows Server Role nach Rueckbauplan. |
| `maintenance/Invoke-WindowsDefenderScan.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsDefenderScan.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsDefenderScan.md) | Loest einen Windows-Defender-Scan (Quick, Full oder Custom) auf einem oder mehreren Servern aus. |
| `maintenance/Repair-WindowsImage.ps1` | [ps1](WindowsServer/maintenance/Repair-WindowsImage.ps1) | [md](WindowsServer/maintenance/Repair-WindowsImage.md) | Fuehrt DISM- und SFC-Pruefungen aus und repariert das Windows-Systemimage bei Fehlern. |
| `maintenance/Clear-WindowsUpdateCache.ps1` | [ps1](WindowsServer/maintenance/Clear-WindowsUpdateCache.ps1) | [md](WindowsServer/maintenance/Clear-WindowsUpdateCache.md) | Bereinigt den Windows-Update-Cache (SoftwareDistribution) nach definierten Regeln. |
| `maintenance/Reset-WindowsNetworkStack.ps1` | [ps1](WindowsServer/maintenance/Reset-WindowsNetworkStack.ps1) | [md](WindowsServer/maintenance/Reset-WindowsNetworkStack.md) | Setzt den Windows-Netzwerk-Stack (Winsock, TCP/IP) bei Konfigurationsfehlern oder Korruption zurueck. |
| `maintenance/Clear-WindowsTempProfiles.ps1` | [ps1](WindowsServer/maintenance/Clear-WindowsTempProfiles.ps1) | [md](WindowsServer/maintenance/Clear-WindowsTempProfiles.md) | Bereinigt temporaere oder verwaiste Benutzerprofile nach Alter und Freigabe. |
| `maintenance/Invoke-WindowsBackup.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsBackup.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsBackup.md) | Startet eine definierte Windows-Server-Sicherung und protokolliert das Ergebnis. |
| `maintenance/Invoke-WindowsCertificateAuthorityBackup.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsCertificateAuthorityBackup.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsCertificateAuthorityBackup.md) | Sichert CA-Datenbank, Konfiguration und relevante Zertifizierungsstelleninformationen. |
| `maintenance/Invoke-WindowsWsusCleanup.ps1` | [ps1](WindowsServer/maintenance/Invoke-WindowsWsusCleanup.ps1) | [md](WindowsServer/maintenance/Invoke-WindowsWsusCleanup.md) | Bereinigt WSUS-Updates, Computerobjekte und nicht mehr benoetigte Dateien. |
| `maintenance/Repair-WindowsUpdateClient.ps1` | [ps1](WindowsServer/maintenance/Repair-WindowsUpdateClient.ps1) | [md](WindowsServer/maintenance/Repair-WindowsUpdateClient.md) | Repariert Windows-Update-Komponenten und startet relevante Dienste neu. |
| `maintenance/Restart-WindowsDnsService.ps1` | [ps1](WindowsServer/maintenance/Restart-WindowsDnsService.ps1) | [md](WindowsServer/maintenance/Restart-WindowsDnsService.md) | Startet den DNS-Dienst kontrolliert neu und prueft den Dienststatus. |
| `maintenance/Restart-WindowsIisAppPool.ps1` | [ps1](WindowsServer/maintenance/Restart-WindowsIisAppPool.ps1) | [md](WindowsServer/maintenance/Restart-WindowsIisAppPool.md) | Startet einen IIS-Anwendungspool kontrolliert neu. |

### docs

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| _Keine PowerShell-Skripte vorhanden._ | - | - | Uebergeordnete Dokumentation und Betriebsentscheidungen. |

### examples

| Skript | ps1 | md | Kurzbeschreibung |
|---|---|---|---|
| _Keine PowerShell-Skripte vorhanden._ | - | - | Beispielaufrufe, Musterparameter und Demo-Szenarien. |

## Grundregeln

- Dokumentations- und Audit-Skripte sollen standardmaessig keine Aenderungen am Zielsystem vornehmen.
- Provisioning- und Maintenance-Skripte sollen ihre Seiteneffekte klar dokumentieren.
- Gemeinsame Logik gehoert nach `Common/`, nicht mehrfach in einzelne Rollenskripte.
- Keine Passwoerter, Tokens oder kundenspezifischen Geheimnisse im Repository ablegen.

