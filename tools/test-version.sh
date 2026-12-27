#!/usr/bin/env bash
# Selbsttest version.py an einer Kopie der echten Dateien im Temp-Ordner. Aufruf: bash tools/test-version.sh
set -u
R="$(cd "$(dirname "$0")/.." && pwd)"; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
ok=0; n=0
neu() { rm -rf "$T/r"; mkdir -p "$T/r/prompts"; for f in AGENTS.md ANLEITUNG.md KERN.md MANIFEST.md README.md llms.txt CHANGELOG.md prompts/copilot.md prompts/import.md; do cp "$R/$f" "$T/r/$f"; done; }
lauf() { out=$(python3 "$R/tools/version.py" --wurzel "$T/r" "$@" 2>&1); rc=$?; }
chk() { n=$((n+1)); if [ "$rc" -eq "$2" ] && printf '%s' "$out" | grep -qF -- "$3"; then ok=$((ok+1)); echo "ok   $1"; else echo "FAIL $1 (rc=$rc)"; echo "$out"; fi; }
V=$(sed -n 's/^Version \([0-9.]*\) .*/\1/p' "$R/KERN.md")

neu; lauf; chk "1 Ausgangsstand einheitlich" 0 "OK: Version $V"
neu; sed -i.bak "s#The-Swarm/v$V/LEARNINGS#The-Swarm/v1.2.3/LEARNINGS#" "$T/r/README.md"; lauf; chk "2 ein Link auf alter Version" 1 "1.2.3 statt $V"
neu; sed -i.bak "s#The-Swarm/v$V/KERN#The-Swarm/main/KERN#" "$T/r/llms.txt"; lauf; chk "3 Link auf main" 1 "Link auf main statt Release-Tag"
neu; sed -i.bak "s/$V/ohne/g" "$T/r/AGENTS.md"; lauf; chk "4 Datei nennt die Version nicht" 1 "AGENTS.md: nennt Version"
neu; sed -i.bak "s/^Version $V /Version 9.9.9 /" "$T/r/KERN.md"; lauf; chk "5 nur KERN geändert" 1 "FAIL: Version 9.9.9"
neu; sed -i.bak "s/Stand [0-9.]* /Stand 01.01.2020 /" "$T/r/MANIFEST.md"; lauf; chk "6 Stand passt nicht zum CHANGELOG" 1 "Stand passt nicht"
neu; lauf --setzen 9.8.7; chk "7 Setzen ohne CHANGELOG-Eintrag bleibt FAIL" 1 "oberster Eintrag ist $V, erwartet 9.8.7"
printf '# Changelog\n\n## 9.8.7 · %s\n' "$(date +%Y-%m-%d)" > "$T/r/CHANGELOG.md"; lauf; chk "8 mit CHANGELOG-Eintrag einheitlich" 0 "OK: Version 9.8.7"
out=$(cat "$T/r"/*.md "$T/r"/llms.txt "$T/r"/prompts/*.md | sed "s/[Ss]eit Version $V//g" | grep -cF "$V"); rc=0; chk "9 keine alte Nummer übrig (außer „seit Version“)" 0 "0"
out=$(cat "$T/r/ANLEITUNG.md"); chk "10 feste Nummer bleibt" 0 "Seit Version 2.0.0"
neu; lauf --setzen 3.0; chk "11 falsches Format" 2 "Format X.Y.Z"; lauf; chk "11 danach nichts geändert" 0 "OK: Version $V"
neu; rm "$T/r/llms.txt"; lauf; chk "12 Datei fehlt" 2 "llms.txt fehlt"
i=12
for l in github.com/diren89/The-Swarm/tree/main github.com/diren89/The-Swarm/archive/refs/heads/main.zip github.com/diren89/The-Swarm/blob/zweig/KERN.md raw.githubusercontent.com/diren89/The-Swarm/HEAD/KERN.md raw.githubusercontent.com/diren89/The-Swarm/refs/heads/main/KERN.md raw.githubusercontent.com/diren89/The-Swarm/v2.7/KERN.md; do
  i=$((i+1)); neu; echo "https://$l" >> "$T/r/README.md"; lauf; chk "$i Link $l" 1 "statt Release-Tag"
done
neu; echo "https://github.com/diren89/The-Swarm/archive/refs/tags/v$V.zip https://github.com/diren89/The-Swarm/pulls" >> "$T/r/README.md"; lauf; chk "19 Tag-Archiv und andere Seiten erlaubt" 0 "OK: Version $V"
neu; lauf --setzen ""; chk "20 leere Version" 2 "Format X.Y.Z"
neu; echo "Seit Version $V gibt es Y." >> "$T/r/README.md"; lauf --setzen 9.8.7; out=$(cat "$T/r/README.md"); rc=0; chk "21 historische Angabe bleibt" 0 "Seit Version $V gibt es Y."
echo "Selbsttest version: $ok/$n"; [ "$ok" -eq "$n" ]
