# Jour 1 — Le message sous la surface (Brainfuck)

Énoncé : [CONSIGNE.md](CONSIGNE.md). Une lettre arrive sous forme de groupes de 8 bits écrits en `0` et `1`, séparés par des espaces ([`upstream/message`](upstream/message)). Il faut convertir chaque groupe en caractère pour retrouver le message.

## Lancer

Depuis [`brainfuck/`](brainfuck) (interpréteur `beef`, installation dans [`extra-starters/README.md`](../../extra-starters/README.md)) :

```bash
make run < ../upstream/message      # affiche le message décodé
make test                           # 3 cas en sortie comparée
make -s trace < tests/une-lettre.in # exécution pas à pas (voir « Déboguer »)
```

## Pourquoi Brainfuck

Le sujet tombe sur les points forts du langage : on lit l'entrée caractère par caractère, chaque groupe donne une valeur entre 0 et 255 (la taille d'une case) et on l'écrit tel quel. Il n'y a ni affichage décimal ni comparaison à coder, les deux corvées habituelles en Brainfuck.

## Méthode

Une seule formule : pour chaque bit lu de gauche à droite, `ACC = ACC × 2 + bit`. Après 8 bits, `ACC` vaut l'octet.

Plan de la bande :

| Case | Nom | Rôle |
|---:|---|---|
| 0 | C | caractère lu (`'0'`, `'1'` ou séparateur) |
| 1 | D | caractère suivant, lu par anticipation après un séparateur |
| 2 | ACC | octet en construction |
| 3 | T | case de travail |
| 4 | N | bits restants dans le groupe |

Déroulé de [`codadvent.bf`](brainfuck/codadvent.bf) :

1. Lire le premier caractère dans C. Tant que C n'est pas nul, il reste un groupe.
2. Traiter ce premier bit, puis boucler 7 fois (N = 7) : lire un bit, le traiter. Le compteur vaut 7 et non 8, car le premier bit a déjà servi à tester la boucle principale.
3. Traiter un bit :
   - doubler ACC en le vidant dans T avec `+2` à chaque tour, puis en remettant T dans ACC : `>>[->++<]>[-<+>]<<<` ;
   - retirer 48 (code de `'0'`) à C, en 6 tours de 8 : `>>>++++++[<<<-------->>>-]<<<` ;
   - vider C dans ACC : `[->>+<<]`.
4. Écrire ACC, le remettre à 0.
5. Lire le séparateur. Si c'est une espace, l'effacer et lire le caractère suivant dans D (`[[-]>,<]`), puis ramener D dans C (`>[-<+>]<`). En fin d'entrée, `,` donne 0 : C reste à 0 et le programme s'arrête. Un retour à la ligne final passe aussi.

Le message contient des accents, des apostrophes typographiques et des points médians. Ce n'est donc pas de l'ASCII pur mais de l'UTF-8 : `é` occupe deux groupes (`11000011 10101001`). Le programme recopie chaque octet tel quel et le terminal recompose les caractères, il n'y a rien de plus à coder.

## Tests

Trois cas en sortie comparée dans [`brainfuck/tests/`](brainfuck/tests) : une lettre (`A`), deux lettres (`Hi`) et le vrai message. L'attendu du vrai message a été produit par un décodage indépendant en Python, puis comparé octet par octet à la sortie du programme (1024 octets).

## Pièges

- **Pas de `!` dans les commentaires** : `beef` y voit le début d'une entrée embarquée et n'exécute rien après. Le Hello World du starter n'affichait rien à cause de « Hello World! » en commentaire.
- **Pas de `,` `.` `-` `+` `<` `>` `[` `]` non plus** : ce sont des instructions. D'où des commentaires sans ponctuation.
- **Sortie dans un terminal** : `beef` écrit octet par octet et, vers un terminal, échappe chaque octet UTF-8 isolé en `[Invalid UTF-8] \xc3`. `make run` passe donc par `| cat`.
- **Fin d'entrée** : le programme compte sur `,` qui range 0 (`EOF_MODE=zero`, le réglage par défaut du Makefile).

## Déboguer

- `make -s trace < entrée` rejoue le programme avec [`trace.sh`](brainfuck/trace.sh) : l'entrée, puis la bande après chaque ligne de source exécutée (case courante entre `< >`, sauts de boucle annotés), puis la sortie. `./trace.sh -n 60 < ../upstream/message` s'arrête après 60 étapes.
- `beef -d` affiche la bande à chaque `#` placé dans le code, sur la sortie d'erreur :

  ```bash
  echo -n 01000001 | beef -d <(sed 's/^    >>>>-$/    >>>>#-/' codadvent.bf) 2>&1 >/dev/null
  ```

---

*Réalisé avec l'assistance d'une IA (Claude) pour l'outillage (interpréteur, starter, traceur), la réflexion sur la méthode et la validation de l'implémentation.*
