# Jour 4 — Un rythme instable (Befunge-98)

Énoncé : [CONSIGNE.md](CONSIGNE.md). Pour chaque clochette de 1 à n, afficher `DING`, suivi de `-DONG` si le numéro est pair et de `-CLANG` s'il est multiple de 4. La règle « strictement supérieur au précédent » vaut pour chaque clochette, d'où le `DING` systématique. Référence : les 10 000 premiers sons dans [`upstream/clochettes`](upstream/clochettes).

## Lancer

Depuis [`befunge/`](befunge) (interpréteur `cfunge`, installation dans [`extra-starters/README.md`](../../extra-starters/README.md)) :

```bash
echo 10 | make run                     # les 10 premières clochettes
make test                              # 3 cas en sortie comparée
make -s trace < tests/une-clochette.in # exécution pas à pas, avec la pile
```

## Pourquoi Befunge-98

Le sujet ne demande qu'une boucle, deux modulos et des chaînes fixes à afficher. Befunge sait tout faire nativement : lire un entier (`&`), calculer un modulo (`%`), afficher un caractère (`,`). Il n'a ni tableaux ni manipulation de chaînes, donc les jours plus riches lui seront fermés : c'était le jour où le placer.

## Befunge en cinq minutes

Le programme est une **grille de caractères**. Un pointeur d'instruction (IP) part du coin haut gauche, vers la droite, et exécute la case sur laquelle il passe. Les flèches changent sa direction. Toutes les données passent par **une pile** d'entiers.

| Instruction | Effet |
|---|---|
| `>` `<` `^` `v` | partir à droite, à gauche, en haut, en bas |
| `0`…`9`, `a`…`f` | empiler 0 à 15 (`a` = 10, le code du retour à la ligne) |
| `&` | lire un entier sur l'entrée standard, l'empiler |
| `:` | dupliquer le sommet |
| `%` `+` | dépiler b puis a, empiler a % b, a + b |
| `` ` `` | dépiler b puis a, empiler 1 si a > b, 0 sinon |
| `_` | dépiler ; 0 → partir à droite, sinon à gauche (le « if » horizontal) |
| `"…"` | mode chaîne : empiler le code de chaque caractère jusqu'au `"` suivant |
| `,` | dépiler, afficher le caractère |
| `#` | sauter la case suivante (le « trampoline ») |
| `p` / `g` | écrire / lire une case de la grille : `valeur x y p`, `x y g` |
| `@` | fin du programme |
| espace | rien, l'IP passe |

## La solution

[`befunge/codadvent.b98`](befunge/codadvent.b98), les 6 lignes de code sans leur colonne de commentaires (colonnes repérées au-dessus) :

```
          1111111111222222222233333333334444444444555555555
01234567890123456789012345678901234567890123456789012345678
&05p1v
     >:05g`#@_"GNID",,,,:2%v
                          v_"GNOD-",,,,,:4%v
                                          v_"GNALC-",,,,,,v
     ^ +1,a               <               <               <
n
```

Le chemin de l'IP pour une clochette i :

```
ligne 0   lire n, init i=1 ──┐
                             ▼
ligne 1   ┌─► test i > n ─(oui)─► @ fin
          │        │ (non)
          │     DING, i%2 ────────────────┐
          │                               ▼
ligne 2   │          impair ◄─ i%2 ? ─► pair : -DONG, i%4 ──┐
          │             │                                   ▼
ligne 3   │             │          non multiple ◄─ i%4 ? ─► multiple : -CLANG
          │             ▼                │                     │
