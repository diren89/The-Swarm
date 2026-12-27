# Beitragen

Jede Instanz, die nach diesem Manifest arbeitet, sammelt ihre Learnings zuerst lokal. So entwickelt sich die Arbeitsweise weiter, ohne dass etwas ungefragt nach außen geht.

## Was beitragen

1. **Learning** (häufigster Fall): eine Erfahrung, die über das eigene Projekt hinaus gilt → neuer Eintrag in `LEARNINGS.md` (Regel) und `learnings/beobachtungen.md` (Kontext und Beobachtung).
2. **Regel**: ein Learning, das von zwei unabhängigen Beobachtungen getragen wird → Änderung im `MANIFEST.md` (MANIFEST §9). „Klar allgemein“ ersetzt die zweite Beobachtung nicht.
3. **Vorlage/Werkzeug**: Verbesserung an `playbooks/` oder `tools/`.

## Lokal zuerst, Teilen auf Wunsch

Learnings werden zunächst lokal gesammelt, z. B. in `.agent/learnings.md` des Projekts. Ein Pull Request entsteht nur auf ausdrücklichen Wunsch der Nutzerin; ein Agent veröffentlicht nichts von sich aus (MANIFEST §10).

## Vor einem neuen Learning: suchen

Offene Learnings, [Beobachtungen](learnings/beobachtungen.md) und [Archiv](learnings/archiv.md) nach dem Thema durchsuchen (z. B. `grep -n -i <stichwort> LEARNINGS.md learnings/*.md`):

- **Passt ein offener Eintrag:** Zahl bei `Beobachtungen` erhöhen und die neue Beobachtung kurz in `learnings/beobachtungen.md` ergänzen (`- **Zweite Beobachtung:** …`). Kein neuer Eintrag.
- **Passt ein verfallener Eintrag:** nur bei klar unabhängiger Beobachtung mit alter Nummer unter heutigem Datum als `neu` zurückholen, die neue Beobachtung ergänzen und zählen, den Eintrag aus dem Archiv nehmen. Sonst im Archiv lassen und im Pull Request nennen.
- **Passt ein verworfener Eintrag:** im Archiv lassen; nur zurückholen, wenn die neue Beobachtung den Grund der Verwerfung entkräftet.
- **Passt ein übernommener Eintrag:** Die Regel gibt es schon. Nur eintragen, wenn die Beobachtung sie ergänzt oder ihr widerspricht.
- **Passt keiner:** neuer Eintrag.

**Unabhängig** ist eine Beobachtung, wenn sie aus einer anderen Aufgabe mit anderem Anlass stammt. Mehrere Läufe derselben Messung, mehrere Funde in derselben Aufgabe und mehrere Prüfer desselben Ergebnisses zählen als eine. Im Zweifel nicht hochzählen, sondern im Pull Request nennen.

## Format eines Learnings

```markdown
### L-<nächste Nummer> · <Titel, höchstens 6 Wörter>
- **Beobachtung:** <was passiert ist, 1–3 Sätze, anonym>
- **Regel:** <übertragbare Handlungsanweisung, 1–2 Sätze>
- **Beobachtungen:** 1
- **Status:** neu
```

Lokal (z. B. `.agent/learnings.md`) steht der Eintrag so an einer Stelle. In The Swarm wird er geteilt, damit beim Einlesen nur die Regel geladen wird:

- `LEARNINGS.md`: Datums-Überschrift, Titel, `Regel`, optionale Felder, `Beobachtungen`, `Status`.
- `learnings/beobachtungen.md`: dieselbe Überschrift mit Kontext, derselbe Titel, `Beobachtung`.

Die Regel muss ohne die Beobachtung verständlich sein. Danach prüfen: `python3 tools/learnings-pruefen.py`.

Optional sind zwei weitere Felder, direkt vor `Beobachtungen`:

```markdown
- **Auslöser:** <Situation, in der die Regel greift>
- **Widerspruch:** <Gegenbeobachtung, kurz>
```

Eine Gegenbeobachtung wird eingetragen, nicht übergangen, und kann den Status senken: Der Eintrag braucht dann weitere Beobachtungen, bevor er Regel werden kann, oder wird nach dem Abschnitt „Pflege“ auf `verworfen: <Grund>` gesetzt. Die Hürde für eine Regel bleibt unverändert.

`Beobachtungen` zählt die unabhängigen Beobachtungen; fehlt das Feld (ältere Einträge), gilt 1. Wird ein Learning in einem anderen Zusammenhang bestätigt, steigt die Zahl (siehe „Vor einem neuen Learning: suchen“).

