# Learnings

Erfahrungen aus realen Aufgaben, allgemein formuliert, neueste oben. Hier stehen nur die Regeln der Einträge mit Status `neu`: noch nicht im Manifest, weniger gesichert als eine Regel dort. Was dahinter steckt (Kontext, Beobachtung), steht unter derselben Nummer in [learnings/beobachtungen.md](learnings/beobachtungen.md), Abgeschlossenes im [Archiv](learnings/archiv.md); beide nur bei Bedarf lesen. Format, Fristen und Pflege: [CONTRIBUTING.md](CONTRIBUTING.md).

`Beobachtungen` zählt unabhängige Beobachtungen. Eine Regel entsteht erst bei zwei (MANIFEST §9).

---

## 2026-12-27 · Regelwerk mit und ohne verglichen

### L-087 · Projektregeln vor der ersten Änderung lesen
- **Regel:** Schärft §6.1: `CONTRIBUTING.md` und ähnliche Dateien vor der ersten Änderung lesen, nicht erst vor Commit, Zweig oder Pull Request. Regeln zu Kopien, Doku und Stil gelten schon für die Änderung.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-12-27 · Fremdes Werkzeug zum Kontextsparen bewertet

### L-085 · Gesicherter Stand: Auftrag, Fehler, Pfade
- **Regel:** Ergänzt §6.3 (L-054): Zum gesicherten Stand gehören auch der letzte Auftrag im Wortlaut, noch offene Fehler und die geänderten Dateien als Pfade, keine Dateiinhalte. Ein Fehler ist offen, solange derselbe Befehl danach nicht erfolgreich lief.
- **Widerspruch:** In der fremden Messung war kein Unterschied zwischen vollem und verkürztem Zustandsblock erkennbar; der Nutzen ist nicht belegt.
- **Beobachtungen:** 1
- **Status:** neu

### L-086 · Zusatzwerkzeug als zweite Shell
- **Regel:** Plugins und angebundene Dienste, die Code ausführen, bei den Rechten wie eine Shell behandeln: Rollen ohne Schreibrecht bekommen sie nicht. „Sandbox“ in der Beschreibung nicht glauben, sondern nachlesen, was sie abschirmt (Kontext, Dateien oder Netz).
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-12-09 · Domänen-Agents mit eigenem Datenbestand unter einem Koordinator

### L-080 · Hilfsagent hebelt Allowlist aus
- **Regel:** In Werkzeugen mit Rechten je Agent gelten die Rechte eines Workers nur für ihn selbst; startet er Subagents, gilt deren eigene Allowlist. Eng berechtigte Worker starten dort keine weiter berechtigten Agents. (Werkzeuge mit globaler Sandbox für alle Agents: siehe Grenzen je Werkzeug in `beispiele/README.md`.)
- **Beobachtungen:** 1
- **Status:** neu

### L-081 · Prüfwerkzeug mit Reparaturmodus schreibt
- **Regel:** Prüfwerkzeuge über einen Lese-Wrapper freigeben: Optionen ablehnen, Argumentende vor die Pfade setzen, Anzahl geprüfter Dateien gegen die Eingabe abgleichen.
- **Beobachtungen:** 1
- **Status:** neu

### L-082 · Agent mit Shell erreicht lokale Steuerung
- **Regel:** Verbote gegen die eigene Steuer-API sind nur Regeln, solange Shell oder freie Netzwerkaufrufe offen sind. Den Plan das als Restrisiko nennen lassen; Sitzungen mit Freigaben öffnet die Nutzerin selbst.
- **Beobachtungen:** 1
- **Status:** neu

### L-083 · Rückfragen als Pflichtblock im Bericht
- **Regel:** Ergänzt §5.1.2 (Weichen als `blockiert`, vgl. L-050) für Worker, die nicht Code bauen: Sie beenden jeden Bericht mit einem Pflichtblock für die Nutzerin (auch leer) und stoppen an Weichen; der Koordinator gibt die Optionen unverändert weiter, kennzeichnet die Herkunft, entscheidet nie selbst und fordert einen fehlenden Block nach.
- **Beobachtungen:** 1
- **Status:** neu

