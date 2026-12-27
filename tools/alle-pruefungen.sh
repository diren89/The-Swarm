#!/usr/bin/env bash
# Startet alle Prüfungen des Repos parallel; dieselben laufen bei jedem Pull Request und auf main (.github/workflows/pruefen.yml).
# Aufruf:  bash tools/alle-pruefungen.sh      Exit: 0 = alle bestanden, 1 = mindestens eine gescheitert
set -u
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE
cd "$(dirname "$0")/.." || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
namen=(); pids=(); gestartet=" "
start() { local name=$1; shift; "$@" > "$T/$name" 2>&1 & pids+=("$!"); namen+=("$name"); gestartet="$gestartet$* "; }
start grundlast             bash tools/grundlast.sh
start version               python3 tools/version.py
start learnings             python3 tools/learnings-pruefen.py
start beispiele             bash tools/beispiele-pruefen.sh
start test-pruefen          bash tools/test-pruefen.sh
start test-skills-status    bash tools/test-skills-status.sh
start test-learnings        bash tools/test-learnings-pruefen.sh
start test-version          bash tools/test-version.sh
rc=0; i=0
for f in tools/test-*.sh tools/*-pruefen.sh tools/*-pruefen.py; do
  case "$gestartet" in *" $f "*) ;; *) rc=1; echo "FAIL $f wird hier nicht gestartet, bitte eintragen";; esac
done
while [ "$i" -lt "${#pids[@]}" ]; do
  name=${namen[$i]}
  if wait "${pids[$i]}"; then
    echo "OK   $name: $(tail -n 1 "$T/$name")"; grep '^WARN' "$T/$name"
  else
    rc=1; echo "FAIL $name:"; grep -vE '^(ok|OK|INFO) ' "$T/$name" | tail -n 40
  fi
  i=$((i+1))
done
if [ "$rc" -eq 0 ]; then echo "OK: ${#pids[@]} Prüfungen"; else echo "FAIL: ${#pids[@]} Prüfungen, siehe oben"; fi
exit "$rc"