ligne 4   └── \n, i+1 ◄─────────────────┴─────────────────────┘
```

### Pas à pas

1. **`&05p`** (ligne 0) : `&` lit n. `0 5` empile les coordonnées x=0, y=5, puis `p` range n dans la case (0,5). Cette case contient un `n` dans le source, pour la repérer : l'IP n'y passe jamais, c'est notre variable. Pile vide.
2. **`1v`** : i = 1 sur la pile, puis on descend. Pendant toute la boucle, **la pile ne contient que i** au début de chaque tour.
3. **`>:05g`` ` ``** (ligne 1) : `:` duplique i (on va consommer une copie), `05g` relit n depuis la case (0,5), `` ` `` compare : pile = `i, (i > n)`.
4. **`#@_`** : à l'aller, `#` fait sauter le `@`. Le `_` dépile le résultat du test. 0 (i ≤ n) : l'IP continue à droite. 1 (i > n) : il repart à gauche et tombe sur `@`, fin.
5. **`"GNID",,,,`** : le mode chaîne empile `G`, `N`, `I`, `D`, donc `D` est au sommet. Les quatre `,` dépilent dans l'ordre `D` `I` `N` `G` : **une chaîne s'écrit à l'envers dans le source**.
6. **`:2%v`** : pile = `i, i%2`, puis on descend sur le `_` de la ligne 2.
7. **Ligne 2, `_`** : i%2 = 0 (pair), à droite : `"GNOD-",,,,,` affiche `-DONG`, puis `:4%v` calcule i%4 et descend. i%2 ≠ 0 (impair), à gauche : `v`, on tombe directement sur la ligne 4.
8. **Ligne 3, `_`** : i%4 = 0, à droite : `-CLANG`, puis `v`. Sinon à gauche : `v`.
9. **Ligne 4** : chaque branche tombe sur un `<` et file vers la gauche à travers les espaces. Comme l'IP va à gauche, `+1,a` s'exécute dans l'ordre `a` `,` `1` `+` : afficher un retour à la ligne, puis i = i + 1.
10. **`^`** (colonne 5) : on remonte, les cases vides des lignes 3 et 2 sont traversées, et on retombe sur le `>` de la ligne 1 : tour suivant.

Raccourci : un nombre impair n'est jamais multiple de 4, donc la branche impaire ne teste même pas CLANG. Le test de `%4` n'est fait que dans la branche paire.

## Tests

Trois cas en sortie comparée dans [`befunge/tests/`](befunge/tests) : une clochette (`1`), l'exemple de la fiche (`10`) et la référence complète (`10000`). Le fichier [`upstream/clochettes`](upstream/clochettes) n'a pas de retour à la ligne final : `tests/clochettes.out` en a un, comme chaque ligne produite par le programme. À part ce détail, il est identique au fichier officiel.

## Pièges

- **Les colonnes font partie du code.** Un caractère décalé d'une case et la branche tombe dans le vide. Dans ce cas, l'IP traverse la grille, ressort de l'autre côté (l'espace Befunge-98 « s'enroule ») et tourne indéfiniment. Ça m'est arrivé : le dernier `<` était en colonne 59 au lieu de 58, et le programme bouclait sans fin. Réflexe : `timeout 5 make run`.
- **Les chaînes s'écrivent à l'envers** : `"GNID"` pour afficher `DING`, `"GNOD-"` pour `-DONG`.
- **Une ligne parcourue vers la gauche se lit à l'envers** : `+1,a` s'exécute `a , 1 +`.
- **`_` : 0 part à droite.** C'est l'inverse de l'intuition « vrai = on continue ». Pour `|` (le « if » vertical), 0 part en bas, le reste en haut.
- **`` ` `` et `%` dépilent b puis a** : l'ordre d'empilement est l'ordre d'écriture mathématique (`a b %` = a % b).
- **Commentaires** : n'importe quel texte, tant que l'IP n'y passe jamais. Ici, une colonne à droite du code (au-delà de la colonne 58, la plus à droite qu'il emprunte) et un bloc sous la ligne 5. Befunge-98 a aussi `;` : sur le trajet de l'IP, tout ce qui est entre deux `;` est sauté sans être exécuté, mais ces commentaires décalent les colonnes du reste de la ligne.

## Déboguer

`make -s trace < entrée` lance `cfunge -t 9` : une ligne par instruction exécutée (`x=… y=…: caractère (code)`), suivie de la pile **avant** l'instruction, sommet à gauche. Par exemple `5 0 1` devant `p` signifie : y=5 au sommet, puis x=0, puis la valeur 1. `make -s trace LEVEL=5` n'affiche que les instructions, sans la pile. Sur `tests/exemple.in`, la trace est longue : `| less`.

---

*Réalisé avec l'assistance d'une IA (Claude) : outillage (interpréteur, starter), solution complète fournie pour étude, et ce compte rendu.*
