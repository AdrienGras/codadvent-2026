#!/usr/bin/env bash
# Débogage « print » d'un programme Brainfuck, ligne de source par ligne de source.
#
# Usage : ./trace.sh [-n MAX] [programme.bf] < entrée
#   -n MAX   s'arrête après MAX lignes de trace (0 = pas de limite, par défaut)
#
# Affiche l'entrée, puis une ligne de trace chaque fois que l'exécution quitte une ligne
# du source (une boucle tenue sur une seule ligne compte pour une étape), puis la sortie.
# Mêmes conventions que `make run` : cases d'un octet, « , » range 0 en fin d'entrée,
# le programme s'arrête au premier « ! » (comme beef).
set -euo pipefail

max=0
while getopts "n:h" opt; do
  case $opt in
    n) max=$OPTARG ;;
    *) sed -n '2,10s/^# \{0,1\}//p' "$0"; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
program=${1:-codadvent.bf}
[ -f "$program" ] || { echo "programme introuvable : $program" >&2; exit 2; }

read -r -d '' TRACER <<'PY' || true
import sys

program_path, max_steps = sys.argv[1], int(sys.argv[2])
source = open(program_path, encoding="utf-8").read()
data = sys.stdin.buffer.read()

# Instructions avec leur numéro de ligne ; on s'arrête au premier « ! » comme beef
code, lines, line = [], [], 1
for ch in source:
    if ch == "!":
        print(f"⚠ « ! » ligne {line} : la suite du fichier est ignorée (comme dans beef)")
        break
    if ch == "\n":
        line += 1
    elif ch in "+-<>[],.":
        code.append(ch)
        lines.append(line)

# Appariement des crochets
jump, stack = {}, []
for i, ch in enumerate(code):
    if ch == "[":
        stack.append(i)
    elif ch == "]":
        if not stack:
            sys.exit(f"« ] » sans « [ » ligne {lines[i]}")
        j = stack.pop()
        jump[i], jump[j] = j, i
if stack:
    sys.exit(f"« [ » jamais fermé ligne {lines[stack[-1]]}")

code_of_line = {}
for ch, ln in zip(code, lines):
    code_of_line[ln] = code_of_line.get(ln, "") + ch

def show_byte(b):
    if b == 32:
        return "␠"
    return chr(b) if 32 < b < 127 else f"\\x{b:02x}"

def show_tape(tape, ptr):
    cells = []
    for i, v in enumerate(tape):
        txt = str(v) + (f"'{chr(v)}'" if 32 < v < 127 else "")
        cells.append(f"<{txt}>" if i == ptr else txt)
    return "[" + " ".join(cells) + "]"

print(f"── Entrée ({len(data)} octet{'s' if len(data) > 1 else ''}) ──")
print(data.decode("utf-8", errors="replace"))
print()
print("── Exécution ──")
width = max((len(c) for c in code_of_line.values()), default=0)
width = min(width, 40)
print(f"{'étape':>6}  {'ligne':>5}  {'code':<{width}}  bande (case courante entre < >)  → sortie de l'étape")

tape, ptr, pc, pos = [0], 0, 0, 0
out, step_out = bytearray(), bytearray()
step = 0

def emit(ln, note=""):
    global step, step_out
    step += 1
    src = code_of_line[ln]
    if len(src) > width:
        src = src[: width - 1] + "…"
    shown = "".join(show_byte(b) for b in step_out)
    print(f"{step:>6}  L{ln:<4}  {src:<{width}}  {show_tape(tape, ptr)}" + (f"  → {shown}" if step_out else "") + note)
    step_out = bytearray()
    return max_steps and step >= max_steps

while pc < len(code):
    ch, here, note = code[pc], lines[pc], ""
    if ch == "+":
        tape[ptr] = (tape[ptr] + 1) % 256
    elif ch == "-":
        tape[ptr] = (tape[ptr] - 1) % 256
    elif ch == ">":
        ptr += 1
        if ptr == len(tape):
            tape.append(0)
    elif ch == "<":
        if ptr == 0:
            sys.exit(f"pointeur sous la case 0 ligne {lines[pc]}")
        ptr -= 1
    elif ch == ",":
        tape[ptr] = data[pos] if pos < len(data) else 0
        pos += 1
    elif ch == ".":
        out.append(tape[ptr])
        step_out.append(tape[ptr])
    elif ch == "[" and tape[ptr] == 0:
        pc = jump[pc]
        if lines[pc] != here:
            note = f"  (case à 0 : boucle sautée jusqu'au ] ligne {lines[pc]})"
    elif ch == "]" and tape[ptr] != 0:
        pc = jump[pc]
        if lines[pc] != here:
            note = f"  (case non nulle : retour au [ ligne {lines[pc]})"
    next_pc = pc + 1
    if next_pc >= len(code) or lines[next_pc] != here:
        if emit(here, note):
            print(f"… arrêt après {step} étapes (-n {max_steps})")
            break
    pc = next_pc

print()
print(f"── Sortie ({len(out)} octet{'s' if len(out) > 1 else ''}) ──")
sys.stdout.flush()
sys.stdout.buffer.write(bytes(out))
print()
PY

exec python3 -I -c "$TRACER" "$program" "$max"
