% grafos_v3.pl - version final
% Navegacion en grafo dirigido con backtracking

% hechos: arco(Origen, Destino, Costo)
arco(vancouver,  edmonton,   16).
arco(vancouver,  calgary,    13).
arco(edmonton,   saskatoon,  12).
arco(calgary,    edmonton,    4).
arco(calgary,    regina,     14).
arco(saskatoon,  winnipeg,   20).
arco(regina,     saskatoon,   7).
arco(regina,     winnipeg,    4).

% existe conexion directa entre X e Y?
conectado(X, Y) :- arco(X, Y, _).

% vecinos de X con sus costos
vecinos(X, Y, C) :- arco(X, Y, C).

% X tiene al menos una arista saliente?
tiene_aristas(X) :- arco(X, _, _), !.

% es posible viajar de X a Y (cualquier numero de saltos)?
puede_viajar(X, Y) :-
    camino(X, Y, [X], _).

% devuelve el camino completo y el costo total
encontrar_ruta(X, Y, Camino, Costo) :-
    camino(X, Y, [X], CaminoInv),
    reverse(CaminoInv, Camino),
    costo_camino(Camino, Costo).

% caso base: ya llegamos
camino(X, X, Visitados, Visitados).

% caso recursivo: ir a un vecino no visitado
camino(X, Y, Visitados, Resultado) :-
    arco(X, Siguiente, _),
    \+ member(Siguiente, Visitados),
    camino(Siguiente, Y, [Siguiente|Visitados], Resultado).

% suma el costo de todos los arcos en un camino
costo_camino([_], 0).
costo_camino([X, Y | Resto], Total) :-
    arco(X, Y, C),
    costo_camino([Y | Resto], CostoResto),
    Total is C + CostoResto.

% --- consultas de ejemplo ---
% ?- conectado(saskatoon, vancouver).
% ?- vecinos(regina, D, C).
% ?- tiene_aristas(winnipeg).
% ?- puede_viajar(edmonton, calgary).
% ?- encontrar_ruta(vancouver, winnipeg, C, T).
