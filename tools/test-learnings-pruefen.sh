#!/usr/bin/env bash
# Selbsttest learnings-pruefen.py mit eigenen Testdateien im Temp-Ordner. Aufruf: bash tools/test-learnings-pruefen.sh
set -u
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE   # sonst schriebe der Test beim Aufruf aus einem Git-Hook ins echte Repo
P="$(cd "$(dirname "$0")" && pwd)/learnings-pruefen.py"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
ok=0; n=0
offen() { printf '## 2026-01-01 · K\n\n### L-%s · %s\n- **Regel:** r\n- **Beobachtungen:** %s\n- **Status:** %s\n' "$1" "$2" "$3" "$4"; }
beleg() { printf '## 2026-01-01 · K\n\n### L-%s · %s\n- **Beobachtung:** b\n' "$1" "$2"; }
arch() { printf '## 2026-01-01 · K\n\n### L-%s · Alt\n- **Beobachtung:** b\n- **Regel:** r\n- **Status:** %s\n' "$1" "$2"; }
neu() { rm -rf "$T/r"; mkdir -p "$T/r/learnings"; offen 002 Titel 1 neu > "$T/r/LEARNINGS.md"; beleg 002 Titel > "$T/r/learnings/beobachtungen.md"; arch 001 verfallen > "$T/r/learnings/archiv.md"; }
lauf() { out=$(python3 "$P" "$T/r" 2>&1); rc=$?; }
chk() { n=$((n+1)); if [ "$rc" -eq "$2" ] && printf '%s' "$out" | grep -qF -- "$3"; then ok=$((ok+1)); echo "ok   $1"; else echo "FAIL $1 (rc=$rc)"; echo "$out"; fi; }
L() { echo "$T/r/LEARNINGS.md"; }; B() { echo "$T/r/learnings/beobachtungen.md"; }; A() { echo "$T/r/learnings/archiv.md"; }
G() { git -C "$T/r" -c user.name=t -c user.email=t@example.invalid -c commit.gpgsign=false -c tag.gpgsign=false "$@" >/dev/null 2>&1; }

neu; lauf; chk "1 gültig" 0 "OK: 1 offen, 1 im Archiv, 0 Fehler"
chk "2 ohne Tags: Frist ungeprüft" 0 "WARN keine Tags"
neu; offen 003 X 1 neu >> "$(L)"; lauf; chk "3 Beleg fehlt" 1 "L-003 fehlt in beobachtungen.md"
neu; beleg 003 X >> "$(B)"; lauf; chk "4 Regel-Eintrag fehlt" 1 "L-003 fehlt in LEARNINGS.md"
neu; arch 002 verfallen >> "$(A)"; lauf; chk "5 offen und archiviert" 1 "L-002 steht offen und im Archiv"
neu; offen 002 Titel 1 neu >> "$(L)"; lauf; chk "6 doppelte Nummer" 1 "L-002 doppelt"
neu; beleg 002 Anders > "$(B)"; lauf; chk "7 Titel weichen ab" 1 "Titel weichen ab"
neu; offen 002 Titel viele neu > "$(L)"; lauf; chk "8 Beobachtungen ohne Zahl" 1 "ohne Zahl"
neu; offen 002 Titel 1 verfallen > "$(L)"; lauf; chk "9 Status nicht neu" 1 "Status ist nicht neu"
neu; echo '- **Beobachtung:** b' >> "$(L)"; lauf; chk "10 Beobachtung in LEARNINGS" 1 "gehört nach beobachtungen.md"
neu; arch 001 neu > "$(A)"; lauf; chk "11 neu im Archiv" 1 "Status im Archiv ungültig"
neu; offen 002 Titel "2 (zweite)" neu > "$(L)"; lauf; chk "12 Regel-Kandidat" 0 "L-002 2 Beobachtungen: Kandidat"
neu; rm "$(B)"; lauf; chk "13 Datei fehlt" 2 "beobachtungen.md fehlt"
neu; sed -i.bak '/Regel/d' "$(A)"; lauf; chk "18 Regel fehlt im Archiv" 1 "L-001: Regel fehlt im Archiv"
neu; sed -i.bak '/Beobachtung/d' "$(A)"; lauf; chk "19 Beobachtung fehlt im Archiv" 1 "L-001: Beobachtung fehlt im Archiv"
neu; : > "$(A)"; lauf; chk "20 Lücke in den Nummern" 1 "L-001 fehlt in allen Dateien"
neu; : > "$(A)"; : > "$(B)"; : > "$(L)"; lauf; chk "21 alles leer" 1 "keine Einträge gefunden"
neu; sed -i.bak 's/2026-01-01/2026-02-02/' "$(B)"; lauf; chk "22 Datumsköpfe weichen ab" 1 "Datumsköpfe weichen ab"
neu; offen 03 X 1 neu >> "$(L)"; lauf; chk "23 zweistellige Nummer" 1 "Überschrift nicht lesbar"
neu; offen 002 Titel 1 "neu, übernommen §9" > "$(L)"; lauf; chk "24 gemischter Status" 1 "Status ist nicht neu"
neu; offen 002 Titel 1 "neu (ergänzt L-001)" > "$(L)"; lauf; chk "25 Status mit Zusatz" 0 "0 Fehler"
neu; G init; G add .; GIT_COMMITTER_DATE=2020-01-01T12:00:00Z G commit -m a; GIT_COMMITTER_DATE=2020-01-01T12:00:00Z G tag -a v1.0.0 -m a
offen 003 Y 1 neu >> "$(L)"; beleg 003 Y >> "$(B)"; lauf
chk "14 Frist ab erstem Release abgelaufen" 0 "WARN L-002 seit v1.0.0, Frist abgelaufen am 2020-01-31"
chk "15 noch nicht im Release" 0 "INFO L-003 in keinem Release-Tag"
G add .; G commit -m b; G tag v1.1.0; lauf
chk "16 späterer Tag startet die Frist nicht neu" 0 "WARN L-002 seit v1.0.0"
chk "17 frisches Release: Frist läuft" 0 "INFO L-003 seit v1.1.0, Frist bis"
echo "Selbsttest learnings-pruefen: $ok/$n"; [ "$ok" -eq "$n" ]
