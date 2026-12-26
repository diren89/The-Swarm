# Learnings

Erfahrungen aus realen Aufgaben, allgemein formuliert. Neueste Einträge oben. Hier stehen nur Einträge mit Status `neu`; Übernommenes, Verfallenes und Verworfenes liegt im [Archiv](learnings/archiv.md). Format und Regeln: [CONTRIBUTING.md](CONTRIBUTING.md).

Felder je Eintrag: **Kontext** (anonym) · **Beobachtung** · **Regel** · **Beobachtungen** (Anzahl unabhängiger Beobachtungen; fehlt die Angabe, gilt 1) · **Status**:
- `neu`: noch nicht im Manifest; bleibt hier.
- `übernommen §x`: als Regel im Manifest, wandert ins Archiv.
- `verfallen`: 30 Tage ohne zweite Beobachtung, wandert ins Archiv.
- `verworfen: <Grund>`: widerlegt, wandert ins Archiv.

Eine Regel entsteht erst bei zwei unabhängigen Beobachtungen (MANIFEST §9).

---

## 2026-12-09 · Domänen-Agents mit eigenem Datenbestand unter einem Koordinator

Kontext: Ein Koordinator sollte Agents steuern, die in einem persönlichen Notizbestand (Markdown-Wissensspeicher) arbeiten, und deren Rückfragen an die Nutzerin weitergeben. Vor der Umsetzung liefen Proben mit einem Probe-Agent auf Testbeständen, danach echte Läufe des neuen Agents und zwei unabhängige Reviews.

### L-080 · Hilfsagent hebelt Allowlist aus
- **Beobachtung:** Ein eng berechtigter Worker durfte einen Such-Agent starten. Der Such-Agent lief mit seinen eigenen, weiteren Rechten (Web, fremde Ordner, Rückfragen), nicht mit einer Teilmenge der Rechte des Workers.
- **Regel:** In Werkzeugen mit Rechten je Agent gelten die Rechte eines Workers nur für ihn selbst; startet er Subagents, gilt deren eigene Allowlist. Eng berechtigte Worker starten dort keine weiter berechtigten Agents. (Werkzeuge mit globaler Sandbox für alle Agents: siehe Grenzen je Werkzeug in `beispiele/README.md`.)
- **Beobachtungen:** 1
- **Status:** neu

### L-081 · Prüfwerkzeug mit Reparaturmodus schreibt
- **Beobachtung:** Ein Prüfskript mit Reparaturoption änderte Dateien direkt. Ein Shell-Recht auf „Prüfskript mit beliebigen Argumenten“ umging damit das Schreibverbot des Agents. Ein Dateiname, der wie eine Option aussah, ließ die Prüfung zudem leer und mit Erfolg enden.
- **Regel:** Prüfwerkzeuge über einen Lese-Wrapper freigeben: Optionen ablehnen, Argumentende vor die Pfade setzen, Anzahl geprüfter Dateien gegen die Eingabe abgleichen.
- **Beobachtungen:** 1
- **Status:** neu

### L-082 · Agent mit Shell erreicht lokale Steuerung
- **Beobachtung:** Ein Koordinator mit Shell und Code-Ausführung (HTTP-Client) hätte die lokale Steuer-API des Agent-Werkzeugs erreichen können: Sitzungen mit eigenen Rechten anlegen, Freigaben anderer Sitzungen beantworten. Eine Sperre einzelner Befehle wäre leicht zu umgehen gewesen.
- **Regel:** Verbote gegen die eigene Steuer-API sind nur Regeln, solange Shell oder freie Netzwerkaufrufe offen sind. Den Plan das als Restrisiko nennen lassen; Sitzungen mit Freigaben öffnet die Nutzerin selbst.
- **Beobachtungen:** 1
- **Status:** neu

