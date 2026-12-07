# Codadvent 2026

Mes solutions au [calendrier de l'Avent Coda](https://codadvent.fr/) : 25 défis (jours 0 à 24), un langage différent chaque jour.

> Règle de la communauté : sur le Discord, on discute des pistes, on ne balance pas la solution complète. Ce dépôt est public : évite de le partager avant la fin du calendrier.

## Organisation

```
starters/              copie des starters Coda (git subtree) — ne pas modifier
extra-starters/        starters des langages atypiques (voir extra-starters/README.md)
tools/                 CLI de récupération des consignes (Node, sans dépendance)
LANGAGES.md            inventaire des langages ésotériques et atypiques
days/day-XX/
├── CONSIGNE.md        énoncé du jour (converti depuis le site)
├── README.md          mon compte rendu : méthode, lancement, pièges (quand il y a matière)
├── snippets/          squelettes de code présents dans la fiche
├── upstream/          sources officielles du jour (zip du site), tel quel
└── <langage>/         ma solution du jour
```

## Prérequis

- Node ≥ 24, `pandoc`, `unzip`
- la chaîne d'outils du langage du jour (voir [`starters/README.md`](starters/README.md))

## Routine du jour

```bash
node tools/codadvent.mjs pull 3            # consigne + squelettes + sources officielles
node tools/codadvent.mjs start 3 python    # prépare days/day-03/python/
```

`start` choisit la base du dossier de travail :

1. **les sources officielles contiennent le langage** (`upstream/<langage>`) → copie du projet officiel tel quel, avec son propre outillage de test ;
2. **sinon** → copie du starter `starters/<langage>`, puis fusion à la main avec le squelette de la fiche :
   - remplacer `HelloWorld` (code et test) par le squelette de `snippets/`, transposé dans le langage du jour ;
   - garder le namespace `codadvent` du starter ;
   - écrire les tests de la règle métier avant le code.

`start` refuse d'écraser un dossier existant. `pull` peut être relancé sans risque : il ne touche qu'à `CONSIGNE.md`, `snippets/` et `upstream/`.

Ensuite : tests au vert, puis un commit par jour (`day-03: <titre> (python)`).

Langages : `c`, `cobol`, `csharp` (`c#`, `cs`), `java`, `php`, `typescript` (`ts`), `python` (`py`), `scala`, `kotlin` (`kt`), `rust` (`rs`) — les langages atypiques déjà outillés dans [`extra-starters/`](extra-starters/README.md) : `brainfuck` (`bf`), `befunge` (`befunge-98`, `b98`), `emojicode` (`emojic`) — plus tout langage fourni uniquement par les sources officielles du jour (nom du dossier dans `upstream/`, ex. `go`).

Envie d'un langage ésotérique ou atypique (LOLCODE, Brainfuck, Scheme, Haskell, Prolog, APL…) ? Voir [`LANGAGES.md`](LANGAGES.md) : grille pour juger si le sujet du jour s'y prête, inventaire, et procédure pour outiller un nouveau langage.

## Maintenance

```bash
node --test 'tools/test/*.test.mjs'   # tests de la CLI
git subtree pull --prefix=starters https://github.com/Coda-Dijon/codadvent-starters.git main --squash
```

## Avancement

| Jour | Titre | Langage | Statut |
|---:|---|---|---|
| 0 | [Avant que tout commence (SockMatch)](days/day-00/php/CORRECTION.md) | PHP | fait |
| 1 | [Le message sous la surface](days/day-01/README.md) | Brainfuck | fait |
| 2 | [Le registre corrompu](days/day-02/java/src/main/java/enfants/SantaRegistry.java) | Java | fait |
| 3 | [Une histoire de sauvegarde](days/day-03/README.md) | Bash (cron) | fait |
| 4 | [Un rythme instable](days/day-04/README.md) | Befunge-98 | fait |
| 5 | [Un classement sous influence](days/day-05/README.md) | SQL (SQLite) | fait |
| 6 | [Un système trop fragile…](days/day-06/README.md) | Emojicode | fait |
| 7 | | | |
| 8 | | | |
| 9 | | | |
| 10 | | | |
| 11 | | | |
| 12 | | | |
| 13 | | | |
| 14 | | | |
| 15 | | | |
| 16 | | | |
| 17 | | | |
| 18 | | | |
| 19 | | | |
| 20 | | | |
| 21 | | | |
| 22 | | | |
| 23 | | | |
| 24 | | | |
