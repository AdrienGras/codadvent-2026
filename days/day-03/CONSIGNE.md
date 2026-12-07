# Chapitre 3 — Une histoire de sauvegarde

> Source : https://codadvent.fr/?day=3

Après avoir **stabilisé le code du registre** la veille, les lutins ont pris conscience d’une nouvelle réalité.

Depuis la découverte de l’**Upside Down**, une chose est désormais certaine : ce monde **ne se contente pas d’altérer le code**.

Il **corrompt**, **efface** et parfois **fait disparaître les données** qu’il touche.

Le Père Noël a été très clair :

> Si le registre disparaît dans l’Upside Down… Noël est annulé.

## Une protection incomplète

Un système de sauvegarde existe déjà. Un simple script nommé `backup.sh`, écrit par un lutin consciencieux **avant l’apparition des premières fissures**.

Le script fonctionne. Il crée des sauvegardes propres. Il résiste aux perturbations connues.

Mais il y a un problème critique :

> Ce script n’est jamais exécuté automatiquement.

Si une attaque venue de l’Upside Down survient **au mauvais moment**, le registre pourrait être **perdu à jamais**.

## Ta mission

Tu dois mettre en place **un job automatique** qui :

- s’exécute **tous les jours** à **6h00 du matin (UTC)** : moment où l’activité de l’upside down est la plus faible selon les capteurs des lutins
- lance le script de sauvegarde **`backup.sh`**
- écrit les logs afin que les lutins puissent vérifier que la sauvegarde a bien résisté aux perturbations

Ce qui est interdit :

- modifier le script `backup.sh`
- lancer le script manuellement

## Informations additionnelles

- Le serveur tourne sous **Linux**
- Les logs doivent être écrits dans : `backup.log`

&nbsp;

- Le script est déjà exécutable

``` bash
#!/usr/bin/env bash

set -euo pipefail

BACKUP_DIR="santa/backups"
TIMESTAMP=$(date -u +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="${BACKUP_DIR}/children_db_backup_${TIMESTAMP}.sql"

echo "Début de la sauvegarde du registre des enfants (UTC: ${TIMESTAMP})"
echo "Vérification des perturbations dimensionnelles en cours..."
echo "Communication stable avec notre monde. L'Upside Down reste contenu."

if [ ! -d "$BACKUP_DIR" ]; then
    echo "Le dossier de sauvegarde n'existe pas."
    echo "Création d'un point d'ancrage pour éviter toute intrusion de l'Upside Down..."
    mkdir -p "$BACKUP_DIR"
fi

# Simulation de dump de base de données
echo "-- Santa Children Database Backup" > "$BACKUP_FILE"
echo "-- Generated at ${TIMESTAMP} UTC" >> "$BACKUP_FILE"
echo "-- Dimension check: REAL WORLD ✔" >> "$BACKUP_FILE"
echo "" >> "$BACKUP_FILE"

echo "CREATE TABLE children (name VARCHAR(255), behavior VARCHAR(10));" >> "$BACKUP_FILE"
echo "INSERT INTO children VALUES ('Alice', 'sage');" >> "$BACKUP_FILE"
echo "INSERT INTO children VALUES ('Bob', 'pas sage');" >> "$BACKUP_FILE"
echo "INSERT INTO children VALUES ('Charlie', 'sage');" >> "$BACKUP_FILE"

# Simulation du temps de sauvegarde
sleep 2

echo "Registre scellé. Aucune activité détectée."
echo "Sauvegarde terminée avec succès : $BACKUP_FILE"
```

> L’Upside Down peut altérer le code.\
> Les tests peuvent protéger le comportement.\
> Mais seule une sauvegarde automatique protège l’avenir.
