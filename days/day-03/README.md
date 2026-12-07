# Jour 3 — Une histoire de sauvegarde (Bash + cron)

Énoncé : [CONSIGNE.md](CONSIGNE.md). Le script [`upstream/backup.sh`](upstream/backup.sh) doit tourner tout seul chaque jour à 6h00 UTC sur un serveur Linux et écrire ses logs dans `backup.log`, sans être modifié ni lancé à la main.

## Ce qu'il y a dans `bash/`

| Fichier | Rôle |
|---|---|
| [`install.sh`](bash/install.sh) | installe le job dans `/etc/cron.d/santa-backup` ; abandonne si un job lance déjà ce script ; `--remove` le retire |
| [`verify.sh`](bash/verify.sh) | vérifie sans lancer la sauvegarde : démon cron actif, un seul job, 6h00, UTC, utilisateur, dossier de travail, logs |
| [`lib.sh`](bash/lib.sh) | fonctions communes (chemin du script, recherche des jobs actifs dans toutes les tables cron) |
| [`Dockerfile`](bash/Dockerfile), [`Makefile`](bash/Makefile) | serveur Debian jetable avec cronie, pour tester sans toucher au poste |
| [`tests/run.sh`](bash/tests/run.sh) | scénarios lancés dans le conteneur |

Le job installé :

```
CRON_TZ=UTC
0 6 * * * lutin cd /srv/santa && ./backup.sh >> /srv/santa/backup.log 2>&1
```

## Lancer

```bash
cd days/day-03/bash
make test     # construit l'image et joue les scénarios (≈ 1 min : on attend que cron se déclenche)
make shell    # entrer dans le conteneur pour essayer install.sh / verify.sh à la main
make clean    # supprimer l'image
```

Sur un vrai serveur :

```bash
sudo ./install.sh /chemin/vers/backup.sh
sudo ./verify.sh /chemin/vers/backup.sh   # en root pour voir aussi les crontabs des utilisateurs
sudo ./install.sh --remove
```

Les tests font vraiment tourner cron : `crond` démarre sous `faketime`, qui lui fait croire qu'il est presque l'heure. Le serveur est réglé sur `Europe/Paris` (UTC+1 en décembre), donc :

- à 7h00 heure de Paris (6h00 UTC), la sauvegarde doit tourner ;
- à 6h00 heure de Paris (5h00 UTC), rien ne doit se passer. Ce cas a été vérifié par mutation : si on retire `CRON_TZ=UTC`, le job part à 6h00 Paris et le test échoue.

## Pièges

- **Fuseau horaire.** cron lit l'heure dans le fuseau du serveur, pas en UTC. `0 6 * * *` sur une machine à l'heure de Paris tombe à 5h00 UTC l'hiver et à 4h00 UTC l'été. `CRON_TZ=UTC` règle ça pour les lignes qui suivent. cronie le comprend, mais pas forcément tous les cron : vérifier `man 5 crontab` sur la machine cible. Autre solution : un timer systemd avec `OnCalendar=*-*-* 06:00:00 UTC`.
- **Dossier courant.** cron lance la commande depuis le dossier personnel de l'utilisateur. `backup.sh` écrit dans le chemin relatif `santa/backups` : sans le `cd`, les sauvegardes atterriraient dans `~lutin/santa/backups`.
- **Logs.** `>>` ajoute au fichier au lieu de l'écraser, ce qui garde l'historique. `2>&1` envoie aussi les erreurs dans le fichier : avec `set -euo pipefail`, un échec du script se verra dans `backup.log` au lieu de partir par mail, ou nulle part.
- **`/etc/cron.d` plutôt que `crontab -e`.** Dans une crontab, `CRON_TZ` s'applique à toutes les lignes qui suivent : on changerait sans le vouloir l'heure des autres jobs de l'utilisateur. Un fichier dans `cron.d` isole le réglage, et `--remove` revient à supprimer ce fichier. En contrepartie, il faut le champ utilisateur, et cron ignore le fichier s'il n'appartient pas à root ou s'il est modifiable par d'autres.
- **`%` dans une ligne cron** veut dire « retour à la ligne ». `install.sh` refuse donc les chemins avec des caractères spéciaux plutôt que de les échapper.
- **Conteneur.** `pam_loginuid` échoue dans Docker (le fichier `/proc/self/loginuid` n'y est pas modifiable) et PAM refuse alors les jobs : le Dockerfile le rend facultatif. `faketime` ne trompe que `crond`, pas le job lui-même. L'horodatage écrit dans `backup.log` pendant les tests est donc l'heure réelle.
