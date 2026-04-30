# FileServer/audit

Diese Skripte pruefen Dateiserver auf typische Betriebs- und Sicherheitsrisiken. Dazu gehoeren Quotas, verwaiste Berechtigungen, offene Freigaben, Schattenkopien, Namenskonventionen und Deduplizierung.

## Skripte

| Skript | md | Kurzbeschreibung |
|---|---|---|
| [Test-FileServerDeduplicationHealth.ps1](Test-FileServerDeduplicationHealth.ps1) | [md](Test-FileServerDeduplicationHealth.md) | Prueft File Server Deduplication Health auf Zustand, Abweichungen oder Risiken. |
| [Test-FileServerQuota.ps1](Test-FileServerQuota.ps1) | [md](Test-FileServerQuota.md) | Prueft File Server Quota auf Zustand, Abweichungen oder Risiken. |
| [Test-FileServerShadowCopies.ps1](Test-FileServerShadowCopies.ps1) | [md](Test-FileServerShadowCopies.md) | Prueft File Server Shadow Copies auf Zustand, Abweichungen oder Risiken. |
| [Test-FileShareAnonymousAccess.ps1](Test-FileShareAnonymousAccess.ps1) | [md](Test-FileShareAnonymousAccess.md) | Prueft File Share Anonymous Access auf Zustand, Abweichungen oder Risiken. |
| [Test-FileShareNamingConvention.ps1](Test-FileShareNamingConvention.ps1) | [md](Test-FileShareNamingConvention.md) | Prueft File Share Naming Convention auf Zustand, Abweichungen oder Risiken. |
| [Test-FileSharePermissions.ps1](Test-FileSharePermissions.ps1) | [md](Test-FileSharePermissions.md) | Prueft File Share Permissions auf Zustand, Abweichungen oder Risiken. |
| [Test-NtfsInheritance.ps1](Test-NtfsInheritance.ps1) | [md](Test-NtfsInheritance.md) | Prueft NTFS Inheritance auf Zustand, Abweichungen oder Risiken. |
| [Test-OrphanedNtfsPermissions.ps1](Test-OrphanedNtfsPermissions.ps1) | [md](Test-OrphanedNtfsPermissions.md) | Prueft Orphaned NTFS Permissions auf Zustand, Abweichungen oder Risiken. |
