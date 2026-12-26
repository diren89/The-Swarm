# Beobachtungen zu den offenen Learnings

Kontext und Beobachtung zu jedem Eintrag in [LEARNINGS.md](../LEARNINGS.md), gleiche Nummer, gleicher Titel. Wird beim Einlesen nicht geladen; dient dem Nachschlagen und dem Abgleich, ob eine neue Beobachtung ein Learning bestätigt. Beim Abschluss ziehen beide Teile zusammen ins [Archiv](archiv.md).

---

## 2026-12-09 · Domänen-Agents mit eigenem Datenbestand unter einem Koordinator

Kontext: Ein Koordinator sollte Agents steuern, die in einem persönlichen Notizbestand (Markdown-Wissensspeicher) arbeiten, und deren Rückfragen an die Nutzerin weitergeben. Vor der Umsetzung liefen Proben mit einem Probe-Agent auf Testbeständen, danach echte Läufe des neuen Agents und zwei unabhängige Reviews.

### L-080 · Hilfsagent hebelt Allowlist aus
- **Beobachtung:** Ein eng berechtigter Worker durfte einen Such-Agent starten. Der Such-Agent lief mit seinen eigenen, weiteren Rechten (Web, fremde Ordner, Rückfragen), nicht mit einer Teilmenge der Rechte des Workers.

### L-081 · Prüfwerkzeug mit Reparaturmodus schreibt
- **Beobachtung:** Ein Prüfskript mit Reparaturoption änderte Dateien direkt. Ein Shell-Recht auf „Prüfskript mit beliebigen Argumenten“ umging damit das Schreibverbot des Agents. Ein Dateiname, der wie eine Option aussah, ließ die Prüfung zudem leer und mit Erfolg enden.

### L-082 · Agent mit Shell erreicht lokale Steuerung
- **Beobachtung:** Ein Koordinator mit Shell und Code-Ausführung (HTTP-Client) hätte die lokale Steuer-API des Agent-Werkzeugs erreichen können: Sitzungen mit eigenen Rechten anlegen, Freigaben anderer Sitzungen beantworten. Eine Sperre einzelner Befehle wäre leicht zu umgehen gewesen.

### L-083 · Rückfragen als Pflichtblock im Bericht
- **Beobachtung:** Ein Worker ohne Frage-Werkzeug meldete Weichen, Freigaben und Warnungen in einem festen Block am Ende jedes Berichts (Art, Dringlichkeit, Text, Optionen, Bezug) und stoppte an der Weiche. Der Koordinator gab sie unverändert per Auswahl-Dialog weiter und setzte genau diese Sitzung mit der Antwort fort. Der Worker verweigerte dabei zweimal einen riskanten Prüfschritt und fragte nach.

### L-084 · Sitzungsordner und fortgesetzte Sitzungen
- **Beobachtung:** Ein Subagent lief im Ordner des Koordinators, nicht im Datenbestand; nur absolute Pfadregeln plus Freigabe des externen Ordners wirkten. Ein kleines Modell kürzte einen Pfad mit Leerzeichen. Eine fortgesetzte Subagent-Sitzung behielt nach einer Rechteänderung ihren alten Werkzeugsatz.

---

## 2026-12-03 · Kostenmaßnahmen für einen Koordinator gemessen

Kontext: Ein Koordinator auf einem großen Modell übergab eine zu groß gewordene Sitzung an eine neue und maß danach Maßnahmen gegen seine eigenen Kosten. Dafür liefen drei feste Aufgaben (Doku-Release, Feature mit Tests, Review eines fremden Repos) mit versteckter Abnahme bzw. Lösungsschlüssel je zweimal vor und nach jeder Maßnahme.

### L-076 · Übergabe nicht in nicht interaktiven Lauf
- **Beobachtung:** Der Koordinator startete die Nachfolge-Sitzung über den Kommandozeilen-Lauf des Werkzeugs im Hintergrund. In diesem Modus war das Frage-Werkzeug gesperrt; Freigaben per Dialog scheiterten, die Sitzung konnte nur im Fließtext fragen. Über die Schnittstelle des laufenden Servers gestartete Sitzungen fragten normal.

