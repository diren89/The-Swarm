# Learnings

Erfahrungen aus realen Aufgaben, allgemein formuliert, neueste oben. Hier stehen nur die Regeln der Einträge mit Status `neu`: noch nicht im Manifest, weniger gesichert als eine Regel dort. Was dahinter steckt (Kontext, Beobachtung), steht unter derselben Nummer in [learnings/beobachtungen.md](learnings/beobachtungen.md), Abgeschlossenes im [Archiv](learnings/archiv.md); beide nur bei Bedarf lesen. Format, Fristen und Pflege: [CONTRIBUTING.md](CONTRIBUTING.md).

`Beobachtungen` zählt unabhängige Beobachtungen. Eine Regel entsteht erst bei zwei (MANIFEST §9).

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
- **Regel:** Messaufgaben für Orchestrierungs-Maßnahmen so groß wählen und so beauftragen, dass der gemessene Ablauf sicher eintritt (Stufe im Auftrag nennen). Erst prüfen, ob die Basis den Mechanismus überhaupt auslöst.
- **Beobachtungen:** 1
- **Status:** neu

### L-078 · Kostenregeln an Gesamtkosten messen
- **Regel:** Kostenmaßnahmen an den Gesamtkosten je Aufgabe bewerten, nicht am Anteil einer Rolle. Vorher an echten Läufen prüfen, ob die Maßnahme den teuren Teil überhaupt trifft (Zahl der Aufrufe des großen Modells, Kontext je Aufruf).
- **Widerspruch:** Der Anstieg der Gesamtkosten in der Messung lag innerhalb der Streuung zwischen zwei gleichen Läufen, war aber in beiden Messungen gleichgerichtet.
- **Beobachtungen:** 1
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

---

## 2026-11-26 · Skill-Praxis und Regelwerk-Release

### L-072 · Kein git stash bei Parallel-Agents
- **Regel:** Im geteilten Arbeitsbaum stash, checkout und restore im Brief verbieten und, wo möglich, in den Rechten sperren.
- **Beobachtungen:** 1
- **Status:** neu

### L-071 · Kein Platzhalter im Skriptpfad einer Shell-Freigabe
- **Regel:** Shell-Freigaben für Skripte nur mit festem Pfad außerhalb der beschreibbaren Bereiche; maschinell prüfen.
- **Beobachtungen:** 1
- **Status:** neu

### L-070 · Verweis-Verdichtung prüft alle Verteilungswege
- **Regel:** Vor dem Ersetzen durch einen Verweis prüfen, ob jeder Verteilungsweg das Verweisziel mitliefert; sonst Inhalt behalten.
- **Beobachtungen:** 1
- **Status:** neu

### L-069 · Fail-closed-Gates verschlucken Fehler in Pipelines
- **Regel:** Bei fail-closed jede Abfrage einzeln auf ihren Exitcode prüfen, erwartete Sonderfälle (z. B. kein Repo) eng von echten Fehlern trennen und Ausfälle per Wrapper simuliert testen.
- **Auslöser:** Prüfskripte oder Hooks, die blockieren sollen, wenn sie nicht prüfen können.
- **Beobachtungen:** 1
- **Status:** neu

### L-068 · Plattform-Merge setzt den Profilnamen als Autor
- **Regel:** Autorenregeln gelten auch für Plattform-Merges: Profilnamen vorher anpassen oder lokal mergen und pushen.
- **Beobachtungen:** 1
- **Status:** neu

### L-066 · Verwaiste Lock-Datei im Arbeitsordner
- **Regel:** Statusskripte für Agent-Skills, die eine Lock-Datei (gepinnte Skill-Stände) lesen, nur im Projektordner starten oder die Lock-Datei ausdrücklich angeben; verwaiste Locks im Benutzerordner entfernen. Lock-Format und -Version vor dem Hash-Vergleich prüfen.
- **Beobachtungen:** 1
- **Status:** neu

### L-065 · Installer fremder Pakete: pinnen, Hooks auslassen
- **Regel:** Fremde Installer lesen statt ausführen; auf festen Commit pinnen, Abhängigkeiten ohne Install-Skripte aus der Lock-Datei installieren, Hooks und Auto-Update nicht einrichten, Nachladewege (`npx`, Releases) meiden und die Wirkung an einem Wegwerfprojekt belegen.
- **Auslöser:** Aufnahme von Skills, die ein Plugin außerhalb des Skill-Ordners brauchen.
- **Beobachtungen:** 1
- **Status:** neu

### L-064 · Upstream-Umbau statt Update
- **Regel:** Vor jedem Skill-Update Struktur, Dateizahl und Frontmatter (Hooks, Laufzeit, Abhängigkeiten) alt gegen neu vergleichen, nicht nur die Update-Meldung lesen; ein Umbau gilt als Neuaufnahme.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-11-23 · Token- und Kontextverbrauch einer Agent-Hierarchie messen und senken

### L-046 · Kosten über mehrere Läufe vergleichen
- **Regel:** Optimierungen mit einem Messwerkzeug und mindestens zwei Läufen je Konfiguration bewerten. Neben den Gesamtkosten Kosten je Aufruf und Kontext getrennt ausweisen, und die Qualität mit denselben Prüfungen an allen Läufen messen. Einzelläufe nicht als Beleg werten.
- **Beobachtungen:** 2
- **Status:** neu

---

## 2026-11-23 · Rechte eines Daten-Subagents härten

### L-040 · Erlaubte Befehlsmuster decken mehr als gedacht
- **Regel:** Schreibende und löschende Shell-Befehle nicht als Muster erlauben, sondern über ein eigenes Skript, das jeden Pfad selbst prüft (aufgelöst, kein Symlink, innerhalb des Arbeitsordners). Umleitungen (`>`, `<`) und Backticks ausdrücklich sperren. Die Auslegung der Muster live belegen (L-039), nicht annehmen.
- **Beobachtungen:** 2
- **Status:** neu