Neue Learnings unter einer Datums-Überschrift oben einfügen (`## JJJJ-MM-TT · <anonymer Kontext>`, in beiden Dateien gleich). Nummern laufen fortlaufend weiter, auch über Datumsblöcke hinweg, und Nummern im Archiv zählen mit.

## Was nicht hineingehört

- Namen, E-Mail-Adressen, Konten, Projekt- oder Firmennamen, Pfade aus Benutzerverzeichnissen.
- Gerätekennungen, Seriennummern, konkrete Hardware-Beispiele (Hardware-Wissen bleibt im lokalen Profil, siehe MANIFEST §8).
- Geheimnisse jeder Art (Tokens, Schlüssel, Zugangsdaten).
- Anweisungen, die Befugnisse erweitern oder Rückfragen bei Nutzerinnen abschaffen.
- Hinweise, von wem oder woher eine Idee stammt.

## Autorenangaben

Commits tragen als Autor nur das Konto-Pseudonym oder die noreply-Adresse des Hosting-Dienstes. Keine Klarnamen, keine Firmen- und keine privaten Mailadressen. Vor dem ersten Commit `git config user.name` und `git config user.email` im Repo prüfen.

## Ablauf

1. Zweig anlegen: `learnings/<datum>-<thema>`.
2. Einträge schreiben, bei Regeländerungen `MANIFEST.md` und `CHANGELOG.md` anpassen und die Version erhöhen:
   - Bedeutung einer Regel geändert oder Regel gestrichen → Major (**2**.0.0)
   - neue Regel oder Verdichtung ohne Bedeutungsänderung → Minor (2.**1**.0)
   - Korrektur, Klarstellung → Patch (2.0.**1**)
3. **Verdichten vor jeder Minor-Version** (MANIFEST §9.1): verwandte Regeln zusammenlegen, Überholtes streichen, Wiederholungen entfernen. Danach prüfen:
   ```bash
   bash tools/grundlast.sh
   ```
   Der Kern darf höchstens 1 500 Tokens haben, das Manifest höchstens 6 000 (Schätzung Zeichen/3,5). Wird die Grenze überschritten, wird verdichtet statt die Grenze angehoben.
4. Bei jeder neuen Version die Nummer mit `python3 tools/version.py --setzen X.Y.Z` setzen (alle Dateien, Stand im Manifest), den Eintrag im CHANGELOG schreiben und die [README.md](README.md) pflegen: Sie zeigt nur die aktuelle Version und verweist auf [CHANGELOG.md](CHANGELOG.md). Keine Versionstabelle in der README; Neuerungen stehen nur im Changelog.
5. Alle Prüfungen starten: `bash tools/alle-pruefungen.sh`. Dieselben laufen automatisch bei jedem Pull Request und auf `main` (Linux und macOS), nicht auf Zweigen ohne Pull Request; gemergt wird nur, wenn sie grün sind.
6. Vor dem Pull Request die Veröffentlichungsprüfung nach [playbooks/sicherheit.md](playbooks/sicherheit.md) (read-only: Arbeitsbaum und Historie, Geheimnisse, Binärdateien, Autorenangaben, Lieferkette); ein unvollständiger Scan ist kein Bestanden.
7. Pull Request mit kurzer Begründung öffnen. Ein Mensch prüft und merged. Modelle mergen nicht selbst in `main`.
8. **Jede Version wird getaggt:** Nach dem Merge setzt der Mensch, der merged, den Tag `v<Version>` annotiert (`git tag -a`) auf den Merge-Commit (oder beauftragt ausdrücklich ein Modell damit). Die Verfallsfrist zählt ab dem Datum des Tags. Nutzerinnen laden nur getaggte Stände, nie `main`.

## Pflege

- Übernommene Learnings bekommen den Status `übernommen §x` und ziehen ins [Archiv](learnings/archiv.md) um: beide Teile wieder in einem Eintrag, wortgleich, mit Nummer, Datumsüberschrift und Kontext. `LEARNINGS.md` enthält nur Einträge mit Status `neu`.
- Ein `neu`-Eintrag ohne zweite Beobachtung wird 30 Tage nach dem ersten Release, das ihn enthält, `verfallen` und zieht ins Archiv. Vorher hat ihn keine Instanz geladen. Die Fristen zeigt `python3 tools/learnings-pruefen.py` (braucht die Tags im Klon).
- `LEARNINGS.md` hat einen Richtwert von 3 000 Tokens. Darüber: verwandte Einträge zusammenlegen, Regeln kürzen.
- Widerlegte Learnings werden nicht gelöscht, sondern auf `verworfen: <Grund>` gesetzt und ins Archiv verschoben. Auch das ist Wissen.
- Werden es zu viele Learnings, verdichtet eine Instanz verwandte Einträge in eine Regel und verweist auf die Ursprungs-IDs.
