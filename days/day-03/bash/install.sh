#!/usr/bin/env bash
# Installe le job cron qui lance backup.sh tous les jours à 6h00 UTC.
#   install.sh [chemin/vers/backup.sh]   (défaut : ./backup.sh)
#   install.sh --remove                  retire le job
set -euo pipefail
source "$(dirname "$(realpath "$0")")/lib.sh"

[ "$(id -u)" -eq 0 ] || die "À lancer en root : le job s'installe dans $CRON_FILE."

if [ "${1:-}" = --remove ]; then
    [ -f "$CRON_FILE" ] || die "Rien à retirer : $CRON_FILE n'existe pas."
    rm -f -- "$CRON_FILE"
    echo "Job retiré : $CRON_FILE"
    exit 0
fi

script=$(resolve_script "${1:-./backup.sh}")
dir=$(dirname "$script")
owner=$(stat -c %U "$script")

existing=$(active_jobs "$script")
if [ -n "$existing" ]; then
    echo "Abandon : un job lance déjà $script" >&2
    echo "$existing" >&2
    exit 1
fi
[ ! -e "$CRON_FILE" ] || die "Abandon : $CRON_FILE existe déjà."

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
cat > "$tmp" <<CRON
# Sauvegarde quotidienne du registre des enfants (codadvent, jour 3).
# Installé par install.sh ; pour le retirer : install.sh --remove
CRON_TZ=UTC
0 6 * * * $owner cd $dir && ./$(basename "$script") >> $dir/$LOG_NAME 2>&1
CRON
# cron ignore les fichiers de cron.d modifiables par d'autres que root.
install -m 644 -o root -g root "$tmp" "$CRON_FILE"

echo "Job installé : $CRON_FILE"
echo "  tous les jours à 6h00 UTC, en tant que $owner"
echo "  logs : $dir/$LOG_NAME"
