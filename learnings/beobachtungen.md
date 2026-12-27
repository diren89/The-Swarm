# Beobachtungen zu den offenen Learnings

Kontext und Beobachtung zu jedem Eintrag in [LEARNINGS.md](../LEARNINGS.md), gleiche Nummer, gleicher Titel. Wird beim Einlesen nicht geladen; dient dem Nachschlagen und dem Abgleich, ob eine neue Beobachtung ein Learning bestätigt. Beim Abschluss ziehen beide Teile zusammen ins [Archiv](archiv.md).

---

## 2026-12-27 · Regelwerk mit und ohne verglichen

Kontext: Ein Agent verglich dieselben Aufgaben mit und ohne Regelwerk: ein Feature und ein dreiteiliges Paket in einem kleinen Übungsprojekt, je drei Läufe je Seite, ein Modell, Bewertung durch ein vorab fixiertes Skript.

### L-087 · Projektregeln vor der ersten Änderung lesen
- **Beobachtung:** Alle zwölf Läufe erfüllten den Auftrag vollständig. Beim größeren Paket verfehlten vier von sechs Läufen eine Regel, die nur in der `CONTRIBUTING.md` stand (Kopien der Doku gleich halten): alle drei ohne und einer der drei mit Regelwerk. Keiner der vier hatte die Datei gelesen; der Lauf mit Regelwerk kannte die Vorgabe „vor Commits, Zweigen und Pull Requests“ und hat nichts committet. Grenze: eine einzelne, selbst eingebaute Regel.

---

## 2026-12-27 · Fremdes Werkzeug zum Kontextsparen bewertet

Kontext: Ein Agent prüfte für ein Regelwerk, ob sich Ideen aus einem fremden Plugin übernehmen lassen, das große Werkzeug-Ausgaben aus dem Kontext hält. Grundlage waren dessen Dokumentation und veröffentlichte Messungen; das Plugin wurde nicht installiert, nichts wurde nachgemessen.

### L-085 · Gesicherter Stand: Auftrag, Fehler, Pfade
- **Beobachtung:** Das Plugin stellt nach einer Kontextkürzung einen kurzen Zustandsblock bereit: letzter Auftrag, offene Fehler, geänderte Dateien als Pfade. Ein Fehler gilt als erledigt, sobald derselbe Befehl später gelingt. Die eigene Sicherungsliste nannte diese drei Punkte nicht. In der Messung des Projekts schnitten voller und verkürzter Block gleich ab.

### L-086 · Zusatzwerkzeug als zweite Shell
- **Beobachtung:** Das Plugin brachte ein Werkzeug mit, das Skripte in einer „Sandbox“ ausführt. Laut Dokumentation blieb nur die Ausgabe aus dem Kontext; der Code lief mit Rechten, Dateien und Netz der Person. Shell-Verbote wurden nur am sichtbaren Code-Text geprüft; zur Laufzeit zusammengesetzte Befehle blieben unerkannt.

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
- **Zweite Beobachtung:** (2026-12-27) In einem Vergleich mit und ohne Regelwerk erfüllten alle Läufe beider Seiten jedes Kriterium aus dem Auftrag, auch bei einer eigens schwerer gewählten Aufgabe. Sichtbar wurden nur höhere Kosten und Dauer mit Regelwerk (Median 0,72 statt 0,55 USD und 317 statt 235 Sekunden); ein Vorteil beim Auftrag hätte sich nicht zeigen können.

### L-078 · Kostenregeln an Gesamtkosten messen
- **Beobachtung:** Zwei Regeln für den Koordinator (mehr an Subagents abgeben; keine eigenen Aufrufe nur für Statusmeldungen) senkten seinen Kostenanteil deutlich und seine eigenen Kosten leicht, bei gleicher Qualität. Die Gesamtkosten stiegen dabei, weil die Arbeit zur Umsetzer-Rolle wanderte und die Grundlast des Koordinators je Aufruf blieb. Eine geplante Kontextgrenze hätte nie gegriffen, weil der Kontext bei diesen Aufgaben weit darunter blieb.
- **Zweite Beobachtung:** (2026-12-27, fremde, veröffentlichte Messung, nicht nachgemessen) Ein Plugin warb mit über 99 % kleineren Werkzeug-Ausgaben. In den Vergleichen des Projekts selbst waren die Gesamtkosten gegenüber dem Lauf ohne Plugin bei sechs kurzen Aufgaben (48 Paare) 2,2 % höher und bei fünf Beispiel-Aufträgen (20 Paare) 15,5 % höher, dort bei 18 statt 20 bestandenen Läufen. Nur bei Aufgaben mit sehr großen Ausgaben (12 Läufe je Seite) sanken sie, von 0,61 auf 0,35 USD.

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
