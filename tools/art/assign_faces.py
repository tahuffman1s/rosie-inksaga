#!/usr/bin/env python3
"""Gives every [npc] without a portrait one of crowd.py's, for its map sprite: writes a
`face = ` line under its `sprite = ` line. Whoever has a face already keeps it, so run it
after writing new people. Kinds that may be men or women are told apart by the words of
their own script and name; correct a wrong guess by editing the line."""
import glob, os, re, sys, zlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from crowd import KINDS

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "data")
EITHER = {k for k, (n, _) in KINDS.items() if n == 8}
WOMAN = re.compile(r"\b(Mother|Sister|Dame|Lady|Widow|Goodwife|Mistress|Aunt|Gran|Granny|Grandmother|Madam|Mrs|Queen|Abbess|Matron|Woman|Girl|Daughter|Wife)\b")
MAN = re.compile(r"\b(Father|Brother|Ser|Sir|Lord|Uncle|Old Man|Master|Mister|Grandfather|King|Abbot|Man|Boy|Son|Husband)\b")

# First names (and trades) whose gender their own script does not show.
WOMEN = set("""Josune Aldith Annic Bess Aggie Zari Hester Maud Ammeline Issa Clemence Clemency Dorcas Eydis
Amaranth Linnet Golrokh Greta Hetty Homa Yusra Marian Mahin Mam Meg Marigold Oonagh Ottoline Thessaly Nell
Niloufar Prudence Ruth Sabel Sal Mabel Sif Alfhild Tansy Tamsel Ines Yasmin Zeynab Hild Hag Poll Kestrel
Sib""".split())
MEN = {"Omid", "Benedick"}


def sex(name, text):
    words = set(re.findall(r"\w+", name))
    if words & MEN:
        return "m"
    if words & WOMEN:
        return "f"
    if WOMAN.search(name):
        return "f"
    if MAN.search(name):
        return "m"
    # Narration speaks of whoever stands there; what is said is of others, and counts less.
    she = he = 0
    for line in text.splitlines():
        w = 4 if line.strip().startswith("*") else 1
        she += w * len(re.findall(r"\b(she|her|hers|herself)\b", line, re.I)) if w == 4 else 0
        he += w * len(re.findall(r"\b(he|him|his|himself)\b", line, re.I)) if w == 4 else 0
    if she != he:
        return "f" if she > he else "m"
    first = name.split()[0].lower() if name.split() else ""
    return "f" if re.search(r"(a|ia|elle|ette|wen|lyn|ys|ie)$", first) and len(name.split()) <= 2 else "m"


done = 0
for path in sorted(glob.glob(os.path.join(ROOT, "**", "*.*"), recursive=True)):
    if path.endswith(".spr"):
        continue
    src = open(path).read()
    out = []
    for block in re.split(r"^(?=\[)", src, flags=re.M):
        m = re.match(r"\[npc (\S+)\]", block)
        headtext = block.split("script:")[0]
        s = re.search(r"^sprite = char\.(\S+)$", headtext, re.M)
        if m and s and not re.search(r"^face = ", headtext, re.M):
            kind = s[1]
            if kind in KINDS:
                n = KINDS[kind][0]
                name = re.search(r"^name = (.*)$", headtext, re.M)
                # The same person in another place (hlm_reeve, hlm_reeve_night) looks the same.
                key = zlib.crc32((name[1] if name else m[1]).encode())
                k = key % n
                if kind in EITHER:
                    k = key % 4 + (4 if sex(name[1] if name else "", block) == "f" else 0)
                face = f"face.folk.{kind}.{k}"
            else:
                face = f"face.{kind}"
            block = block.replace(s[0] + "\n", f"{s[0]}\nface = {face}\n", 1)
            done += 1
        out.append(block)
    new = "".join(out)
    if new != src:
        open(path, "w").write(new)
print(done, "faces given")
