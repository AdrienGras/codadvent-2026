# Chapitre 6 — Un système trop fragile…

> Source : https://codadvent.fr/?day=6

Les lutins commencent à le comprendre : l’**Upside Down** ne se contente plus de fissurer les murs de l’atelier.

Il **s’attaque désormais aux symboles eux-mêmes**.

Depuis plusieurs jours, leurs machines de calcul affichent des résultats incohérents. Des valeurs impossibles. Des lignes entières deviennent illisibles, comme si quelque chose… **grattait à l’intérieur des données**.

> Ce n’est pas un bug classique.\
> Quelque chose essaie de forcer son entrée. — Lutin analyste

## Le cœur du problème : le système GQS

Toutes les données critiques du traîneau reposent sur un ancien système de numération : les **Glacial Quantifier Symbols (GQS)**.

Un système élégant, gravé dans la glace, utilisé depuis des générations.

Mais voilà le problème : **il n’a jamais été conçu pour résister à une corruption venue d’un autre monde.**

La moindre anomalie :

- un symbole inconnu
- un caractère altéré
- une intrusion venue de l’Upside Down

…et **tout le système s’effondre brutalement**.

## Le système de numération GQS

Chaque symbole correspond à une valeur bien précise :

| Symbole | Valeur décimale |
|---------|-----------------|
| ☃       | -2              |
| ❄       | -1              |
| 0       | 0               |
| \*      | +1              |
| ✦       | +2              |

Le GQS est basé sur des **puissances de 5** (1, 5, 25, 125, 625, …), comme notre système décimal est basé sur des puissances de 10.

Voici un exemple :

    ✦*0❄  =  (✦ × 125) + (* × 25) + (0 × 5) + (❄ × 1)
           =  (2 × 125) + (1 × 25) + (0) + (-1)
           =  250 + 25 - 1 = 274

## Ce que l’Upside Down a changé

Depuis peu, certaines lignes de données contiennent :

- des symboles inconnus
- des caractères humains
- des fragments qui **n’appartiennent pas à ce monde**

Si le système tente de les traiter telles quelles : **il plante immédiatement**.

Les lutins ont besoin de toi pour :

- empêcher l’effondrement total
- isoler les données corrompues
- continuer à exploiter ce qui peut encore être sauvé

## Ta mission

- Rendre le système GQS plus **robuste**.
- **Isoler les lignes défectueuses** pour que les lutins puissent potentiellement les réparer.
- **Calculer la moyenne des données valides**.

Les lignes invalides devront être **signalées**, mais **ne doivent pas interrompre le traitement**.

``` csharp
public static class ParserExtensions
{
    private static readonly Map Symbols = new()
    {
        {'☃', -2},
        {'❄', -1},
        {'0', 0},
        {'*', 1},
        {'✦', 2}
    };

    private static int ParseToDecimal(string input)
        => input.Reverse()
            .Select((c, index) => Symbols[c] * (int) Math.Pow(5, index))
            .Sum();

    public static int ToDecimal(this string input) => ParseToDecimal(input);
}
```

À partir du fichier `gqs.txt`, ton programme devra produire un résultat du type :

    ✅ Moyenne des GQS valides : 190.8

    3 lignes à corriger :
        Ligne 12 : 🎄abc
        Ligne 99 : ☃❄1
        Ligne 10999 : 🦌2023

> L’Upside Down adore les systèmes parfaits.\
> Parce qu’il n’y a rien de plus fragile que ce qui n’a jamais prévu l’erreur.
