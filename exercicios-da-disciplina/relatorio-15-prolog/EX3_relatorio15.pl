% fatos: rotas de mão única (origem, destino, meio) - meio: estrada, rio ou mar
rota(solaris, vila_rio, estrada).
rota(solaris, pinhal, estrada).
rota(vila_rio, porto_azul, rio).
rota(vila_rio, pinhal, rio).
rota(pinhal, forte_cinza, estrada).
rota(pinhal, rocha_negra, estrada).
rota(forte_cinza, gelo_alto, estrada).
rota(porto_azul, coral, mar).
rota(porto_azul, areia_dourada, mar).
rota(coral, areia_dourada, mar).
rota(areia_dourada, brasa, estrada).
rota(brasa, rocha_negra, estrada).
rota(gelo_alto, rocha_negra, rio).

% caso base: existe uma rota direta de Origem para Destino por esse Meio
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).

% passo recursivo: existe uma rota de Origem para um intermediário Z por esse Meio
% e de Z se chega ao Destino utilizando o mesmo Meio
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),
    por_meio(Z, Destino, Meio).

% consulta equivalente no modo interativo:
% ?- por_meio(solaris, Destino, estrada).

% ponto de entrada automático para execução no SWISH Prolog
:- initialization(main).

main :-
    write('=== Destinos de Solaris por Estrada ==='), nl,
    % findall coleta todos os destinos alcançáveis só por estrada (incluindo duplicatas)
    findall(Destino, por_meio(solaris, Destino, estrada), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup).