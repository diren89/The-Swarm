#!/usr/bin/env python3
"""Prüft oder setzt die Versionsnummer in allen Dateien, die sie nennen (nur Standardbibliothek).

Aufruf:  python3 tools/version.py [--wurzel ORDNER]                prüft, ändert nichts
         python3 tools/version.py --setzen X.Y.Z [--wurzel ORDNER] ersetzt die alte Nummer, setzt den Stand im Manifest auf heute
Maßgeblich ist die Versionszeile in KERN.md. CHANGELOG.md schreibt der Mensch oder Agent selbst; die Prüfung
verlangt dort als obersten Eintrag dieselbe Version mit demselben Datum wie der Stand im Manifest.
Exit:    0 = einheitlich, 1 = Abweichung, 2 = Aufruf falsch oder Datei fehlt.
"""
import argparse
import datetime
import os
import re
import sys

DATEIEN = ["AGENTS.md", "ANLEITUNG.md", "KERN.md", "MANIFEST.md", "README.md", "llms.txt", "prompts/copilot.md", "prompts/import.md"]
# Historische Angaben („Seit Version 2.0.0“) bleiben beim Prüfen und Setzen unberührt
FEST = re.compile(r"[Ss]eit Version $")
# Versionsnummer, aber kein Abschnitt (§5.1.1, „### 5.1.1“), kein Datum (26.12.2026) und keine IP-Adresse
NUMMER = re.compile(r"(?<![§\d.])(?<!### )\d+\.\d+\.\d{1,3}(?![\d]|\.\d)")
# Links auf einen Stand des Repos; [1] ist Tag oder Zweig
LINK = re.compile(r"(?:githubusercontent\.com/[^/\s]+/The-Swarm/|The-Swarm/(?:blob|raw|tree|archive)/|The-Swarm/(?=(?:main|HEAD)/))"
                  r"((?:refs/(?:heads|tags)/)?[^/\s)>`\"]+)")
STAND = re.compile(r"(Stand )(\d{2})\.(\d{2})\.(\d{4})")

p = argparse.ArgumentParser(add_help=True)
p.add_argument("--setzen", metavar="X.Y.Z")
p.add_argument("--wurzel", default=os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
a = p.parse_args()


def lesen(name):
    try:
        with open(os.path.join(a.wurzel, name), encoding="utf-8", newline="") as f:
            return f.read()
    except FileNotFoundError:
        print(f"FAIL {name} fehlt")
        sys.exit(2)


texte = {n: lesen(n) for n in DATEIEN}
changelog = lesen("CHANGELOG.md")
m = re.search(r"(?m)^Version (\d+\.\d+\.\d+) ", texte["KERN.md"])
if not m:
    print("FAIL KERN.md: Versionszeile fehlt")
    sys.exit(1)
version = m[1]


def fest(text, pos):
    return bool(FEST.search(text[max(0, pos - 20):pos]))


if a.setzen is not None:
    if not re.fullmatch(r"\d+\.\d+\.\d+", a.setzen):
        print("FAIL Version im Format X.Y.Z angeben")
        sys.exit(2)
    for name, text in texte.items():
        zahl = 0

        def ersetzen(t):
            global zahl
            if t[0] != version or fest(text, t.start()):
                return t[0]
            zahl += 1
            return a.setzen

        neu = NUMMER.sub(ersetzen, text)
        if name == "MANIFEST.md":
            neu = STAND.sub(lambda t: t[1] + datetime.date.today().strftime("%d.%m.%Y"), neu, count=1)
        if neu != text:
            with open(os.path.join(a.wurzel, name), "w", encoding="utf-8", newline="") as f:
                f.write(neu)
        texte[name] = neu
        print(f"INFO {name}: {zahl} Stellen {version} -> {a.setzen}")
    version = a.setzen

fehler, stellen = [], 0
for name, text in texte.items():
    treffer = 0
    for t in NUMMER.finditer(text):
        zeile = text.count("\n", 0, t.start()) + 1
        if t[0] == version:
            treffer += 1
        elif not fest(text, t.start()):
            fehler.append(f"{name}:{zeile}: {t[0]} statt {version}")
    if not treffer:
        fehler.append(f"{name}: nennt Version {version} nicht")
    stellen += treffer
    for t in LINK.finditer(text):
        if re.sub(r"\.(zip|tar\.gz)$", "", t[1]) in (f"v{version}", f"refs/tags/v{version}"):
            continue
        fehler.append(f"{name}:{text.count(chr(10), 0, t.start()) + 1}: Link auf {t[1]} statt Release-Tag")
c = re.search(r"(?m)^## (\d+\.\d+\.\d+) · (\d{4}-\d{2}-\d{2})", changelog)
s = STAND.search(texte["MANIFEST.md"])
if not c or c[1] != version:
    fehler.append(f"CHANGELOG.md: oberster Eintrag ist {c[1] if c else 'nicht lesbar'}, erwartet {version}")
elif not s or f"{s[4]}-{s[3]}-{s[2]}" != c[2]:
    fehler.append(f"MANIFEST.md: Stand passt nicht zum Datum im CHANGELOG ({c[2]})")
for f in fehler:
    print("FAIL " + f)
print(f"{'FAIL' if fehler else 'OK'}: Version {version}, {stellen} Stellen in {len(DATEIEN)} Dateien, {len(fehler)} Fehler")
sys.exit(1 if fehler else 0)
