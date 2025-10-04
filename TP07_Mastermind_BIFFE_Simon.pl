% nBienPlace(+Code1, +Code2, -BP)
nBienPlace([], [], 0).
nBienPlace([E1|R1], [T2|R2], BP) :- 
    dif(E1, T2), 
    nBienPlace(R1, R2, BP).
nBienPlace([T|R1], [T|R2], BP) :- 
    nBienPlace(R1, R2, BP2), 
    BP is BP2 + 1.

% longueur(+L, -N)
longueur([], 0).
longueur([_|R1], N) :- 
    longueur(R1, N2), 
    N is N2 + 1.

% gagne(+Code1, +Code2)
gagne(Code1, Code2) :- 
    longueur(Code1, N), 
    nBienPlace(Code1, Code2, N).

% element(+E, +L)
element(_, []) :- false.
element(E, [E2|R1]) :- 
    dif(E, E2), 
    element(E, R1).
element(E, [E|_]).

% enleve(+E, +L1, -L2)
enleve(_, [], []).
enleve(E, [E|R1], R1).
enleve(E, [E2|R1], [E2|R2]) :- 
    E \= E2, 
    enleve(E, R1, R2).

% enleveBP(+Code1, +Code2, -Code1Bis, -Code2Bis)
enleveBP([], [], [], []).
enleveBP([E1|R1], [E2|R2], [E1|R3], [E2|R4]) :- 
    dif(E1, E2), 
    enleveBP(R1, R2, R3, R4).
enleveBP([E|R1], [E|R2], R3, R4) :- enleveBP(R1, R2, R3, R4).

% nMalPlacesAux(+Code1, +Code2, -MP)
nMalPlacesAux([], _, 0).
nMalPlacesAux([E1|R1], Code2, MP) :- 
    element(E1, Code2), 
    enleve(E1, Code2, R2), 
    nMalPlacesAux(R1, R2, MP2), MP is MP2 + 1.
nMalPlacesAux([E1|R1], Code2, MP) :- 
    \+ element(E1, Code2),
    nMalPlacesAux(R1, Code2, MP).

% nMalPlaces(+Code1, +Code2, -MP)
nMalPlaces(Code1, Code2, MP) :- 
    nMalPlacesAux(Code1, Code2, MP2), 
    nBienPlace(Code1, Code2, BP), MP is MP2 - BP.


% codeur(+M, +N, -Code)
codeur(M, _, _) :- 
    M =< 0,
    throw('Codeur: M doit être supérieur à 0').
codeur(_, N, []) :- N =< 0.
codeur(M, N, [Code|R]) :- 
    N > 0,
    M1 is M + 1,
    N1 is N - 1,
    random(1, M1, Code), 
    codeur(M, N1, R).


% jouer(+Code, +Max)
jouer(Code, Max) :-
    format('Il reste ~w coup(s).~nDonner un code : ~n', [Max]),
    read(CodeInput),
    nBienPlace(Code, CodeInput, BP),
    nMalPlaces(Code, CodeInput, MP),
    format('BP : ~w / MP : ~w~n~n', [BP, MP]),
    Max2 is Max - 1,
    finTour(Code, CodeInput, Max2).

% finTour(+Code1, +Code2, +Max)
finTour(Code1, Code2, _) :- 
    gagne(Code1, Code2), 
    format('Gagné !!!~n').
finTour(Code1, Code2, Max) :- 
    Max =< 0, 
    \+ gagne(Code1, Code2),
    format('Perdu !!!~nLe code était ~w.', [Code1]).
finTour(Code1, Code2, Max) :- 
    Max > 0, 
    \+ gagne(Code1, Code2), 
    jouer(Code1, Max).

% jouons(+M, +N, +Max)
jouons(M, N, Max) :-
    codeur(M, N, Code),
    jouer(Code, Max).

% liste_couleurs(+Min, +Max, -L)
liste_couleurs(Max, Max, [Max]).
liste_couleurs(Min, Max, [Min|R1]) :- 
    Min =< Max,
    Min2 is Min + 1,
    liste_couleurs(Min2, Max, R1).

