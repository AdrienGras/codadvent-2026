# Starters des langages atypiques

Même principe que les [starters Coda](../starters/README.md) : un programme `codadvent` qui affiche un Hello World et son test, lancé par `make test`. `node tools/codadvent.mjs start <jour> <langage>` copie le dossier du langage dans `days/day-XX/`.

Inventaire et grille de choix : [`LANGAGES.md`](../LANGAGES.md).

| Langage | Dossier | Interpréteur | Tests | Lancer les tests |
|---|---|---|---|---|
| Brainfuck | [`brainfuck/`](brainfuck) | `beef` 1.2 (AUR) | sortie comparée | `make test` |
| Befunge-98 | [`befunge/`](befunge) | `cfunge` 1.001 (AUR) | sortie comparée | `make test` |
| Emojicode | [`emojicode/`](emojicode) | `emojicodec` 1.0 beta 2, dans Docker | testtube, plus sortie comparée si `tests/` existe | `make test` |

## Tests « sortie comparée »

`make test` donne chaque `tests/<nom>.in` en entrée au programme et compare sa sortie, à l'octet près, à `tests/<nom>.out` (le `diff` s'affiche en cas d'écart). Un cas de test = une paire de fichiers. `make run < fichier` lance le programme sur une entrée quelconque.

## Brainfuck

### Déboguer : `trace.sh`

