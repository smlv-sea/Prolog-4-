% Факты о родительских отношениях
parent(charlie, alice).
parent(charlie, bob).
parent(diane, alice).
parent(diane, bob).

parent(gregory, emily).
parent(gregory, fred).
parent(harry, emily).
parent(harry, fred).

parent(ian, diane).
parent(ian, gregory).
parent(jack, diane).
parent(jack, gregory).
parent(kevin, diane).
parent(kevin, gregory).

parent(michael, kevin).
parent(michael, linda).
parent(norman, kevin).
parent(norman, linda).

parent(oscar, fred).
parent(oscar, ann).

% Предикат для проверки, что два человека различны
different(X, Y) :- X \= Y.

% Предикат для нахождения всех партнёров человека 
partners(Person, Partner) :-
    parent(Child, Person),
    parent(Child, Partner),
    different(Person, Partner).

% Проверка, что у человека есть дети от двух разных людей
has_children_from_two_different_partners(Person) :-
    % Находим первого партнёра и первого ребёнка
    parent(Child1, Person),
    parent(Child1, Partner1),
    different(Person, Partner1),
    
    % Находим второго партнёра и второго ребёнка 
    parent(Child2, Person),
    parent(Child2, Partner2),
    different(Person, Partner2),
    different(Partner1, Partner2),
    
% Убеждаемся, что это разные дети 
    Child1 \= Child2.