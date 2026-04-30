# Backup-HyperVVirtualMachine.ps1

Exportiert Hyper-V-VMs in ein temporaeres Verzeichnis und kopiert die Exporte anschliessend in ein Backup-Ziel.

## Herkunft

Migriert aus `powershell_HyperV/HyperV_Sichern.ps1` und an das Namensschema dieses Repositories angepasst.

## Verwendung

```powershell
.\Backup-HyperVVirtualMachine.ps1 -BackupPath "\\server\Backup\HyperV" -TmpExport "D:\TempBackup" -ExportType 1
```

## Exporttypen

| Wert | Bedeutung |
|---|---|
| `1` | Live-Export. |
| `2` | Laufende VMs ueberspringen. |
| `3` | VM herunterfahren, exportieren und wieder starten. |

## Hinweise

Das Skript prueft die Groesse von temporaerem Export und Zielkopie, bevor der temporaere Export geloescht wird.