### L-077 · Messaufgaben mit fester Stufe
- **Beobachtung:** Die ersten Messaufgaben waren klein. Der Koordinator stufte alle Läufe als einfach ein und erledigte sie ohne Subagent; die zu messenden Delegations-Maßnahmen konnten dort gar nicht wirken. Erst größere Aufgaben mit ausdrücklich verlangter Stufe und unabhängigem Prüfer ergaben eine brauchbare Basis.

### L-078 · Kostenregeln an Gesamtkosten messen
- **Beobachtung:** Zwei Regeln für den Koordinator (mehr an Subagents abgeben; keine eigenen Aufrufe nur für Statusmeldungen) senkten seinen Kostenanteil deutlich und seine eigenen Kosten leicht, bei gleicher Qualität. Die Gesamtkosten stiegen dabei, weil die Arbeit zur Umsetzer-Rolle wanderte und die Grundlast des Koordinators je Aufruf blieb. Eine geplante Kontextgrenze hätte nie gegriffen, weil der Kontext bei diesen Aufgaben weit darunter blieb.

### L-079 · Prüfer ohne Laufrecht meldet Unprüfbares
- **Beobachtung:** Ein Prüfer sollte ein Skript mit eigenen Läufen prüfen. Seine Rechte sperrten Befehle mit dem Konfigurationspfad, in dem das Skript lag. Er prüfte nur den Code und meldete Kriterien als „teilweise“, ohne dass die Ursache im Ergebnis vorne stand.

---

## 2026-12-02 · Öffentliches Repo mit Messwert in einem Test

Kontext: Ein Koordinator veröffentlichte ein selbst gebautes Werkzeug als öffentliches Repo. Die Prüfung vor dem Push machte er selbst.

### L-075 · Interne Messwerte nie als Testdaten
- **Beobachtung:** Ein echter Verbrauchswert eines Firmenschlüssels stand als Testwert in einer Testdatei und ging mit dem ersten Commit öffentlich; erst eine spätere gezielte Suche fand ihn, die Historie musste umgeschrieben werden. Der Koordinator hatte den Messwert als Kontext in den Auftrag geschrieben, der Umsetzer übernahm ihn. Die Prüfung vor dem Push lief ohne eigenen Prüfer und nur mit Suchmustern für Namen, Pfade und Schlüssel; die Zahl traf keines davon.

---

## 2026-11-26 · Review-Runden mit Schrittlimit

Kontext: Ein Koordinator ließ Prüfer in mehreren Runden gegen Schrittlimits laufen und korrigierte nach deren Meldungen.

### L-073 · Abgebrochenes Review ist unvollständig
- **Beobachtung:** Ein Prüfer meldete am Schrittlimit nur einen Teil seiner Befunde; die vollständige Notiz kam später. Die nächste Runde lief bereits, vier Befunde blieben zwei Runden lang unbearbeitet.

---

## 2026-11-26 · Skill-Praxis und Regelwerk-Release

Kontext: Externe Agent-Skills wurden nach Playbook und Pflege-Rolle in ein bestehendes Setup aufgenommen, aktualisiert und gegen Änderung geschützt; dazu kamen Erfahrungen aus der Pflege eines Regelwerks mit Prüfskripten und Pull Requests.

### L-072 · Kein git stash bei Parallel-Agents
- **Beobachtung:** Ein Umsetzer nutzte `git stash`/`pop` im Arbeitsbaum, in dem parallel andere Agents schrieben; deren Änderungen verschwanden kurz.

### L-071 · Kein Platzhalter im Skriptpfad einer Shell-Freigabe
- **Beobachtung:** Eine Allowlist erlaubte `bash */name.sh*`, während derselbe Agent in Ordner schreiben durfte; er hätte ein gleichnamiges Skript ablegen und ausführen können (vgl. L-040).

### L-070 · Verweis-Verdichtung prüft alle Verteilungswege
- **Beobachtung:** Eine Verdichtung ersetzte Manifest-Details durch Verweise auf eine Beitragsdatei; ein unterstützter Verteilungsweg lädt nur Manifest und Learnings, dort fehlte der Inhalt danach.

