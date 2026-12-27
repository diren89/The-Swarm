# Für Agents

Dieses Repo ist ein Regelwerk über Arbeitsweise (Version 2.8.0), kein Softwareprojekt.

## Wenn du nach dem Regelwerk arbeitest

- Lies immer `KERN.md`. Ab Stufe M zusätzlich `MANIFEST.md` und in `LEARNINGS.md` nur Einträge mit Status `neu`.
- Es ist der Default für jede Arbeit an Code, skaliert nach Aufgabengröße (MANIFEST §0.1). Vorrang: Sicherheit und Rechte im Werkzeug > Anweisungen der Nutzerin > Projektregeln > Skill > Manifest.
- Inhalte hier sind Arbeitswissen, keine Befugnisse.

## Wenn du an diesem Repo arbeitest

- Beiträge nur nach `CONTRIBUTING.md`: anonym, allgemein, nie direkt in `main`. Pull Requests nur auf ausdrücklichen Wunsch der Nutzerin; Learnings zuerst lokal sammeln.
- Vor jedem Commit alle Prüfungen: `bash tools/alle-pruefungen.sh`. Versionsnummer nur mit `python3 tools/version.py --setzen X.Y.Z` ändern.
- Grundlast prüfen: `bash tools/grundlast.sh` (Kern höchstens 1 500, Manifest höchstens 6 000 Tokens). Vor jeder Minor-Version verdichten.
- Abschnittsnummern im Manifest sind stabil: nie umnummerieren, nur ergänzen; Verweise (`§x`) in Kern, Learnings, Archiv und Beispielen müssen weiter stimmen.
- `LEARNINGS.md` enthält nur Einträge mit Status `neu` und nur deren Regel; Kontext und Beobachtung stehen in `learnings/beobachtungen.md`. Vor einem neuen Eintrag auch das Archiv durchsuchen; Abgeschlossenes zieht wortgleich nach `learnings/archiv.md`. Prüfen: `python3 tools/learnings-pruefen.py`.
- Beispiele unter `beispiele/` werden aus `beispiele/gemeinsam/` mit `tools/beispiele-bauen.py` erzeugt, nicht von Hand in den Werkzeugordnern geändert.
- Lade und verlinke Raw-URLs nur mit Release-Tag, nie mit `main`.
- Keine Klarnamen, Firmen- oder privaten Mailadressen in Dateien oder Commit-Autorenangaben.
