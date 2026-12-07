# Chapitre 2 — Le registre corrompu

> Source : https://codadvent.fr/?day=2

> Merci d’être resté.\
> Après ce que tu as découvert hier, tu aurais pu refuser de t’impliquer.\
> La menace est réelle. Et elle est toujours là.\
> Elle ne détruit pas nos systèmes frontalement.\
> Elle les altère. Lentement. Silencieusement.

À l’atelier, quelque chose ne tourne pas rond. Le **registre des enfants** — celui qui décide qui recevra un cadeau… ou un morceau de charbon — continue de fonctionner. Les décisions prises sont **cohérentes**.

Les résultats semblent **corrects**.

Et pourtant… les lutins ont compris que **le problème est ailleurs**.

Le registre n’a pas été inversé. Il a été **modifié de l’intérieur**.

## Un code altéré

En examinant le programme qui gère le registre, les lutins ont fait une découverte inquiétante. Le code a été écrit **il y a très longtemps**, à une époque où personne n’imaginait que **des perturbations venues d’ailleurs** puissent atteindre nos systèmes.

Depuis, quelque chose l’a **déformé**.

- Les noms ne veulent plus rien dire
- La structure est devenue difficile à suivre
- Le sens du code semble s’être effacé

Et pourtant…

- Le programme est toujours **fonctionnel**
- Le comportement observé est **stable**
- Tous les **tests automatisés passent**

Les tests sont devenus la seule barrière fiable : ils garantissent que, malgré l’altération du code, **le comportement attendu est toujours respecté**.

## Ta mission

Tu dois **redonner du sens à ce code**, **sans jamais modifier ce qu’il fait**.

Pour cela, tu dois renommer tout ce qui est nécessaire (classe, méthodes, variables, ...)

Ce qui est interdit :

- Modifier la logique
- Ajouter des commentaires
- Changer les tests

> Le code doit rester strictement équivalent.\
> Les tests sont la vérité.

Voici à quoi ressemble le code retrouvé :

``` java
public final class A {
    public static boolean B(String x) {
        if (x == null || x.isEmpty())
            return false;

        int y = 0;
        int z = 0;

        for (int i = 0; i < x.length(); i++) {
            char c = x.charAt(i);
            if (c == '+') y++;
            else if (c == '-') z++;
            else return false;
        }

        return y > z;
    }
}
```

> Le comportement est intact.\
> Le sens, lui, a disparu.\
> Les tests protègent la vérité.\
> À toi de lui redonner un nom.