% dernier(+Liste, -E)
dernier([E], E).
dernier([_|R], E) :- dernier(R, E).

% gen(+M, +N, -Code)
gen(M, _, _) :- 
    M =< 0,
    throw('Gen: M doit être supérieur à 0').
gen(_, N, []) :- N =< 0.
gen(M, N, [Code|R]) :- 
    N > 0,
    N1 is N - 1,
    liste_couleurs(1, M, Colors),
    member(Code, Colors),
    gen(M, N1, R).

% extract_codes(+Historique, -Codes)
extract_codes([], []).
extract_codes([(Code, _, _)|R1], [Code|R2]) :- extract_codes(R1, R2).

% test(+Code, +Historique)
test(Code, Historique) :-
    % Niveau 0
    extract_codes(Historique, Codes),
    \+ member(Code, Codes),
    dernier(Historique, (Code2, BP, MP)),
    % Niveau 1
    nBienPlace(Code, Code2, BP),
    % Niveau 2
    nMalPlaces(Code, Code2, MP).

% test_niveau_0(+Code, +Historique)
test_niveau_0(Code, Historique_codes) :- \+ member(Code, Historique_codes).

% test_niveau_1(+Code, +Historique)
test_niveau_1(Code, Historique) :-
    dernier(Historique, (Code2, BP, _)),
    nBienPlace(Code, Code2, BP).

% test_niveau_2(+Code, +Historique)
test_niveau_2(Code, Historique) :-
    dernier(Historique, (Code2, _, MP)),
    nMalPlaces(Code, Code2, MP).

% Tests
% | ?- nBienPlace([1, 2, 3, 4], [1, 2, 3, 4], Beta_test).
% Beta_test = 4.
% | ?- nBienPlace([1, 2, 3, 4], [4, 3, 2, 1], Beta_test).
% Beta_test = 0
% | ?- longueur([1, 2, 3, 4], N_test).
% N_test = 4.
% | ?- gagne([1, 2, 3, 4], [1, 2, 3, 4]).
% true.
% | ?- gagne([1, 2, 3, 4], [4, 3, 2, 1]).
% false.
% | ?- element(1, [1, 2, 3, 4]).
% true.
% | ?- element(5, [1, 2, 3, 4]).
% false.
% | ?- element(1, [2, 3, 4, 1]).
% true
% | ?- enleve(1, [2, 3, 1], Beta).
% Beta = [2, 3]
% | ?- enleve(1, [2, 3, 4], Beta).
% Beta = [2, 3, 4]
% | ?- enleve(1, [1, 2, 3], Beta).
% Beta = [2, 3]
% | ?- enleveBP([1, 2, 3, 4], [1, 2, 3, 4], Beta1, Beta2).
% Beta1 = Beta2, Beta2 = [].
% | ?- enleveBP([1, 2, 3, 4], [4, 3, 2, 1], Beta1, Beta2).
% Beta1 = [1, 2, 3, 4],
% Beta2 = [4, 3, 2, 1]
% | ?- enleveBP([1, 2, 3, 4], [1, 3, 3, 1], Beta1, Beta2).
% Beta1 = [2, 4],
% Beta2 = [3, 1]
% | ?- nMalPlaces([1, 2, 3, 4], [1, 2, 3, 4], Beta_test).
% Beta_test = 0
% | ?- nMalPlaces([1, 2, 3, 4], [4, 3, 2, 1], Beta_test).
% Beta_test = 4
% | ?- nMalPlaces([1, 2, 3, 4], [1, 4, 3, 1], Beta_test).
% Beta_test = 1
% | ?- codeur(4, 4, Beta).
% Beta = [4, 3, 3, 2]
% | ?- codeur(4, 0, Beta).
% Beta = []
% | ?- codeur(0, 4, Beta).
% ERROR: Unhandled exception: 'Codeur: M doit être supérieur à 0'
% | ?- codeur(4, 3, Beta).
% Beta = [2, 1, 2]
% | ?- codeur(4, 5, Beta).
% Beta = [1, 1, 4, 4, 2]
% | ?- jouer([1, 2, 3, 4], 3).