### L-083 · Rückfragen als Pflichtblock im Bericht
- **Beobachtung:** Ein Worker ohne Frage-Werkzeug meldete Weichen, Freigaben und Warnungen in einem festen Block am Ende jedes Berichts (Art, Dringlichkeit, Text, Optionen, Bezug) und stoppte an der Weiche. Der Koordinator gab sie unverändert per Auswahl-Dialog weiter und setzte genau diese Sitzung mit der Antwort fort. Der Worker verweigerte dabei zweimal einen riskanten Prüfschritt und fragte nach.
- **Regel:** Ergänzt §5.1.2 (Weichen als `blockiert`, vgl. L-050) für Worker, die nicht Code bauen: Sie beenden jeden Bericht mit einem Pflichtblock für die Nutzerin (auch leer) und stoppen an Weichen; der Koordinator gibt die Optionen unverändert weiter, kennzeichnet die Herkunft, entscheidet nie selbst und fordert einen fehlenden Block nach.
- **Beobachtungen:** 1
- **Status:** neu

### L-084 · Sitzungsordner und fortgesetzte Sitzungen
- **Beobachtung:** Ein Subagent lief im Ordner des Koordinators, nicht im Datenbestand; nur absolute Pfadregeln plus Freigabe des externen Ordners wirkten. Ein kleines Modell kürzte einen Pfad mit Leerzeichen. Eine fortgesetzte Subagent-Sitzung behielt nach einer Rechteänderung ihren alten Werkzeugsatz.
- **Regel:** Für Agents mit eigenem Datenbestand Pfade absolut erlauben und im Brief wörtlich vorgeben. Die Probe nach einer Rechteänderung (§5.5, L-027) in einer frischen Sitzung laufen lassen; vor der Änderung gestartete Sitzungen dieser Rolle danach nicht mehr fortsetzen, sondern neu starten.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-12-03 · Kostenmaßnahmen für einen Koordinator gemessen

Kontext: Ein Koordinator auf einem großen Modell übergab eine zu groß gewordene Sitzung an eine neue und maß danach Maßnahmen gegen seine eigenen Kosten. Dafür liefen drei feste Aufgaben (Doku-Release, Feature mit Tests, Review eines fremden Repos) mit versteckter Abnahme bzw. Lösungsschlüssel je zweimal vor und nach jeder Maßnahme.

### L-076 · Übergabe nicht in nicht interaktiven Lauf
- **Beobachtung:** Der Koordinator startete die Nachfolge-Sitzung über den Kommandozeilen-Lauf des Werkzeugs im Hintergrund. In diesem Modus war das Frage-Werkzeug gesperrt; Freigaben per Dialog scheiterten, die Sitzung konnte nur im Fließtext fragen. Über die Schnittstelle des laufenden Servers gestartete Sitzungen fragten normal.
- **Regel:** Nachfolge-Sitzungen so starten, dass sie interaktiv sind (z. B. über die Server-Schnittstelle des Werkzeugs), und das Frage-Werkzeug in der neuen Sitzung zuerst prüfen. Die alte Sitzung erkennbar umbenennen und archivieren.
- **Auslöser:** Sitzungsübergabe wegen großem Kontext.
- **Beobachtungen:** 1
- **Status:** neu

### L-077 · Messaufgaben mit fester Stufe
- **Beobachtung:** Die ersten Messaufgaben waren klein. Der Koordinator stufte alle Läufe als einfach ein und erledigte sie ohne Subagent; die zu messenden Delegations-Maßnahmen konnten dort gar nicht wirken. Erst größere Aufgaben mit ausdrücklich verlangter Stufe und unabhängigem Prüfer ergaben eine brauchbare Basis.
- **Regel:** Messaufgaben für Orchestrierungs-Maßnahmen so groß wählen und so beauftragen, dass der gemessene Ablauf sicher eintritt (Stufe im Auftrag nennen). Erst prüfen, ob die Basis den Mechanismus überhaupt auslöst.
- **Beobachtungen:** 1
- **Status:** neu

