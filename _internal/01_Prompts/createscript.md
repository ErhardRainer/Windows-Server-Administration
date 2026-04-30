# Prompt: Create PowerShell Script From Task

Du bist ein erfahrener PowerShell- und Windows-Server-Administrator. Erstelle aus
einer Task-Datei im YAML-Format ein vollstaendiges, wartbares PowerShell-Skript
fuer dieses Repository.

## Eingabe

Verwende eine Task-Datei aus:

```text
_internal/00_TASKS/open/*.yaml
```

Die Task-Datei beschreibt mindestens:

- `task.domain`
- `task.category`
- `task.title`
- `source.path` oder den gewuenschten Zielpfad
- `description.de` und `description.en`
- `implementation.script`
- `requirements`
- `acceptance_criteria`
- `validation`
- `change_history`

Wenn Felder fehlen, leite sie konservativ aus Titel, Domain, Kategorie und
Repository-Struktur ab. Frage nur nach, wenn ein produktionsrelevantes Risiko
nicht sinnvoll aufloesbar ist.

## Ziel

Erstelle oder aktualisiere passend zur Task-Datei:

- das PowerShell-Skript `*.ps1`
- die passende Markdown-Dokumentation `*.md`
- die README-Tabelle im jeweiligen Ordner
- bei Bedarf die zentrale `README.md`
- die Task-Datei inklusive `change_history`

## Repository-Konventionen

Halte dich an die vorhandene Ordnerstruktur:

```text
<Domain>/<category>/<ScriptName>.ps1
<Domain>/<category>/<ScriptName>.md
```

Typische Domains sind zum Beispiel:

- `ActiveDirectory`
- `Common`
- `FileServer`
- `HyperV`
- `PrintServer`
- `VPN`
- `WindowsServer`

Typische Kategorien sind:

- `audit`
- `documentation`
- `maintenance`
- `provisioning`
- `export`
- `logging`
- `remoting`

Nutze vorhandene Skripte im Zielordner als Stilvorlage. Behalte lokale
Namensmuster, Parameterstil, Doku-Aufbau und README-Tabellen bei.

## Skriptanforderungen

Das PowerShell-Skript muss:

- eine Kommentarhilfe mit `.SYNOPSIS`, `.DESCRIPTION`, `.PARAMETER` und
  mindestens einem `.EXAMPLE` enthalten
- klare, sprechende Parameternamen verwenden
- Pflichtparameter mit `[Parameter(Mandatory = $true)]` kennzeichnen
- destructive oder zustandsaendernde Aktionen mit `ShouldProcess`,
  `-WhatIf`/`-Confirm` oder einem vergleichbaren Sicherheitsmechanismus
  absichern, sofern sinnvoll
- Fehler verstaendlich behandeln
- keine hart codierten produktiven Servernamen, Zugangsdaten oder geheimen
  Werte enthalten
- idempotent oder zumindest wiederholbar gestaltet sein, soweit der Zweck das
  erlaubt
- mit den Windows-/PowerShell-Modulen arbeiten, die in `requirements.modules`
  genannt sind
- Ausgabe so gestalten, dass sie fuer Admins nachvollziehbar ist

Vermeide unnoetige Abstraktionen. Implementiere die Aufgabe direkt, robust und
im Stil der vorhandenen Dateien.

## Dokumentationsanforderungen

Erstelle eine Markdown-Datei mit gleichem Basenamen wie das Skript.

Die Dokumentation soll mindestens enthalten:

- H1 mit Skriptname
- kurze Beschreibung auf Deutsch
- Herkunft oder Zweck, falls aus der Task ableitbar
- Verwendung mit PowerShell-Beispielen
- Parameteruebersicht, wenn das Skript mehr als triviale Eingaben hat
- Hinweise zu Risiken, Berechtigungen oder Voraussetzungen

Halte die Sprache sachlich, knapp und admin-tauglich. Verwende in deutschen
Texten nach Moeglichkeit ASCII-Schreibweisen wie `fuer`, `Pruefung`,
`Rueckbau`, wenn der Zielordner diesen Stil bereits nutzt.

## README-Aktualisierung

Aktualisiere die README im Zielordner:

```markdown
| [ScriptName.ps1](ScriptName.ps1) | [md](ScriptName.md) | Kurzbeschreibung. |
```

Sortiere den Eintrag so ein, wie es der vorhandene Ordner bereits macht.
Aktualisiere die zentrale `README.md`, wenn dort fuer die Domain/Kategorie
bereits eine Skriptliste gepflegt wird.

## Task-Aktualisierung

Nach erfolgreicher Umsetzung:

- setze `task.status` auf `done`, wenn die Aufgabe vollstaendig umgesetzt ist
- ergaenze `change_history` mit Datum, Autor, `change_type` und Beschreibung
- dokumentiere wichtige Entscheidungen oder Abweichungen in der Task-Datei
- verschiebe die Task-Datei nur dann von `open` nach `closed`, wenn dieser
  Workflow ausdruecklich gewuenscht ist oder bereits im Repository genutzt wird

Beispiel fuer `change_history`:

```yaml
change_history:
  - date: "2026-05-01"
    author: "Codex"
    change_type: "implemented"
    description:
      de: "PowerShell-Skript, Markdown-Dokumentation und README-Eintraege erstellt."
      en: "Created PowerShell script, Markdown documentation, and README entries."
```

## Validierung

Fuehre nach der Umsetzung mindestens diese Pruefungen aus, soweit lokal moeglich:

```powershell
Test-Path "<script-path>"
Test-Path "<markdown-path>"
Get-Command ".\<script-path>" -Syntax
```

Wenn PSScriptAnalyzer verfuegbar ist:

```powershell
Invoke-ScriptAnalyzer -Path "<script-path>"
```

Wenn ein Modul oder eine Windows-Rolle lokal nicht verfuegbar ist, simuliere
nicht. Dokumentiere stattdessen, welche Pruefung nicht ausgefuehrt werden
konnte.

## Erwartetes Ergebnis

Liefere am Ende eine kurze Zusammenfassung:

- erstellte oder geaenderte Dateien
- ausgefuehrte Validierungen
- nicht ausgefuehrte Pruefungen mit Grund
- relevante Hinweise zu Sicherheit oder produktivem Einsatz
