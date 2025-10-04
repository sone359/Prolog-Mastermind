# Mastermind en Prolog

## Utilisation

### Lancement de SWI-Prolog

#### En local

Téléchargez SWI-Prolog (disponible dans Ubuntu Software pour les systèmes dérivés de Ubuntu) puis inscrivez dans la console :

    swipl [path]

avec "path" le chemin absolu ou relatif du fichier "TP06_Mastermind_BIFFE_Simon.pl".

#### En ligne

Allez sur [SWISH](https://swish.swi-prolog.org/ "SWISH") puis coller le contenu du fichier "TP06_Mastermind_BIFFE_Simon.pl" dans la zone à gauche après avoir créé un programme.

### Lancer le mastermind

Dans la console, tapez 

    jouons(5, 4, 6).

pour générer un code secret de quatre éléments parmi cinq chiffres allant de 1 à 5 et tenter de découvrir ce code en 6 essais au maximum.

A chaque proposition de code de la part du joueur dans la console, le programme indique au joueur le nombre de couleurs bien placées (noté BP) et le nombre de couleurs mal placées (noté MP). Chaque proposition doit être écrite dans la console sous la forme :

    [chiffre1, chiffre2, chiffre3...]. 

Vous pouvez modifier le premier paramètre M de la fonction jouons(+M, +N, +Max) pour modifier le nombre de couleurs pouvant faire parti du code, le paramètre N pour modifier la taille du code et le paramètre Max pour modifier le nombre d'essais offerts au joueur. Il est à noter que le nombre de couleurs M ne peut pas être inférieur à 1 sous peine de déclencher une erreur.

## Exemples d'utilisation des fonctions utilitaires

```prolog
| ?- nBienPlace([1, 2, 3, 4], [1, 2, 3, 4], Beta_test).
Beta_test = 4.
| ?- nBienPlace([1, 2, 3, 4], [4, 3, 2, 1], Beta_test).
Beta_test = 0
| ?- longueur([1, 2, 3, 4], N_test).
N_test = 4.
| ?- gagne([1, 2, 3, 4], [1, 2, 3, 4]).
true.
| ?- gagne([1, 2, 3, 4], [4, 3, 2, 1]).
false.
| ?- element(1, [1, 2, 3, 4]).
true.
| ?- element(5, [1, 2, 3, 4]).
false.
| ?- element(1, [2, 3, 4, 1]).
true
| ?- enleve(1, [2, 3, 1], Beta).
Beta = [2, 3]
| ?- enleve(1, [2, 3, 4], Beta).
Beta = [2, 3, 4]
| ?- enleve(1, [1, 2, 3], Beta).
Beta = [2, 3]
| ?- enleveBP([1, 2, 3, 4], [1, 2, 3, 4], Beta1, Beta2).
Beta1 = Beta2, Beta2 = [].
| ?- enleveBP([1, 2, 3, 4], [4, 3, 2, 1], Beta1, Beta2).
Beta1 = [1, 2, 3, 4],
Beta2 = [4, 3, 2, 1]
| ?- enleveBP([1, 2, 3, 4], [1, 3, 3, 1], Beta1, Beta2).
Beta1 = [2, 4],
Beta2 = [3, 1]
| ?- nMalPlaces([1, 2, 3, 4], [1, 2, 3, 4], Beta_test).
Beta_test = 0
| ?- nMalPlaces([1, 2, 3, 4], [4, 3, 2, 1], Beta_test).
Beta_test = 4
| ?- nMalPlaces([1, 2, 3, 4], [1, 4, 3, 1], Beta_test).
Beta_test = 1
| ?- codeur(4, 4, Beta).
Beta = [4, 3, 3, 2]
| ?- codeur(4, 0, Beta).
Beta = []
| ?- codeur(0, 4, Beta).
ERROR: Unhandled exception: 'Codeur: M doit être supérieur à 0'
| ?- codeur(4, 3, Beta).
Beta = [2, 1, 2]
| ?- codeur(4, 5, Beta).
Beta = [1, 1, 4, 4, 2]
| ?- jouer([1, 2, 3, 4], 3).
```

## Auteur

Simon Biffe

## Date de création

30/05/2024

## Date de la dernière modification

09/06/2024