### L-078 · Kostenregeln an Gesamtkosten messen
- **Beobachtung:** Zwei Regeln für den Koordinator (mehr an Subagents abgeben; keine eigenen Aufrufe nur für Statusmeldungen) senkten seinen Kostenanteil deutlich und seine eigenen Kosten leicht, bei gleicher Qualität. Die Gesamtkosten stiegen dabei, weil die Arbeit zur Umsetzer-Rolle wanderte und die Grundlast des Koordinators je Aufruf blieb. Eine geplante Kontextgrenze hätte nie gegriffen, weil der Kontext bei diesen Aufgaben weit darunter blieb.
- **Regel:** Kostenmaßnahmen an den Gesamtkosten je Aufgabe bewerten, nicht am Anteil einer Rolle. Vorher an echten Läufen prüfen, ob die Maßnahme den teuren Teil überhaupt trifft (Zahl der Aufrufe des großen Modells, Kontext je Aufruf).
- **Widerspruch:** Die Steigerung lag innerhalb der Streuung zwischen zwei gleichen Läufen, war aber in beiden Messungen gleichgerichtet.
- **Beobachtungen:** 1
- **Status:** neu (ergänzt L-046)

### L-079 · Prüfer ohne Laufrecht meldet Unprüfbares
- **Beobachtung:** Ein Prüfer sollte ein Skript mit eigenen Läufen prüfen. Seine Rechte sperrten Befehle mit dem Konfigurationspfad, in dem das Skript lag. Er prüfte nur den Code und meldete Kriterien als „teilweise“, ohne dass die Ursache im Ergebnis vorne stand.
- **Regel:** Vor dem Prüfauftrag klären, ob der Prüfer die verlangten Befehle ausführen darf; sonst Belege aus eigenen Läufen mitgeben oder die Rechte mit der Nutzerin klären, ohne Sperren zu umgehen. Gesperrte Läufe meldet der Prüfer als „ungeprüft“ mit Grund.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-12-02 · Öffentliches Repo mit Messwert in einem Test

Kontext: Ein Koordinator veröffentlichte ein selbst gebautes Werkzeug als öffentliches Repo. Die Prüfung vor dem Push machte er selbst.

### L-075 · Interne Messwerte nie als Testdaten
- **Beobachtung:** Ein echter Verbrauchswert eines Firmenschlüssels stand als Testwert in einer Testdatei und ging mit dem ersten Commit öffentlich; erst eine spätere gezielte Suche fand ihn, die Historie musste umgeschrieben werden. Der Koordinator hatte den Messwert als Kontext in den Auftrag geschrieben, der Umsetzer übernahm ihn. Die Prüfung vor dem Push lief ohne eigenen Prüfer und nur mit Suchmustern für Namen, Pfade und Schlüssel; die Zahl traf keines davon.
- **Regel:** Messwerte in Aufträgen als „nur zur Einordnung, nicht in Code oder Tests“ kennzeichnen und Testwerte erfinden. Die Veröffentlichungsprüfung macht ein eigener read-only-Prüfer und sucht auch interne Betriebsdaten (Beträge, Kennzahlen, Messwerte, Kunden- und Projektnamen) sowie gezielt die Werte, die in Aufträgen und Echtdatenläufen vorkamen.
- **Auslöser:** Push, Release oder Weitergabe eines Repos, an dem mit echten Daten gearbeitet wurde.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-11-26 · Review-Runden mit Schrittlimit

Kontext: Ein Koordinator ließ Prüfer in mehreren Runden gegen Schrittlimits laufen und korrigierte nach deren Meldungen.

### L-073 · Abgebrochenes Review ist unvollständig
- **Beobachtung:** Ein Prüfer meldete am Schrittlimit nur einen Teil seiner Befunde; die vollständige Notiz kam später. Die nächste Runde lief bereits, vier Befunde blieben zwei Runden lang unbearbeitet.
- **Regel:** Meldet ein Prüfer Schrittlimit oder fehlende Notiz, das Review als unvollständig behandeln: Notiz abwarten oder neu prüfen lassen, bevor korrigiert und erneut geprüft wird. Im Prüfer-Brief verlangen, die Notiz zuerst anzulegen.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-11-26 · Skill-Praxis und Regelwerk-Release

Kontext: Externe Agent-Skills wurden nach Playbook und Pflege-Rolle in ein bestehendes Setup aufgenommen, aktualisiert und gegen Änderung geschützt; dazu kamen Erfahrungen aus der Pflege eines Regelwerks mit Prüfskripten und Pull Requests.

