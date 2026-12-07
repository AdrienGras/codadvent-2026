# Fonctions communes à install.sh et verify.sh (à sourcer).

CRON_FILE=${CRON_FILE:-/etc/cron.d/santa-backup}
LOG_NAME=backup.log

die() { echo "$*" >&2; exit 1; }

# Chemin absolu du script de sauvegarde, refusé s'il est introuvable ou
# s'il contient un caractère que cron interpréterait (%, espaces…).
resolve_script() {
    local path
    path=$(realpath -e -- "$1" 2>/dev/null) || die "Script introuvable : $1"
    [ -x "$path" ] || die "Script non exécutable : $path"
    [[ $path =~ ^[A-Za-z0-9._/-]+$ ]] || die "Chemin refusé (caractères spéciaux) : $path"
    echo "$path"
}

# Lignes actives (ni commentaire, ni variable) des tables cron qui lancent
# ce script, au format fichier:numéro:ligne.
active_jobs() {
    local script=$1 dir name
    dir=$(dirname "$script")
    name=$(basename "$script")
    grep -rsnHF -- "$name" /etc/crontab /etc/cron.d /var/spool/cron \
        | awk -F: '{ line = $0; sub(/^[^:]*:[^:]*:/, "", line) }
                   line !~ /^[[:space:]]*(#|$)/ && line !~ /^[[:space:]]*[A-Za-z_]+[[:space:]]*=/' \
        | grep -F -- "$dir" || true
}
