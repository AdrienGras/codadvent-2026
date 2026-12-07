# Jour 5 — Un classement sous influence (SQL)

Énoncé : [CONSIGNE.md](CONSIGNE.md). Une requête SQL qui donne, pour chaque atelier, les 3 meilleurs elfes par `total_score` (somme de `quantity * quality_score`), avec la date de leur dernière production. Base fournie : [`upstream/workshops.db`](upstream/workshops.db) (SQLite).

## Lancer

Depuis [`sql/`](sql) (`sqlite3` requis) :

```bash
make run      # affiche le résultat de requete.sql
make test     # vérifie la forme : colonnes, 3 elfes max par atelier, scores décroissants
make schema   # schéma de la base
make shell    # shell SQLite sur la base (lecture seule)
```

`make test` ne contrôle que la forme : la consigne ne fournit pas de résultat attendu. Les valeurs ont été vérifiées à part, contre un calcul indépendant (sous-requêtes corrélées, sans fonction de fenêtre) : 24 lignes identiques.

## La requête

[`sql/requete.sql`](sql/requete.sql), en trois temps :

1. `scores` : somme et date max **par `elf_id`**, sur `productions` jointe à `production_dates` ;
2. `ranked` : jointure avec `elves`, puis `ROW_NUMBER()` par atelier, trié par score décroissant ;
3. filtre `rang <= 3`, tri par atelier puis rang.

## Les données « chaotiques »

Rien de piégé à l'examen : pas d'atelier mal orthographié, pas de doublon de nom, pas de `NULL`, pas d'orphelin, dates toutes au format `AAAA-MM-JJ` (donc `MAX` sur du texte suffit), aucun ex æquo dans un atelier. Le « chaos » tient à l'éparpillement des informations sur trois tables.

## Optimisation

Ma première version joignait `elves` avant le `GROUP BY` et regroupait sur `(name, workshop, id)`. La version retenue agrège d'abord sur `elf_id` seul, puis joint `elves` sur les 150 lignes obtenues au lieu des 1 938 productions :

| Version | Temps moyen (500 exécutions) |
|---|---:|
| jointure puis agrégation | 0,69 ms |
| agrégation puis jointure | 0,44 ms |

Le gain est modeste sur une base aussi petite, mais il croît avec le nombre de productions. Un index n'apporterait rien ici : les jointures restantes passent déjà par des clés primaires, et la somme impose de lire toutes les productions.

---

*Optimisation de la requête réalisée avec l'assistance d'une IA (Claude).*
