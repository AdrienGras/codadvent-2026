Jour 1 : Le message sous la surface
Décode des groupes de 8 bits écrits en 0 et 1 séparés par une espace
et écrit chaque octet obtenu tel quel sur la sortie standard

ATTENTION : ces commentaires évitent les huit instructions du langage
ainsi que le point d'exclamation (que beef prend pour une entrée embarquée)
d'où l'absence de virgule et de point dans le texte

Plan de la bande
  case 0 : C    caractère lu (un bit en ASCII ou un séparateur)
  case 1 : D    caractère suivant lu par anticipation après un séparateur
  case 2 : ACC  octet en cours de construction
  case 3 : T    case de travail
  case 4 : N    compteur des bits restants dans le groupe

Bloc TRAITER LE BIT (part de C et y revient avec C à 0)
  1) ACC devient ACC fois 2 : on vide ACC dans T en ajoutant 2 à chaque tour
     puis on remet T dans ACC
  2) C perd 48 (code ASCII du chiffre zéro) via T : 6 tours de 8
     donc C vaut 0 ou 1
  3) on vide C dans ACC

Lecture du premier caractère
,
Tant que C est non nul (il reste un groupe à décoder)
[
  Premier bit du groupe : TRAITER LE BIT
  >>[->++<]>[-<+>]<<<
  >>>++++++[<<<-------->>>-]<<<
  [->>+<<]

  N reçoit 7 (les 7 bits restants)
  >>>>+++++++
  Tant que N est non nul
  [
    retour sur C et lecture du bit suivant
    <<<<,
    TRAITER LE BIT
    >>[->++<]>[-<+>]<<<
    >>>++++++[<<<-------->>>-]<<<
    [->>+<<]
    retour sur N qui perd 1
    >>>>-
  ]

  Sur ACC : écriture de l'octet puis remise à zéro
  <<.[-]

  Retour sur C et lecture du séparateur
  (espace ou fin d'entrée qui donne 0 avec EOF_MODE zero)
  <<,
  Si c'est un séparateur : on l'efface et on lit le caractère suivant dans D
  [[-]>,<]
  D passe dans C : premier bit du groupe suivant ou 0 en fin d'entrée
  >[-<+>]<
]
