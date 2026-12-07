#!/usr/bin/env bash
# Vérifie que le job de sauvegarde est actif et bien réglé, sans lancer backup.sh.
#   verify.sh [chemin/vers/backup.sh]   (défaut : ./backup.sh)
set -uo pipefail
source "$(dirname "$(realpath "$0")")/lib.sh"

failures=0
pass() { echo "  ✔ $1"; }
fail() { echo "  ✘ $1${2:+ ($2)}"; failures=$((failures + 1)); }

script=$(resolve_script "${1:-./backup.sh}") || exit 1
dir=$(dirname "$script")
owner=$(stat -c %U "$script")
echo "Vérification du job de sauvegarde de $script"

if pgrep -x 'crond|cron' >/dev/null; then pass "le démon cron tourne"
else fail "le démon cron tourne" "aucun processus cron ou crond"; fi

mapfile -t jobs < <(active_jobs "$script")
if [ "${#jobs[@]}" -ne 1 ]; then
    fail "un seul job actif lance le script" "${#jobs[@]} trouvé(s)"
    exit 1
fi
pass "un seul job actif lance le script"

file=${jobs[0]%%:*}
rest=${jobs[0]#*:}
lineno=${rest%%:*}
entry=${rest#*:}

# Les tables système (/etc/crontab, /etc/cron.d) ont un champ utilisateur, pas celles des utilisateurs.
read -r minute hour dom month dow user cmd <<<"$entry"
case $file in
    /etc/crontab | /etc/cron.d/*) ;;
    *) cmd="$user $cmd"; user=$(stat -c %U "$file") ;;
esac

if [ "$minute $hour $dom $month $dow" = "0 6 * * *" ]; then pass "planifié tous les jours à 6h00"
else fail "planifié tous les jours à 6h00" "$minute $hour $dom $month $dow"; fi

# Dernière valeur de CRON_TZ définie avant la ligne du job.
tz=$(head -n "$lineno" "$file" | sed -n 's/^[[:space:]]*CRON_TZ[[:space:]]*=[[:space:]]*//p' | tail -n 1)
if [ "$tz" = UTC ]; then pass "heure exprimée en UTC (CRON_TZ=UTC)"
else fail "heure exprimée en UTC (CRON_TZ=UTC)" "CRON_TZ=${tz:-non défini}"; fi

if [ "$user" = "$owner" ]; then pass "tourne sous le propriétaire du script ($owner)"
else fail "tourne sous le propriétaire du script ($owner)" "$user"; fi

if [[ $cmd == "cd $dir && ./$(basename "$script") "* || $cmd == "cd $dir && $script "* ]]; then
    pass "lance le script depuis son dossier"
else fail "lance le script depuis son dossier" "$cmd"; fi

if [[ $cmd == *">> $dir/$LOG_NAME 2>&1" ]]; then pass "logs ajoutés à $dir/$LOG_NAME, erreurs comprises"
else fail "logs ajoutés à $dir/$LOG_NAME, erreurs comprises" "$cmd"; fi

case $file in
    /etc/cron.d/* | /etc/crontab)
        perms=$(stat -c '%U %a' "$file")
        if [[ $perms =~ ^root\ [0-7][0-5][0-5]$ ]]; then pass "$file appartient à root, non modifiable par les autres"
        else fail "$file appartient à root, non modifiable par les autres" "$perms"; fi ;;
esac

[ "$failures" -eq 0 ]
