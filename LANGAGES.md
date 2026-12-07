# Langages atypiques

Inventaire des langages ésotériques ou atypiques jouables pendant le calendrier, en plus des [starters Coda](starters/README.md). Quand un de ces langages est choisi, c'est lui qui porte la solution du jour.

Chaque matin, une fois la consigne récupérée, on regarde le profil du sujet dans la grille ci-dessous, puis les langages dont les faiblesses ne tombent pas dessus.

## Grille d'évaluation

| Profil du sujet | Ce qu'il exige | Ce qui coince dans un langage atypique |
|---|---|---|
| Bug à corriger dans un code fourni | réécrire **tout** le code et **tous** les tests fournis | jouable seulement si le code fourni est court |
| Calcul, arithmétique | entiers (parfois grands), décimaux, comparaisons | Brainfuck plafonne à 255 par case, les ésotériques ignorent souvent les décimaux |
| Texte, parsing | lire, découper, comparer des chaînes | Brainfuck, Forth, APL, Befunge : tout à la main |
| Structures (tableaux, dictionnaires, graphes) | collections indexées, parcours | la plupart des ésotériques n'ont que des cases mémoire ou une pile |
| Simulation à état, grosses boucles | performance, état mutable | interpréteurs lents, état peu naturel en Haskell ou Prolog |
| Fichiers | lire un fichier d'entrée | les ésotériques ne connaissent que l'entrée et la sortie standard : passer par `<` |
| Système, base de données | sockets, processus, SQL | hors de portée des ésotériques, OK pour Erlang, Perl, Tcl, Julia… |

**Difficulté** : de 1 (comme un langage courant) à 5 (un exploit, même pour un sujet simple).

**Tests « sortie comparée »** : quand le langage n'a pas de framework de test, `make test` lance le programme sur chaque fichier d'entrée de `tests/` et compare sa sortie au fichier attendu correspondant.

## Ésotériques

