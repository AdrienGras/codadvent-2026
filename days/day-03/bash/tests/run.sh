#!/usr/bin/env bash
# Scénarios de test, lancés dans le conteneur (make test). Nécessite root.
set -uo pipefail

cd "$(dirname "$0")/.."
SCRIPT=/srv/santa/backup.sh
LOG=/srv/santa/backup.log
CRON_FILE=/etc/cron.d/santa-backup

passed=0
failed=0

ok()   { echo "  ✔ $1"; passed=$((passed + 1)); }
ko()   { echo "  ✘ $1"; failed=$((failed + 1)); }
check() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else ko "$name"; fi; }
refute() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ko "$name"; else ok "$name"; fi; }

reset() {
    pkill -x crond 2>/dev/null
    while pgrep -x crond >/dev/null; do sleep 0.2; done
    rm -f "$CRON_FILE" "$LOG"
    rm -rf /srv/santa/santa
}

# Démarre crond avec une horloge truquée (heure locale du conteneur, TZ donné).
start_crond_at() {
    local tz=$1 local_time=$2
    TZ=$tz faketime -f "@$local_time" crond -n -s &
    sleep 1
}

wait_for_log() {
    local seconds=$1
    for _ in $(seq "$seconds"); do
        grep -q "Sauvegarde terminée avec succès" "$LOG" 2>/dev/null && return 0
        sleep 1
    done
    return 1
}

job_count() { grep -rs "backup.sh" /etc/crontab /etc/cron.d /var/spool/cron | grep -vc '^[^:]*:\s*#'; }

echo "Le script officiel"
check "backup.sh est identique à la version officielle" cmp "$SCRIPT" /opt/upstream/backup.sh

echo "Installation"
reset
crond -s
check "install.sh installe le job" ./install.sh "$SCRIPT"
check "verify.sh valide l'installation" ./verify.sh "$SCRIPT"
check "un seul job pointe sur backup.sh" test "$(job_count)" -eq 1

echo "Pas de double installation"
refute "une seconde installation est refusée" ./install.sh "$SCRIPT"
check "il reste un seul job" test "$(job_count)" -eq 1

echo "La vérification détecte un job mal réglé"
sed -i 's/^0 6 /0 7 /' "$CRON_FILE"
refute "verify.sh refuse un job à 7h00" ./verify.sh "$SCRIPT"
./install.sh --remove >/dev/null 2>&1
./install.sh "$SCRIPT" >/dev/null 2>&1
sed -i '/CRON_TZ/d' "$CRON_FILE"
refute "verify.sh refuse un job sans fuseau UTC" ./verify.sh "$SCRIPT"
./install.sh --remove >/dev/null 2>&1
./install.sh "$SCRIPT" >/dev/null 2>&1
sed -i 's/ 2>&1//' "$CRON_FILE"
refute "verify.sh refuse un job qui perd les erreurs" ./verify.sh "$SCRIPT"
pkill -x crond
./install.sh --remove >/dev/null 2>&1
./install.sh "$SCRIPT" >/dev/null 2>&1
refute "verify.sh refuse un job sans démon cron" ./verify.sh "$SCRIPT"

echo "Désinstallation"
reset
crond -s
./install.sh "$SCRIPT" >/dev/null 2>&1
check "install.sh --remove retire le job" ./install.sh --remove
check "plus aucun job ne pointe sur backup.sh" test "$(job_count)" -eq 0
refute "verify.sh échoue sans job" ./verify.sh "$SCRIPT"
refute "un second --remove signale qu'il n'y a rien à retirer" ./install.sh --remove

echo "Exécution réelle par cron (serveur réglé sur Europe/Paris, UTC+1 en décembre)"
reset
./install.sh "$SCRIPT" >/dev/null 2>&1
start_crond_at Europe/Paris "2026-12-08 06:59:50"
check "à 7h00 Paris (6h00 UTC), la sauvegarde tourne et écrit backup.log" wait_for_log 75
check "un fichier de sauvegarde est créé dans /srv/santa/santa/backups" compgen -G "/srv/santa/santa/backups/children_db_backup_*.sql"
check "la sauvegarde appartient au lutin" test "$(stat -c %U /srv/santa/santa/backups)" = lutin

reset
./install.sh "$SCRIPT" >/dev/null 2>&1
start_crond_at Europe/Paris "2026-12-08 05:59:50"
refute "à 6h00 Paris (5h00 UTC), rien ne tourne" wait_for_log 20
reset

echo
echo "$passed réussi(s), $failed échoué(s)"
[ "$failed" -eq 0 ]