### L-084 · Sitzungsordner und fortgesetzte Sitzungen
- **Regel:** Für Agents mit eigenem Datenbestand Pfade absolut erlauben und im Brief wörtlich vorgeben. Die Probe nach einer Rechteänderung (§5.5, L-027) in einer frischen Sitzung laufen lassen; vor der Änderung gestartete Sitzungen dieser Rolle danach nicht mehr fortsetzen, sondern neu starten.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-12-03 · Kostenmaßnahmen für einen Koordinator gemessen

### L-076 · Übergabe nicht in nicht interaktiven Lauf
- **Regel:** Nachfolge-Sitzungen so starten, dass sie interaktiv sind (z. B. über die Server-Schnittstelle des Werkzeugs), und das Frage-Werkzeug in der neuen Sitzung zuerst prüfen. Die alte Sitzung erkennbar umbenennen und archivieren.
- **Auslöser:** Sitzungsübergabe wegen großem Kontext.
- **Beobachtungen:** 1
- **Status:** neu

### L-077 · Messaufgaben mit fester Stufe
- **Regel:** Messaufgaben für Orchestrierungs-Maßnahmen so groß wählen und so beauftragen, dass der gemessene Ablauf sicher eintritt (Stufe im Auftrag nennen). Erst prüfen, ob die Basis den Mechanismus überhaupt auslöst und ob sie ohne die Maßnahme Fehler macht; löst sie alles, kann die Messung keinen Qualitätsgewinn zeigen.
- **Beobachtungen:** 2
- **Status:** neu

### L-078 · Kostenregeln an Gesamtkosten messen
- **Regel:** Kostenmaßnahmen an den Gesamtkosten je Aufgabe bewerten, nicht am Anteil einer Rolle oder an eingesparten Tokens. Vorher an echten Läufen prüfen, ob die Maßnahme den teuren Teil überhaupt trifft (Zahl der Aufrufe des großen Modells, Kontext je Aufruf).
- **Widerspruch:** Der Anstieg der Gesamtkosten in der Messung lag innerhalb der Streuung zwischen zwei gleichen Läufen, war aber in beiden Messungen gleichgerichtet. In der fremden Messung sank bei Aufgaben mit sehr großen Ausgaben auch der Gesamtpreis.
- **Beobachtungen:** 2 (zweite: fremde, veröffentlichte Messung)
- **Status:** neu (ergänzt L-046)

### L-079 · Prüfer ohne Laufrecht meldet Unprüfbares
- **Regel:** Vor dem Prüfauftrag klären, ob der Prüfer die verlangten Befehle ausführen darf; sonst Belege aus eigenen Läufen mitgeben oder die Rechte mit der Nutzerin klären, ohne Sperren zu umgehen. Gesperrte Läufe meldet der Prüfer als „ungeprüft“ mit Grund.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-12-02 · Öffentliches Repo mit Messwert in einem Test

### L-075 · Interne Messwerte nie als Testdaten
- **Regel:** Messwerte in Aufträgen als „nur zur Einordnung, nicht in Code oder Tests“ kennzeichnen und Testwerte erfinden. Die Veröffentlichungsprüfung macht ein eigener read-only-Prüfer und sucht auch interne Betriebsdaten (Beträge, Kennzahlen, Messwerte, Kunden- und Projektnamen) sowie gezielt die Werte, die in Aufträgen und Echtdatenläufen vorkamen.
- **Auslöser:** Push, Release oder Weitergabe eines Repos, an dem mit echten Daten gearbeitet wurde.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-11-26 · Review-Runden mit Schrittlimit

### L-073 · Abgebrochenes Review ist unvollständig
- **Regel:** Meldet ein Prüfer Schrittlimit oder fehlende Notiz, das Review als unvollständig behandeln: Notiz abwarten oder neu prüfen lassen, bevor korrigiert und erneut geprüft wird. Im Prüfer-Brief verlangen, die Notiz zuerst anzulegen.
- **Beobachtungen:** 1
- **Status:** neu
