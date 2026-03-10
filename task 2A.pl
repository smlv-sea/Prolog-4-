% Удаление каждого третьего элемента
remove_third([], _, []).
remove_third([X], _, [X]).
remove_third([X,Y], _, [X,Y]).
remove_third([X,Y,_|Tail], _, [X,Y|Result]) :-
    remove_third(Tail, 1, Result).


remove_third(List, Result) :-
    remove_third(List, 1, Result).