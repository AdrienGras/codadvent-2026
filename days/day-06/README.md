# Jour 6 — Un système trop fragile… (Emojicode)

Solution dans [`emojicode/`](emojicode). Emojicode 1.0 beta 2 tourne dans Docker : installation et pièges du langage dans [`extra-starters/README.md`](../../extra-starters/README.md#emojicode).

```bash
cd emojicode
make test                          # 22 assertions testtube + tests/exemple.in (sortie comparée)
make run INPUT=../upstream/gqs.txt
```

Résultat recoupé avec un calcul indépendant en Python (même rapport, octet pour octet).

## Pas à pas

### 1. Le parseur ne panique plus : il lève une erreur (`codadvent.emojic`, `🔢`)

Le squelette fait `🍺🐽symboles symbole❗️`. `🐽` renvoie un optionnel, et `🍺` le déballe de force : sur un symbole inconnu, tout le programme s'arrête (c'est le `KeyNotFoundException` du C#).

La version robuste change deux choses :

- la signature devient `➡️ 🔢🚧🚧` : la méthode renvoie un entier **ou** lève une erreur `🚧` ;
- la recherche passe par `↪️ 🐽symboles symbole❗️ ➡️ chiffre 🍇 … 🍉 🙅 🍇 🚨🆕🚧 🔤symbole inconnu « 🧲symbole🧲 »🔤❗️ 🍉`, une affectation conditionnelle : le bloc ne s'exécute que si l'optionnel contient une valeur.

Une ligne vide (0 octet, mesuré avec `📐`) est refusée elle aussi. Sinon elle vaudrait 0 et fausserait la moyenne.

Le calcul reste celui de Horner : `valeur = valeur × 5 + chiffre`, symbole par symbole, de gauche à droite. `🎶` découpe en graphèmes, ce qui fait que `☃` (3 octets) ou `🦌` (4 octets) comptent chacun pour un seul symbole.

### 2. La moyenne au dixième (`📊`)

Piège du runtime : `🔡 x 1❗️` **tronque** (`190.86` → `190.8`), et un réel comme `0.3` vaut en mémoire `0.2999…`. La moyenne est donc convertie en dixièmes arrondis avec `🏇` (`🔢🏇🤜💯somme❗️ ✖️ 10.0 ➗ 💯nombre❗️🤛❗️❗️`). Le texte est ensuite assemblé avec des divisions entières : `dixièmes ➗ 10`, un point, puis `dixièmes 🚮 10` (le reste). Le signe est traité à part, sinon `-0.3` deviendrait `0.-3`.

### 3. Le rapport (`📋`)

- `🔫texte 🔤❌n🔤❗️` découpe en lignes. Si le fichier se termine par un retour à la ligne, la dernière « ligne » est vide : `🐼` la retire.
- Un `❌r` final (fichier Windows) est retiré avec `🔪`.
- Chaque ligne passe par `🆗 valeur 🔢🐇⛄ ligne❗️ 🍇 … 🍉 🙅 erreur 🍇 … 🍉`. En cas de succès, la valeur s'ajoute à la somme. En cas d'erreur, la ligne rejoint la liste `aCorriger`. Dans les deux cas, la boucle continue : c'est le cœur de la mission (« signalées, mais ne doivent pas interrompre le traitement »).
- Le rapport est une liste de lignes jointe avec `🆕🔡 rapport 🔤❌n🔤❗️`. Il gère le pluriel (`1 ligne` / `N lignes`), l'absence de ligne à corriger et l'absence de ligne valide, qui évite une division par zéro.

`📋` prend un texte et renvoie un texte, sans lire de fichier : c'est ce qui permet de le tester directement dans `test.emojic`.

### 4. Le programme (`main.emojic`)

`🏁 ➡️ 🔢` renvoie un code de sortie. Le programme vérifie l'argument, lit le fichier avec `🆗 octets 📇🐇📄 chemin❗️` (fichier illisible : message et code 1), décode l'UTF-8 avec `↪️ 🔡octets❗️ ➡️ texte`, puis affiche le rapport.

Limite connue : sur de l'UTF-8 invalide, `🔡` fait planter le runtime (segfault) au lieu de renvoyer un optionnel vide. C'est un bug d'Emojicode 1.0 beta 2.

### 5. Les tests (`test.emojic`)

- Les 8 cas officiels, déballés avec `🍺` (une erreur ferait paniquer la suite, ce qui reste un échec visible).
- `💥`, une assertion maison : la ligne doit être refusée, avec le bon message d'erreur.
- `📊` : arrondi, négatifs, zéro.
- `📋` : cas nominal, retour à la ligne final, CRLF, fichier sans aucune ligne valide.
- `tests/exemple.in` → `tests/exemple.out` : le programme complet, de bout en bout.

---

*Assisté par l'IA (Claude).*