### L-072 · Kein git stash bei Parallel-Agents
- **Beobachtung:** Ein Umsetzer nutzte `git stash`/`pop` im Arbeitsbaum, in dem parallel andere Agents schrieben; deren Änderungen verschwanden kurz.
- **Regel:** Im geteilten Arbeitsbaum stash, checkout und restore im Brief verbieten und, wo möglich, in den Rechten sperren.
- **Beobachtungen:** 1
- **Status:** neu

### L-071 · Kein Platzhalter im Skriptpfad einer Shell-Freigabe
- **Beobachtung:** Eine Allowlist erlaubte `bash */name.sh*`, während derselbe Agent in Ordner schreiben durfte; er hätte ein gleichnamiges Skript ablegen und ausführen können (vgl. L-040).
- **Regel:** Shell-Freigaben für Skripte nur mit festem Pfad außerhalb der beschreibbaren Bereiche; maschinell prüfen.
- **Beobachtungen:** 1
- **Status:** neu

### L-070 · Verweis-Verdichtung prüft alle Verteilungswege
- **Beobachtung:** Eine Verdichtung ersetzte Manifest-Details durch Verweise auf eine Beitragsdatei; ein unterstützter Verteilungsweg lädt nur Manifest und Learnings, dort fehlte der Inhalt danach.
- **Regel:** Vor dem Ersetzen durch einen Verweis prüfen, ob jeder Verteilungsweg das Verweisziel mitliefert; sonst Inhalt behalten.
- **Beobachtungen:** 1
- **Status:** neu

### L-069 · Fail-closed-Gates verschlucken Fehler in Pipelines
- **Beobachtung:** Ein als fail-closed beschriebenes Shell-Gate ließ Commits durch, weil Fehler von Abfragen in Prozesssubstitution, Pipelines oder einem „kein Repo → durchlassen“-Zweig nicht vom Normalfall unterschieden wurden; erst ein unabhängiger Review mit simulierten Ausfällen fand es, in mehreren Runden.
- **Regel:** Bei fail-closed jede Abfrage einzeln auf ihren Exitcode prüfen, erwartete Sonderfälle (z. B. kein Repo) eng von echten Fehlern trennen und Ausfälle per Wrapper simuliert testen.
- **Auslöser:** Prüfskripte oder Hooks, die blockieren sollen, wenn sie nicht prüfen können.
- **Beobachtungen:** 1
- **Status:** neu

### L-068 · Plattform-Merge setzt den Profilnamen als Autor
- **Beobachtung:** Nach bereinigter Historie trug der Merge-Commit eines Pull Requests wieder den Anzeigenamen des Kontos, weil die Plattform den Merge im Namen des Profils erstellt.
- **Regel:** Autorenregeln gelten auch für Plattform-Merges: Profilnamen vorher anpassen oder lokal mergen und pushen.
- **Beobachtungen:** 1
- **Status:** neu

### L-066 · Verwaiste Lock-Datei im Arbeitsordner
- **Beobachtung:** Ein Statusskript liest die Projekt-Lock-Datei im aktuellen Ordner. Eine alte Datei im Benutzerordner erzeugte deshalb viele falsche Hash-Abweichungen. Der globale Lock der CLI hat ein anderes Format (Version 3, eigener Hash), das das Skript nicht prüfen kann.
- **Regel:** Statusskripte nur im Projektordner starten oder die Lock-Datei ausdrücklich angeben; verwaiste Locks im Benutzerordner entfernen. Lock-Format und -Version vor dem Hash-Vergleich prüfen.
- **Beobachtungen:** 1
- **Status:** neu

### L-065 · Installer fremder Pakete: pinnen, Hooks auslassen
- **Beobachtung:** Der offizielle Installer eines Skill-Pakets mit Plugin-Abhängigkeit lud ungepinnt von einem beweglichen Zweig (`curl | bash`); das Plugin brachte Hooks mit (Auto-Update bei jedem Shell-Aufruf, Sitzungsstart) und bot einen „schnellen Weg“ an, der Werkzeuge per `npx` aus Releases nachlädt. Sicher ging es mit Klon auf festem Commit, Symlink an den Kandidatenpfad, gepinnter Paketmanager-Version, `--frozen-lockfile` ohne Install-Skripte, ohne Plugin-Hooks, belegt durch eine Funktionsprobe im Wegwerfprojekt.
- **Regel:** Fremde Installer lesen statt ausführen; auf festen Commit pinnen, Abhängigkeiten ohne Install-Skripte aus der Lock-Datei installieren, Hooks und Auto-Update nicht einrichten, Nachladewege (`npx`, Releases) meiden und die Wirkung an einem Wegwerfprojekt belegen.
- **Auslöser:** Aufnahme von Skills, die ein Plugin außerhalb des Skill-Ordners brauchen.
- **Beobachtungen:** 1
- **Status:** neu

