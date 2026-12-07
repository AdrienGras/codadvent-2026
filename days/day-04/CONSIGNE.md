# Chapitre 4 — Un rythme instable

> Source : https://codadvent.fr/?day=4

La nuit est tombée sur le Pôle Nord.

Le traîneau du Père Noël est prêt. Les rennes sont en place. La magie circule.

… et pourtant.

Depuis quelques heures, les lutins ont remarqué quelque chose d’inquiétant : **les clochettes du traîneau ne sonnent plus comme avant.**

Certaines résonnent trop fort. D’autres se superposent. Par moments, le rythme devient chaotique, presque… **étranger**.

Les capteurs dimensionnels sont formels : l’**U p s i d e D o w n** perturbe désormais **les séquences rythmiques** elles-mêmes.

## Pourquoi c’est grave ?

Le traîneau ne vole pas au hasard.

Il repose sur un **rythme précis**, une séquence parfaite de sons émis par les clochettes. Chaque clochette joue un rôle exact, à un instant précis.

Si le rythme est faux :

- les rennes se désynchronisent
- les portails ne s’ouvrent pas
- et le traîneau reste cloué au sol

> Un seul battement manquant, et le voyage devient impossible.

## Ce que les lutins ont sauvé

Avant que les perturbations ne s’intensifient, les lutins ont réussi à extraire :

- un **enregistrement fiable**
- contenant les **10 000 premiers sons attendus**

Cet enregistrement servira de **référence** pour valider ton programme.

## Ta mission

Écrire un programme qui, pour une séquence de clochettes numérotées de `1` à `n`, génère **le son exact émis par chaque clochette**, selon les règles ci-dessous.

Chaque clochette doit être traitée **dans l’ordre**, sans exception.

## Règles d’émission des sons

Pour chaque numéro de clochette `n` (en commençant à `1`) :

| Condition                                  | Son émis |
|--------------------------------------------|----------|
| `n` est strictement supérieur au précédent | `DING`   |
| `n` est pair                               | `DONG`   |
| `n` est un multiple de `4`                 | `CLANG`  |

Si **plusieurs règles s’appliquent**, les sons doivent être :

- **concaténés**
- séparés par `-`
- **dans cet ordre strict** : `DING → DONG → CLANG`

### Exemple

Pour `n = 10`, la sortie attendue est :

    DING
    DING-DONG
    DING
    DING-DONG-CLANG
    DING
    DING-DONG
    DING
    DING-DONG-CLANG
    DING
    DING-DONG

- `n` est un entier positif
- `1 ≤ n ≤ 10 000`
- Le programme doit produire **une sortie pour chaque clochette**

> Quand le chaos s’installe, ce sont les règles simples qui restaurent l’harmonie.\
> Même l’Upside Down respecte encore une logique… tant qu’on sait l’écouter.