### L-069 · Fail-closed-Gates verschlucken Fehler in Pipelines
- **Beobachtung:** Ein als fail-closed beschriebenes Shell-Gate ließ Commits durch, weil Fehler von Abfragen in Prozesssubstitution, Pipelines oder einem „kein Repo → durchlassen“-Zweig nicht vom Normalfall unterschieden wurden; erst ein unabhängiger Review mit simulierten Ausfällen fand es, in mehreren Runden.

### L-068 · Plattform-Merge setzt den Profilnamen als Autor
- **Beobachtung:** Nach bereinigter Historie trug der Merge-Commit eines Pull Requests wieder den Anzeigenamen des Kontos, weil die Plattform den Merge im Namen des Profils erstellt.

### L-066 · Verwaiste Lock-Datei im Arbeitsordner
- **Beobachtung:** Ein Statusskript liest die Projekt-Lock-Datei im aktuellen Ordner. Eine alte Datei im Benutzerordner erzeugte deshalb viele falsche Hash-Abweichungen. Der globale Lock der CLI hat ein anderes Format (Version 3, eigener Hash), das das Skript nicht prüfen kann.

### L-065 · Installer fremder Pakete: pinnen, Hooks auslassen
- **Beobachtung:** Der offizielle Installer eines Skill-Pakets mit Plugin-Abhängigkeit lud ungepinnt von einem beweglichen Zweig (`curl | bash`); das Plugin brachte Hooks mit (Auto-Update bei jedem Shell-Aufruf, Sitzungsstart) und bot einen „schnellen Weg“ an, der Werkzeuge per `npx` aus Releases nachlädt. Sicher ging es mit Klon auf festem Commit, Symlink an den Kandidatenpfad, gepinnter Paketmanager-Version, `--frozen-lockfile` ohne Install-Skripte, ohne Plugin-Hooks, belegt durch eine Funktionsprobe im Wegwerfprojekt.

### L-064 · Upstream-Umbau statt Update
- **Beobachtung:** Ein Update-Check meldete nur „1 Update“. Tatsächlich hatte die Quelle fast alle Skills gelöscht und den verbleibenden durch einen völlig neuen ersetzt (sehr viele Dateien, Laufzeit Node und Browser, eigener Stop-Hook im Frontmatter).

---

## 2026-11-23 · Token- und Kontextverbrauch einer Agent-Hierarchie messen und senken

Kontext: Ein Koordinator maß den Verbrauch seiner Agent-Hierarchie aus der Sitzungsdatenbank des Agent-Werkzeugs, beschränkte die Werkzeuge je Rolle und verglich einen festen kleinen Code-Auftrag einmal vorher und zweimal nachher.

### L-046 · Kosten über mehrere Läufe vergleichen
- **Beobachtung:** Derselbe Auftrag kostete nach der Optimierung einmal 0,82 und einmal 1,07 (vorher 1,02), obwohl jeder einzelne Aufruf um 25–40 % billiger war. Die Kosten hingen vor allem an der Zahl der Prüf- und Korrekturrunden, nicht an der Grundlast. Bei kleinen Aufträgen ist die Streuung größer als die Ersparnis.
- **Zweite Beobachtung:** L-078, Kostenanstieg lag innerhalb der Streuung zwischen zwei gleichen Läufen

---

## 2026-11-23 · Rechte eines Daten-Subagents härten

Kontext: Ein Review fand Lücken in Skripten und Rechten eines Daten-Abrufers (kleines Modell). Die Korrekturen liefen über vier Runden mit Reviewer aus anderer Modellfamilie, dazu Live-Proben der Rechte und ein echter Abruf.

### L-040 · Erlaubte Befehlsmuster decken mehr als gedacht
- **Beobachtung:** Ein Muster wie `python3 skript.py *` ließ auch Umleitungen zu, das Skript konnte so an beliebige Stellen schreiben. Muster wie `rm -rf */_raw` oder `mv <Quelle>/* *` passen auch auf Leerzeichen und weitere Argumente und damit auf fremde Ziele. Ketten, Pipes und `$()` lehnte das Rechtesystem in der Probe dagegen ab.
- **Zweite Beobachtung:** L-081, Freigabe „Prüfskript mit beliebigen Argumenten“ erlaubte über dessen Reparaturoption das Schreiben