`make -s trace < entrée` (ou `./trace.sh [-n MAX] [programme.bf] < entrée`) rejoue le programme dans un petit interpréteur Python et affiche l'entrée, puis une ligne par ligne de source exécutée (numéro de ligne, instructions, bande avec la case courante entre `< >`, octets écrits, sauts de boucle d'une ligne à l'autre), puis la sortie. Une boucle tenue sur une seule ligne compte pour une étape : pour la détailler, l'étaler sur plusieurs lignes. Mêmes conventions que `make run` (fin d'entrée à 0, arrêt au premier `!`). Sur une grosse entrée, la trace est longue : `-n` ou `| less`.

### Installation (Arch / CachyOS)

`beef` dépend de `cattle`, dont la compilation échoue sur GObject Introspection : on le construit sans.

```bash
sudo pacman -S --needed --asdeps glib2-devel
git clone https://aur.archlinux.org/cattle.git && cd cattle
sed -i 's|../configure --prefix=/usr|../configure --prefix=/usr --disable-introspection|' PKGBUILD
makepkg -si
cd .. && git clone https://aur.archlinux.org/beef.git && cd beef && makepkg -si
```

### À savoir

- **Fin d'entrée** : ce que `,` range dans la case une fois l'entrée épuisée se règle avec `EOF_MODE` : `zero` (par défaut), `eof` (-1, soit 255) ou `same` (case inchangée). Exemple : `make test EOF_MODE=same`.
- **Commentaires** : tout caractère hors des huit instructions est ignoré, **sauf `!`**, que `beef` prend pour le début d'une entrée embarquée dans le programme : le reste du fichier n'est alors plus exécuté. Ne pas en mettre dans les commentaires, pas plus que `+ - < > [ ] , .`.
- **Sortie dans un terminal** : quand sa sortie est un terminal, `beef` échappe chaque octet non ASCII (`[Invalid UTF-8] \xc3` au lieu de `é`). Vers un fichier ou un pipe, les octets sortent bruts. `make run` passe donc par `| cat` ; en direct, lancer `beef codadvent.bf < entrée | cat`.
- Cases d'un octet (0 à 255, avec débordement), bande extensible.

## Befunge-98

### Installation (Arch / CachyOS)

Le `check()` du PKGBUILD appelle `ctest -k0`, option refusée par CMake 4 : on construit sans la vérification.

```bash
git clone https://aur.archlinux.org/cfunge.git && cd cfunge
makepkg -si --nocheck
```

### Déboguer

`make -s trace < entrée` lance `cfunge -t 9` : une ligne par instruction exécutée (position et caractère), puis la pile **avant** l'instruction, sommet à gauche. `LEVEL=5` n'affiche que les instructions.

### À savoir

- **Commentaires** : tout texte que le pointeur ne traverse jamais. Le starter met les siens sous le `@`.
- **Boucle infinie** : un caractère décalé d'une colonne suffit à envoyer le pointeur dans le vide ; l'espace s'enroule et le programme ne s'arrête plus. Lancer avec `timeout 5 make run` en cas de doute.
- `&` lit un entier, `~` un caractère ; `a` empile 10, le code du retour à la ligne.

## Emojicode

### Installation : Docker

Emojicode 1.0 beta 2 date de 2019. Le paquet AUR `emojicode` le compile contre le LLVM du système, alors que cette version visait LLVM 8. Le binaire officiel de la release GitHub, lui, réclame `libtinfo.so.5`, absente d'Arch. Le starter le fait donc tourner dans une image Ubuntu 18.04 ([`Dockerfile`](emojicode/Dockerfile) : binaire officiel, empreinte SHA-256 vérifiée). `make` construit l'image `codadvent-emojicode:1.0-beta.2` au premier besoin. Il suffit d'avoir Docker.

### Fichiers et commandes

- `codadvent.emojic` : le code (classes, méthodes), inclus par les deux suivants avec `📜 🔤codadvent.emojic🔤`.
- `main.emojic` : le programme (`🏁`). `make run INPUT=fichier` lui passe le fichier en argument, lu avec `🐽🎞🐇💻❗️ 1❗️`. Le fichier est monté en lecture seule dans `/data`.
- `test.emojic` : les tests testtube (paquet fourni, [index des paquets](https://www.emojicode.org/docs/packages)), une sous-classe de `🧪` dont la méthode `🏁` enchaîne les assertions (`🔢👇`, `🔡👇`, `⛔👇`).
- `make test` lance testtube, puis les tests « sortie comparée » s'il y a des `tests/<nom>.in` : `build/main tests/<nom>.in` doit afficher exactement `tests/<nom>.out`.
- Binaires et fichiers objets dans `build/` (ignoré par git). `make clean` les supprime.

### Documentation

- [Référence du langage](https://www.emojicode.org/docs/reference/) et [guides](https://www.emojicode.org/docs/guides/).
- L'API complète de la bibliothèque standard est dans l'image, un fichier d'interface `🏛` par paquet : `docker run --rm codadvent-emojicode:1.0-beta.2 cat /usr/local/EmojicodePackages/s/🏛` (`s`, `files`, `testtube`, `json`, `sockets`).
- Exemples : les tests du compilateur, [`tests/s/`](https://github.com/emojicode/emojicode/tree/v1.0-beta.2/tests/s) et [`tests/compilation/`](https://github.com/emojicode/emojicode/tree/v1.0-beta.2/tests/compilation) au tag `v1.0-beta.2`.

### À savoir

- **Syntaxe d'appel** : la méthode passe avant l'objet et `❗️` ferme la liste d'arguments (`⛳texte 🔤x🔤❗️` équivaut à `texte.endsWith("x")`). `🤜 … 🤛` remplacent les parenthèses. Une méthode de type s'appelle avec `🐇` : `👋🐇🎄❗️`.
- **Chaînes** : `❌` est le caractère d'échappement (`❌n` pour un retour à la ligne, `❌❌` pour un ❌ littéral) et `🧲expr🧲` interpole une valeur.
- **Emoji récents** : le lexer de 2019 ne connaît pas les emoji d'Emoji 12 et au-delà (🧊, 🦩…). Il les prend pour des noms de variables (`Expected Identifier but instead found Variable(🧊)`). Il faut prendre des emoji plus anciens pour nommer classes et méthodes.
- **Entrée standard : l'éviter, passer par un fichier en argument.** `🆕🔡▶️👂🏼❗️` lit une ligne mais renvoie `""` en fin d'entrée, sans qu'on puisse distinguer une ligne vide de la fin. `📇🐇📄 🔤/dev/stdin🔤❗️` échoue sur un pipe (`Illegal seek`), et c'est toujours un pipe avec `docker run -i`. Enfin, `📓` (lecture par blocs) lève une erreur dès qu'un bloc est incomplet.
- **Lire un fichier** : `🍺🔡 🍺📇🐇📄 chemin❗️❗️` le lit en entier, en octets (`📇`) puis en texte. Attention : sur de l'UTF-8 invalide, `🔡` fait planter le programme (segfault) au lieu de renvoyer un optionnel vide.
- **Réels** : `🔡 x 1❗️` **tronque** au lieu d'arrondir (`190.86` → `190.8`). Il faut arrondir soi-même avec `🏇` (entier le plus proche), et garder en tête qu'un réel comme `0.3` vaut en mémoire `0.2999…`.
- **Optionnels et erreurs** : `🍺` déballe un optionnel ou une erreur et fait paniquer le programme s'il est vide (`Unwrapped an optional that contained no value (fichier:ligne:colonne)`). `↪️ expr ➡️ x 🍇` n'entre dans le bloc que si l'optionnel a une valeur. Une méthode `➡️ 🔢🚧🚧` renvoie un entier ou lève une erreur (`🚨🆕🚧 🔤message🔤❗️`), que l'appelant traite avec `🆗 valeur appel❗️ 🍇 … 🍉 🙅 erreur 🍇 … 🍉`.
- **testtube** : en cas d'échec, seule la valeur obtenue s'affiche (`❌ Failed <description> but it is <valeur>`). La description doit donc énoncer l'attendu.
- **Compilateur capricieux** : certaines constructions lui font produire du code LLVM invalide (`Stored value type does not match pointer operand type!`, vu en accumulant des `📇` avec `➕` dans une boucle). Dans ce cas, réécrire autrement.
