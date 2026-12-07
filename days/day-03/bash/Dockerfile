# Serveur Linux jetable pour tester l'installation du job de sauvegarde.
# Contexte de build : days/day-03 (pour récupérer upstream/backup.sh tel quel).
FROM debian:stable-slim

# cronie : cron qui comprend CRON_TZ. faketime : faire croire à crond qu'il est 6h.
RUN apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends cronie faketime procps >/dev/null \
 && rm -rf /var/lib/apt/lists/* \
 # Dans un conteneur, /proc/self/loginuid n'est pas inscriptible : sans ça, PAM refuse les jobs.
 && sed -i 's/^session\s\+required\s\+pam_loginuid.so/session optional pam_loginuid.so/' /etc/pam.d/cronie \
 && useradd --create-home lutin \
 && mkdir -p /srv/santa

# Le script officiel, copié sans modification, appartient au lutin qui fera les sauvegardes.
COPY upstream/backup.sh /srv/santa/backup.sh
COPY upstream/backup.sh /opt/upstream/backup.sh
RUN chown -R lutin:lutin /srv/santa

COPY bash/ /opt/day03/
WORKDIR /opt/day03
CMD ["bash", "tests/run.sh"]