| Langage | Paquet | Tests | Forces | Faiblesses | Difficulté | Utilisé |
|---|---|---|---|---|:---:|---|
| LOLCODE | `lci-git` (AUR) | sortie comparée | lisible, fonctions, boucles, concaténation (`SMOOSH`) | tableaux (`BUKKIT`) limités, pas de fichiers | 2 | |
| Brainfuck | `beef` (AUR), outillé dans `extra-starters/brainfuck` | sortie comparée | 8 instructions, rapide | nombres > 255, affichage décimal et comparaisons à coder soi-même | 4 | jour 1 |
| Befunge-98 | `cfunge` (AUR, `makepkg --nocheck`), outillé dans `extra-starters/befunge` | sortie comparée | pile, lecture et affichage de nombres intégrés | code en 2D difficile à faire évoluer, aucune structure | 4 | jour 4 |
| Emojicode | binaire officiel 1.0 beta 2 (2019) dans Docker, outillé dans `extra-starters/emojicode` | testtube + sortie comparée | vrai langage objet typé : classes, listes, dictionnaires | chaîne d'outils ancienne (Docker obligatoire, entrée standard inutilisable), doc rare | 3 | jour 6 |
| Rockstar | `rockstar-bin` (AUR) | sortie comparée | fonctions, tableaux, chaînes, sous forme de paroles de chanson | littéraux « poétiques », découpage de texte limité | 2 | |
| Whitespace | à fournir (aucun paquet) | sortie comparée | pile, tas, lecture de nombres | code invisible : espaces, tabulations, retours à la ligne | 4 | |
| Shakespeare | à fournir (aucun paquet) | sortie comparée | personnages = registres et piles | très verbeux, chaque valeur se construit à coups d'adjectifs | 4 | |
| Piet | `npiet` (AUR) | sortie comparée | le programme est une image | chaque instruction se dessine, aucune structure | 5 | |
| INTERCAL | `intercal` (AUR, signalé périmé) | sortie comparée | aucune, c'est le principe | nombres en toutes lettres et en chiffres romains, opérateurs *mingle*/*select*, politesse obligatoire (`PLEASE`) | 5 | |
| Unlambda | `unlambda` | sortie comparée | logique combinatoire pure | ni variables ni nombres | 5 | |
| Chicken | à fournir (aucun paquet ; le `chicken` du dépôt Arch est CHICKEN **Scheme**) | sortie comparée | aucune | un seul mot-clé : `chicken` | 5 | |
| Malbolge | interpréteur à fournir (`lmao` dans l'AUR n'est qu'un assembleur HeLL → Malbolge) | sortie comparée | aucune | conçu pour être impossible à programmer : à réserver à un « Hello World » | 5 | |

## Lisp et fonctionnels

| Langage | Paquet | Tests | Forces | Faiblesses | Difficulté | Utilisé |
|---|---|---|---|---|:---:|---|
| Scheme | `racket`, `guile` ou `chicken` (CHICKEN Scheme) | rackunit (Racket), SRFI-64 (Guile) | listes, récursion, macros | bibliothèques différentes d'une implémentation à l'autre | 2 | |
| Common Lisp | `sbcl` | FiveAM (via Quicklisp) | REPL, macros, CLOS, grands entiers | installer Quicklisp à part | 2 | |
| Clojure | `clojure` | `clojure.test` | données immuables, séquences paresseuses | démarrage de la JVM, traces d'erreur bavardes | 2 | |
| Haskell | `ghc` + `cabal-install` | HUnit ou hspec | types, *pattern matching*, évaluation paresseuse | état et E/S via les monades, dépendances longues à compiler | 3 | |
| OCaml | `ocaml` + `dune` | Alcotest ou tests *expect* de dune | types, *pattern matching*, rapide | bibliothèque standard spartiate | 2 | |
| F# | déjà installé avec `dotnet` | xUnit | types, *pipelines*, écosystème .NET | aucune notable | 2 | |
| Erlang | `erlang` | EUnit | processus, *pattern matching*, binaires | chaînes = listes d'entiers, ponctuation de la syntaxe | 3 | |
| Elixir | `elixir` | ExUnit | *pipelines*, *pattern matching*, outillage `mix` | aucune notable | 2 | |
| Gleam | `gleam` | gleeunit | typé, sur la BEAM, messages d'erreur clairs | jeune, peu de bibliothèques | 2 | |

## Logique

| Langage | Paquet | Tests | Forces | Faiblesses | Difficulté | Utilisé |
|---|---|---|---|---|:---:|---|
| Prolog | `swi-prolog` | plunit | recherche, contraintes, retour arrière, parsing (DCG) | arithmétique et état impératif peu naturels | 3 | |

## Tableaux

| Langage | Paquet | Tests | Forces | Faiblesses | Difficulté | Utilisé |
|---|---|---|---|---|:---:|---|
| APL | `gnu-apl` (AUR) | sortie comparée | calcul sur des tableaux entiers en une ligne | glyphes à taper, texte pénible, GNU APL ≠ Dyalog (la doc en ligne vise souvent Dyalog) | 4 | |
| BQN | `cbqn-git` (AUR) | sortie comparée | APL modernisé, plus régulier | glyphes, doc très concise | 4 | |
| Uiua | `uiua-bin` (AUR) | sortie comparée | pile + tableaux, le formateur transforme les noms en glyphes | langage jeune qui change d'une version à l'autre | 4 | |

## Pile

| Langage | Paquet | Tests | Forces | Faiblesses | Difficulté | Utilisé |
|---|---|---|---|---|:---:|---|
| Forth | `gforth` (AUR, signalé périmé) | sortie comparée | minuscule, extensible | chaînes et structures à construire soi-même | 4 | |

## Anciens et atypiques

| Langage | Paquet | Tests | Forces | Faiblesses | Difficulté | Utilisé |
|---|---|---|---|---|:---:|---|
| Fortran | `gcc-fortran` | sortie comparée (Make) | calcul numérique, tableaux | chaînes de longueur fixe | 2 | |
| Ada | `gcc-ada` | AUnit | typage strict, contrats | verbeux, peu d'exemples en ligne | 3 | |
| Pascal | `fpc` | FPCUnit | simple, structuré | aucune notable | 1 | |
| Tcl | `tcl` | `tcltest` | tout est chaîne, scripts courts | structures de données peu pratiques | 2 | |
| Perl | `perl` | `Test::More` (`prove`) | expressions régulières, texte | lisibilité | 2 | |
| Zig | `zig` | blocs `test` intégrés | bas niveau sans surprise, `comptime` | allocations explicites, langage pas encore en 1.0 | 3 | |
| Nim | `nim` | `unittest` | syntaxe à la Python, compilé | aucune notable | 1 | |
| Julia | `julia` | `Test` | calcul, tableaux | première exécution lente (compilation à la volée) | 1 | |

## Ajouter un langage

La première fois qu'un langage de cette liste est choisi :

1. Installer l'outil : `sudo pacman -S <paquet>` (dépôts officiels) ou `paru -S <paquet>` (AUR). Pour un langage « à fournir », choisir un interpréteur et noter d'où il vient.
2. Créer `extra-starters/<langage>/` sur le modèle des starters Coda : un `HelloWorld` nommé ou préfixé `codadvent` et son test, lancé par `make test` (framework de test natif, ou sortie comparée).
3. Brancher la CLI : le déclarer dans `LANGUAGES` (`tools/lib/languages.mjs`) avec `aliases`, `ext`, `testCmd` et `extra: true` : `start` copie alors depuis `extra-starters/` au lieu de `starters/`. Mettre à jour la liste attendue dans `tools/test/languages.test.mjs`.
4. Documenter l'installation dans `extra-starters/README.md` et ajouter le langage à la liste « Langages » du [README](README.md).
5. Le jour du commit de la solution, renseigner la colonne « Utilisé » ci-dessus (`jour N`).
