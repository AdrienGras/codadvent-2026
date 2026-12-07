#!/usr/bin/env bash
# Vérifie la forme du résultat de la requête (pas les valeurs) :
#   - colonnes exactes, dans l'ordre de la consigne ;
#   - au moins une ligne ;
#   - au plus 3 elfes par atelier ;
#   - total_score décroissant à l'intérieur d'un atelier.
set -euo pipefail

db=$1 query=$2
out=$(sqlite3 -readonly -header -separator $'\t' "$db" < "$query")

awk -F'\t' '
  NR == 1 {
    want = "workshop\telf_name\ttotal_score\tlast_production_date"
    if ($0 != want) { printf "✗ colonnes : « %s »\n  attendu  : « %s »\n", $0, want; bad = 1; exit }
    next
  }
  {
    rows++
    n[$1]++
    if (n[$1] > 3) { printf "✗ plus de 3 elfes pour l’atelier « %s »\n", $1; bad = 1 }
    if (n[$1] > 1 && $3 + 0 > last[$1] + 0) {
      printf "✗ « %s » : total_score %s après %s (ordre non décroissant)\n", $1, $3, last[$1]; bad = 1
    }
    last[$1] = $3
  }
  END {
    if (!bad && rows == 0) { print "✗ aucune ligne"; bad = 1 }
    if (bad) exit 1
    printf "✓ forme correcte : %d lignes, %d ateliers\n", rows, length(n)
  }
' <<< "${out:-}"