### L-064 · Upstream-Umbau statt Update
- **Beobachtung:** Ein Update-Check meldete nur „1 Update“. Tatsächlich hatte die Quelle fast alle Skills gelöscht und den verbleibenden durch einen völlig neuen ersetzt (sehr viele Dateien, Laufzeit Node und Browser, eigener Stop-Hook im Frontmatter).
- **Regel:** Vor jedem Skill-Update Struktur, Dateizahl und Frontmatter (Hooks, Laufzeit, Abhängigkeiten) alt gegen neu vergleichen, nicht nur die Update-Meldung lesen; ein Umbau gilt als Neuaufnahme.
- **Beobachtungen:** 1
- **Status:** neu

---

## 2026-11-23 · Token- und Kontextverbrauch einer Agent-Hierarchie messen und senken

Kontext: Ein Koordinator maß den Verbrauch seiner Agent-Hierarchie aus der Sitzungsdatenbank des Agent-Werkzeugs, beschränkte die Werkzeuge je Rolle und verglich einen festen kleinen Code-Auftrag einmal vorher und zweimal nachher.

### L-046 · Kosten über mehrere Läufe vergleichen
- **Beobachtung:** Derselbe Auftrag kostete nach der Optimierung einmal 0,82 und einmal 1,07 (vorher 1,02), obwohl jeder einzelne Aufruf um 25–40 % billiger war. Die Kosten hingen vor allem an der Zahl der Prüf- und Korrekturrunden, nicht an der Grundlast. Bei kleinen Aufträgen ist die Streuung größer als die Ersparnis.
- **Regel:** Optimierungen mit einem Messwerkzeug und mindestens zwei Läufen je Konfiguration bewerten. Neben den Gesamtkosten Kosten je Aufruf und Kontext getrennt ausweisen, und die Qualität mit denselben Prüfungen an allen Läufen messen. Einzelläufe nicht als Beleg werten.
- **Beobachtungen:** 2 (zweite, unabhängig: L-078, Kostenanstieg lag innerhalb der Streuung zwischen zwei gleichen Läufen)
- **Status:** neu

---

## 2026-11-23 · Rechte eines Daten-Subagents härten

Kontext: Ein Review fand Lücken in Skripten und Rechten eines Daten-Abrufers (kleines Modell). Die Korrekturen liefen über vier Runden mit Reviewer aus anderer Modellfamilie, dazu Live-Proben der Rechte und ein echter Abruf.

### L-040 · Erlaubte Befehlsmuster decken mehr als gedacht
- **Beobachtung:** Ein Muster wie `python3 skript.py *` ließ auch Umleitungen zu, das Skript konnte so an beliebige Stellen schreiben. Muster wie `rm -rf */_raw` oder `mv <Quelle>/* *` passen auch auf Leerzeichen und weitere Argumente und damit auf fremde Ziele. Ketten, Pipes und `$()` lehnte das Rechtesystem in der Probe dagegen ab.
- **Regel:** Schreibende und löschende Shell-Befehle nicht als Muster erlauben, sondern über ein eigenes Skript, das jeden Pfad selbst prüft (aufgelöst, kein Symlink, innerhalb des Arbeitsordners). Umleitungen (`>`, `<`) und Backticks ausdrücklich sperren. Die Auslegung der Muster live belegen (L-039), nicht annehmen.
- **Beobachtungen:** 2 (zweite, unabhängig: L-081, Freigabe „Prüfskript mit beliebigen Argumenten“ erlaubte über dessen Reparaturoption das Schreiben)
- **Status:** neu
