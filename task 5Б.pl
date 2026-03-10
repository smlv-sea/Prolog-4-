my_flatten([], []).    % Пустой список превращается в пустой список

% Убираем все уровни вложенности
my_flatten([Head|Tail], FlatList) :-
    my_flatten(Head, FlatHead),
    my_flatten(Tail, FlatTail),
    append(FlatHead, FlatTail, FlatList).

% Элемент превращаем в список из одного элемента
my_flatten(Element, [Element]) :-
    \+ is_list(Element).