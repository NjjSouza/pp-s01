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

% fatos: cidades sitiadas (cidade) - ninguém entra nem passa por elas
sitiada(pinhal).
sitiada(coral).

% caso base: existe uma rota direta de Origem para Destino e o Destino não está sitiado
rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),
    \+ sitiada(Destino).

% passo recursivo: existe uma rota de Origem para um intermediário Z que não está sitiado
% e existe uma rota segura de Z até o Destino
rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),
    \+ sitiada(Z),
    rota_segura(Z, Destino).

% consultas equivalentes no modo interativo:
% ?- rota_segura(solaris, Destino).
% ?- rota_segura(solaris, forte_cinza).

% ponto de entrada automático para execução no SWISH Prolog
:- initialization(main).

main :-
    write('=== Rotas Seguras de Solaris ==='), nl,
    % findall coleta todos os destinos seguros a partir de solaris (incluindo duplicatas)
    findall(Destino, rota_segura(solaris, Destino), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup),
    nl,
    write('=== Chega ate forte_cinza com seguranca? ==='), nl,
    % verifica se existe rota segura de solaris até forte_cinza
    (   rota_segura(solaris, forte_cinza)
    ->  writeln(true)
    ;   writeln(false)
    ).