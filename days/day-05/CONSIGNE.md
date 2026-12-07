# Chapitre 5 — Un classement sous influence

> Source : https://codadvent.fr/?day=5

Depuis la révélation de l’existence de l’**Upside Down**, l’atelier du Père Noël n’est plus tout à fait le même.

Des **fissures invisibles** traversent certains murs. L’air semble parfois chargé de **particules sombres**, comme si quelque chose observait depuis l’autre côté.

Les lutins ont remarqué un phénomène inquiétant : leurs **tableaux de performance** ne sont plus fiables.

Certains elfes semblent produire plus que d’autres… Mais les données sont **éparpillées**, **fragmentées**, comme si l’Upside Down avait tenté de brouiller les pistes.

## Ta mission

Écrire une **requête SQL** qui retourne pour chaque atelier les 3 meilleurs elfes classés par `total_score` décroissant avec les informations suivantes :

- `workshop`
- `elf_name`
- `total_score` = somme de `quantity * quality_score`
- `last_production_date` = date la plus récente

> L’Upside Down rend les données chaotiques, mais une requête bien construite peut **restituer l’ordre et la vérité**.
