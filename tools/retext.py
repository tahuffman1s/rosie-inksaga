#!/usr/bin/env python3
"""Changes the words of the game and nothing else (docs/VOICE.md says how they should sound).

    tools/retext.py list FILE            every line with text: number, kind, text
    tools/retext.py apply FILE PATCH     put new words in; all or nothing
    tools/retext.py check FILE PATCH     the same without writing

PATCH has a line `NUMBER<TAB>new text` for each line to change; numbers are those of FILE
as it is now. Give only the words: the speaker, `*`, quotes of an answer or a sign, and
conditions are kept. `NUMBER<TAB>-` takes a spoken or narrated line out (only where another
statement of the same block is left)."""
import re, sys

PATS = [
    ("say", re.compile(r'^(\s+(?:"[^"]*"|[a-z][\w.]*):\s+)(.*?)()\s*$')),
    ("tell", re.compile(r'^(\s+\*\s+)(.*?)()\s*$')),
    ("answer", re.compile(r'^(\s+")([^"]*(?:"(?! if |\s*$)[^"]*)*)("(?:\s+if\s.*)?)\s*$')),
    ("stage", re.compile(r'^(stage \d+ = )(.*?)()\s*$')),
    ("desc", re.compile(r'^(desc = )(.*?)()\s*$')),
    ("sign", re.compile(r'^(\S = sign ")(.*)(".*)$')),
    ("sign", re.compile(r'^(f\d+ = sign ")(.*)(".*)$')),
]


def parse(line):
    for kind, p in PATS:
        m = p.match(line)
        if m and not re.match(r"^\s*(script|grid):\s*$", line):
            return kind, m[1], m[2], m[3]
    return None


def indent(s):
    return len(s) - len(s.lstrip())


def main():
    cmd, path = sys.argv[1:3]
    lines = open(path, encoding="utf-8").read().split("\n")
    if cmd == "list":
        for i, l in enumerate(lines, 1):
            t = parse(l)
            if t:
                print(f"{i}\t{t[0]}\t{t[2]}")
        return
    errs, new, gone = [], list(lines), set()
    for k, row in enumerate(open(sys.argv[3], encoding="utf-8").read().split("\n"), 1):
        if not row.strip():
            continue
        num, tab, text = row.partition("\t")
        if not tab or not num.strip().isdigit() or not 1 <= int(num) <= len(lines):
            errs.append(f"patch line {k}: expected NUMBER<TAB>text")
            continue
        n, text = int(num) - 1, text.strip()
        t = parse(lines[n])
        if not t:
            errs.append(f"{num}: this line has no text: {lines[n].strip()[:60]!r}")
            continue
        kind, a, old, b = t
        if text == "-":
            if kind not in ("say", "tell"):
                errs.append(f"{num}: only spoken and narrated lines can be taken out")
            gone.add(n)
            continue
        if not text or "\t" in text:
            errs.append(f"{num}: empty, or a tab in it")
        if sorted(re.findall(r"\{\w+\}", old)) and "{" in text and not set(re.findall(r"\{[^}]*\}", text)) <= {"{wren}", "{gold}"}:
            errs.append(f"{num}: only {{wren}} and {{gold}} can be used")
        if kind in ("answer",) and '"' in text:
            errs.append(f"{num}: no double quotes inside an answer")
        if kind == "sign" and '"' in text and '"' not in old:
            errs.append(f"{num}: no double quotes inside a sign")
        if len(text) > max(len(old) * 1.6, len(old) + 60):
            errs.append(f"{num}: much longer than it was ({len(old)} to {len(text)} characters)")
        new[n] = a + text + b
        again = parse(new[n])
        if not again or again[0] != kind or again[2] != text:
            errs.append(f"{num}: would be read as something else: {new[n].strip()[:70]!r}")
    # A block must keep a statement.
    for n in sorted(gone):
        d, ok = indent(lines[n]), False
        for step in (1, -1):
            i = n + step
            while 0 <= i < len(lines):
                if lines[i].strip() and not lines[i].strip().startswith("#"):
                    if indent(lines[i]) < d:
                        break
                    if indent(lines[i]) == d and i not in gone and not re.match(r"\s*(elif|else)\b", lines[i]):
                        ok = True
                        break
                i += step
            if ok:
                break
        if not ok:
            errs.append(f"{n + 1}: the block would be empty without this line")
    if errs:
        print("\n".join(errs[:60]))
        print(f"{len(errs)} errors; nothing written")
        sys.exit(1)
    if cmd == "apply":
        open(path, "w", encoding="utf-8").write("\n".join(l for i, l in enumerate(new) if i not in gone))
    print(f"{path}: fine")


if __name__ == "__main__":
    main()
