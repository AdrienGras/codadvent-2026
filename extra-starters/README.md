# Starters des langages atypiques

Même principe que les [starters Coda](../starters/README.md) : un programme `codadvent` qui affiche un Hello World et son test, lancé par `make test`. `node tools/codadvent.mjs start <jour> <langage>` copie le dossier du langage dans `days/day-XX/`.

Inventaire et grille de choix : [`LANGAGES.md`](../LANGAGES.md).

| Langage | Dossier | Interpréteur | Tests | Lancer les tests |
|---|---|---|---|---|
| Brainfuck | [`brainfuck/`](brainfuck) | `beef` 1.2 (AUR) | sortie comparée | `make test` |
| Befunge-98 | [`befunge/`](befunge) | `cfunge` 1.001 (AUR) | sortie comparée | `make test` |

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
