"""Compare generated sources with the two text files. Pass --write to regenerate.

This is a translator, outside Lean's trusted base. The .lean files are sufficient
for the build. Neither the decoding nor the choice of representatives is trusted.
"""
import argparse
import ast
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent
DIGITS = "0123456789abcdefghijklmnopqrstuv"
BASE = [0, 5, 30, 905]
generated = {}


def emit(name, deps, body):
    imports = "".join(f"import {dep}\n" for dep in deps)
    generated[name + ".lean"] = imports + "namespace Gray\n\n" + body + "\nend Gray\n"


def tag(s, h=3):
    if s[0] != "(":
        return "_E0+-".index(s[0]), s[1:]
    assert h > 0
    a, s = tag(s[1:], h - 1)
    b, s = tag(s, h - 1)
    assert s[0] == ")"
    return 5 + BASE[h] * a + b, s[1:]


def triples(route):
    out = []
    for i in range(0, len(route), 3):
        p, x, y = [int(c, 32) for c in route[i:i+3]]
        assert 2 <= p <= 15
        prefix = ",".join("true" if c == "1" else "false" for c in bin(p)[3:])
        out.append(f"([{prefix}],{x},{y})")
    return "[" + ",".join(out) + "]"


def table(name):
    rows = {}
    for line in (ROOT.parent / (name + ".txt")).read_text().splitlines():
        typ, pair, *routes = line.split()
        a, b = [int(c, 32) for c in pair]
        k, tail = tag(typ)
        assert not tail
        item = f"({a},{b},[" + ",".join(map(triples, routes)) + "])"
        rows.setdefault(k, []).append(item)

    def lookup(keys):
        if len(keys) == 1:
            return f"(if k == {keys[0]} then {name}{keys[0]} else [])"
        i = len(keys) // 2
        return f"(if k < {keys[i]} then {lookup(keys[:i])} else {lookup(keys[i:])})"

    s = "".join(f"def {name}{k} : List Claim := [\n  " +
                ",\n  ".join(v) + "]\n" for k, v in rows.items())
    s += f"\ndef {name} : Table := fun k =>\n  " + lookup(sorted(rows)) + "\n"
    emit(name.title(), ["Replay"], s)


def round_trip(name):
    # Read back the Lean literals. Different claims can be grouped by tag.
    def decode(k, h=3):
        if k < 5:
            return "_E0+-"[k]
        left, right = divmod(k-5, BASE[h])
        return "(" + decode(left, h-1) + decode(right, h-1) + ")"

    def encode(route):
        result = ""
        for bits, x, y in route:
            p = 1
            for b in bits:
                p = p*2 + b
            result += DIGITS[p] + DIGITS[x] + DIGITS[y]
        return result

    text = (ROOT / (name.title() + ".lean")).read_text()
    lines = []
    pattern = rf"def {name}(\d+) : List Claim := (.*?)(?=\ndef |\n\ndef )"
    for k, data in re.findall(pattern, text, re.S):
        claims = ast.literal_eval(data.replace("true", "True").replace("false", "False"))
        for x, y, routes in claims:
            lines.append(" ".join([decode(int(k)), DIGITS[x] + DIGITS[y], *map(encode, routes)]))
    original = (ROOT.parent / (name + ".txt")).read_text().splitlines()
    assert sorted(lines) == sorted(original)
    print(name, len(lines), "claims round-tripped")


def clocks(period):
    reps = {}
    for x in range(9*period+8):
        key = tuple(max(0, x-j*(period-1)) % period == 1 for j in range(8))
        reps.setdefault(key, x)
    return list(reps.values())


def direct(period):
    t = "two 16" if period == 4 else "many 8"
    xs = clocks(period)
    end = 9*period + 7
    deps = ["Slice"]
    steps = []
    a = 0
    while a < end:
        n = min(8 if a == 0 else 3, end-a)
        m = f"S{period:02d}r{a:03d}"
        emit(m, ["Two" if period == 4 else "Many"], f"""set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
theorem {m} : (List.range' {a} {n}).all (row {t} {period} {xs}) = true := by decide +kernel
""")
        deps.append(m)
        steps.extend([f"  by_cases h{a} : s < {a+n}",
                      f"  · exact slice _ {a} {n} {m} s (by omega) h{a}"])
        a += n
    g = f"Grid{period:02d}"
    emit(g, deps, f"""set_option maxHeartbeats 3000000
theorem {g} : Grid {period} {xs} (fun top t => passes {t} top t = true) := by
  apply rows
  intro s hs
  change s ≤ {end-1} at hs
""" + "\n".join(steps) + "\n  omega\n")


def shared():
    # Theorems Source through Transfer validate the reference codes.
    seen, extra, refs = {}, [], {}
    for period in range(9, 19):
        refs[period] = []
        for r in range(9*period + 7):
            pulses = tuple(max(0, 1+r-d-(period-1)*j) % period == 1
                           for j in range(8) for d in range(8))
            key = r % 2, min(r, 7), pulses
            if key not in seen:
                seen[key] = 200*period+r
                if period > 10:
                    extra.append(seen[key])
            refs[period].append(seen[key])
    chunks = []
    for off in range(0, len(extra), 3):
        name = f"Extra{off:02d}"
        rows = extra[off:off+3]
        emit(name, ["Profiles"], f"""def {name}Rows : List Nat := {rows}
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem {name} : {name}Rows.all samples = true := by decide +kernel
""")
        chunks.append(name)
    emit("Extras", chunks,
         "def extras : List Nat := " + " ++ ".join(m+"Rows" for m in chunks)
         + "\n\ntheorem extrasOK : extras.all samples = true := by\n  simp only [extras, List.all_append,\n    "
         + ", ".join(chunks) + ", Bool.and_self]\n")
    for k in range(11, 19):
        emit(f"Map{k}", ["Transfer"], f"""def refs{k} : List Nat := {refs[k]}
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096
theorem Map{k} : mapped {k} refs{k} = true := by decide +kernel
""")
        emit(f"Grid{k}", [f"Map{k}"], f"""theorem Grid{k} : Grid {k} (basis {k}) (fun top t => passes many 8 top t = true) :=
  transfer (L := {k}) (by decide) (by decide) Map{k}
""")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="replace the generated modules")
    options = parser.parse_args()
    for name in ("two", "many"):
        table(name)
    for k in range(4, 19):
        m = f"Clocks{k:02d}"
        emit(m, ["Pattern"], f"""set_option maxHeartbeats 3000000
theorem {m} : clockCover {k} {clocks(k)} = true := by decide +kernel
""")
        if k <= 10:
            direct(k)
    shared()
    for filename, expected in generated.items():
        path = ROOT / filename
        if options.write:
            path.write_text(expected)
        elif path.read_text() != expected:
            raise SystemExit("Mismatch in " + filename)
    for name in ("two", "many"):
        round_trip(name)
    print(len(generated), "generated modules checked")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run Python with assertions enabled")
    main()
