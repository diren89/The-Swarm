#!/usr/bin/env python3
"""Prüft die Learnings-Dateien und nennt die Verfallsfristen (nur lesend, nur Standardbibliothek).

Aufruf:  python3 tools/learnings-pruefen.py [WURZEL]      (Standard: Ordner über tools/)
Prüft:   LEARNINGS.md und learnings/beobachtungen.md haben dieselben Nummern, Titel und Datumsköpfe; jede Nummer gibt es
         genau einmal, auch gegenüber learnings/archiv.md, ohne Lücke ab L-001; Pflichtfelder; offen nur Status `neu`, im Archiv nie `neu`.
Frist:   30 Tage ab dem ersten Release-Tag, dessen LEARNINGS.md den Eintrag enthält (MANIFEST §9.1), nur bei einer
         Beobachtung. Ohne Tags im Klon (`git fetch --tags`) ist die Frist ungeprüft.
Exit:    0 = in Ordnung (WARN möglich), 1 = Fehler, 2 = Datei fehlt.
"""
import datetime
import math
import os
import re
import subprocess
import sys

TAGE, RICHTWERT = 30, 3000
root = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
fehler = []


def lesen(name):
    try:
        with open(os.path.join(root, name), encoding="utf-8") as f:
            return f.read()
    except FileNotFoundError:
        print(f"FAIL {name} fehlt")
        sys.exit(2)


def eintraege(name, text):
    """{Nummer: (Titel, {Feld: Wert}, Datumskopf)}; doppelte Nummern sind ein Fehler."""
    out, kopf = {}, ""
    for block in re.split(r"(?m)^(?=#{2,3} )", text):
        m = re.match(r"### (L-\d{3,}) · (.+)", block)
        if block.startswith("## "):
            kopf = block.splitlines()[0].strip()
        if not m:
            if block.startswith("### "):
                fehler.append(f"{name}: Überschrift nicht lesbar: {block.splitlines()[0]}")
            continue
        if m[1] in out:
            fehler.append(f"{name}: {m[1]} doppelt")
        out[m[1]] = (m[2].strip(), dict(re.findall(r"(?m)^- \*\*(.+?):\*\* *(.*)$", block)), kopf)
    return out


def git(*args):
    r = subprocess.run(["git", "-C", root, *args], capture_output=True, text=True, encoding="utf-8")
    return r.stdout if r.returncode == 0 else ""


text = lesen("LEARNINGS.md")
offen = eintraege("LEARNINGS.md", text)
belege = eintraege("beobachtungen.md", lesen("learnings/beobachtungen.md"))
archiv = eintraege("archiv.md", lesen("learnings/archiv.md"))

for n in sorted(offen.keys() ^ belege.keys()):
    fehler.append(f"{n} fehlt in {'beobachtungen.md' if n in offen else 'LEARNINGS.md'}")
for n in sorted((offen.keys() | belege.keys()) & archiv.keys()):
    fehler.append(f"{n} steht offen und im Archiv")
nummern = {int(n[2:]) for n in offen.keys() | belege.keys() | archiv.keys()}
if not nummern:
    fehler.append("keine Einträge gefunden")
for i in sorted(set(range(1, max(nummern, default=0) + 1)) - nummern):
    fehler.append(f"L-{i:03d} fehlt in allen Dateien")
for n, (titel, felder, kopf) in offen.items():
    if n in belege and belege[n][0] != titel:
        fehler.append(f"{n}: Titel weichen ab")
    if n in belege and belege[n][2] != kopf:
        fehler.append(f"{n}: Datumsköpfe weichen ab")
    if not felder.get("Regel"):
        fehler.append(f"{n}: Regel fehlt")
    if not re.match(r"[1-9]", felder.get("Beobachtungen", "")):
        fehler.append(f"{n}: Beobachtungen ohne Zahl")
    if not re.fullmatch(r"neu( \(.+\))?", felder.get("Status", "").strip()):
        fehler.append(f"{n}: Status ist nicht neu")
    if "Beobachtung" in felder:
        fehler.append(f"{n}: Beobachtung gehört nach beobachtungen.md")
for n, (_, felder, _) in belege.items():
    if not felder.get("Beobachtung"):
        fehler.append(f"{n}: Beobachtung fehlt")
for n, (_, felder, _) in archiv.items():
    for feld in ("Beobachtung", "Regel"):
        if not felder.get(feld):
            fehler.append(f"{n}: {feld} fehlt im Archiv")
    if not re.match(r"übernommen §|verfallen|verworfen: ", felder.get("Status", "")):
        fehler.append(f"{n}: Status im Archiv ungültig")

erster = {}
for zeile in git("for-each-ref", "refs/tags/v*", "--sort=creatordate", "--format=%(refname) %(creatordate:short)").splitlines():
    ref, tag = zeile.split()
    for n in re.findall(r"(?m)^### (L-\d+)", git("show", f"{ref}:LEARNINGS.md")):
        erster.setdefault(n, (ref.rsplit("/", 1)[1], datetime.date.fromisoformat(tag)))
heute = datetime.date.today()
for n in sorted(offen):
    zahl = re.match(r"\d+", offen[n][1].get("Beobachtungen", ""))
    if zahl and int(zahl[0]) >= 2:
        print(f"INFO {n} {zahl[0]} Beobachtungen: Kandidat für eine Regel")
    elif not erster:
        continue
    elif n not in erster:
        print(f"INFO {n} in keinem Release-Tag dieses Klons, Frist läuft nicht")
    else:
        ref, tag = erster[n]
        ende = tag + datetime.timedelta(days=TAGE)
        print(f"{'WARN' if heute > ende else 'INFO'} {n} seit {ref}, Frist {'abgelaufen am' if heute > ende else 'bis'} {ende}")
if not erster:
    print("WARN keine Tags im Klon: Fristen ungeprüft")

tokens = math.ceil(len(text) / 3.5)
print(f"{'WARN' if tokens > RICHTWERT else 'INFO'} LEARNINGS.md {tokens} Tokens (Richtwert {RICHTWERT})")
for f in fehler:
    print("FAIL " + f)
print(f"{'FAIL' if fehler else 'OK'}: {len(offen)} offen, {len(archiv)} im Archiv, {len(fehler)} Fehler")
sys.exit(1 if fehler else 0)
