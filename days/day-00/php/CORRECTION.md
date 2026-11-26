# Jour 0 — SockMatch : correction

## Symptôme

Deux chaussettes strictement identiques ne sont jamais reconnues comme une paire. Le test `two strictly identical socks` échoue.

## Cause

Le score d'une paire identique vaut **105** :

| Critère | Points |
|---|---:|
| Motif | 25 |
| Couleur | 20 |
| Matière | 20 |
| Taille (0 d'écart) | 20 |
| Pouvoir chauffant (0 d'écart) | 15 |
| Bonus qualité | 5 |
| **Total** | **105** |

Or `isPair` comparait le score avec une égalité stricte (`=== 100`), alors que la règle métier dit qu'il y a paire **dès que le score atteint 100 ou plus**. Avec le bonus, le cas parfait dépasse toujours 100, donc il n'était jamais une paire.

## Correction

Dans `src/sockmatch/SockMatcher.php` :

- `isPair` teste désormais `score >= 100` au lieu de `score === 100` ;
- la constante `PERFECT_MATCH_SCORE` devient `PAIR_THRESHOLD` : elle ne représente pas le score parfait (105), mais le seuil à partir duquel deux chaussettes forment une paire.

`computeCompatibilityScore` n'a pas changé. Le score de 105 et le bonus qualité sont conformes à la règle (« une paire strictement identique dépasse donc les 100 points grâce au bonus »).

## Piste écartée

Plafonner le score à 100 dans `computeCompatibilityScore` fait passer les tests, mais fausse le score affiché à l'utilisateur et annule le bonus qualité. En effet, sans bonus, on n'atteint 100 que si les cinq critères sont identiques, et c'est justement le cas où le bonus s'applique.

## Vérification

Les tests ne sont pas modifiés.

```bash
composer install && composer test   # 5 passed
```
