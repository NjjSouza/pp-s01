% fatos: reino de cada cidade (cidade, reino)
reino(solaris, aurelia).
reino(vila_rio, aurelia).
reino(porto_azul, aurelia).
reino(pinhal, norvia).
reino(forte_cinza, norvia).
reino(gelo_alto, norvia).
reino(coral, sulmar).
reino(areia_dourada, sulmar).
reino(brasa, kragh).
reino(rocha_negra, kragh).

% fatos: alianças entre reinos (reinoA, reinoB) - valem nos dois sentidos
alianca(aurelia, norvia).
alianca(sulmar, aurelia).

% fatos: cidade-base de cada mercador (mercador, cidade)
base(lia, solaris).
base(oren, forte_cinza).
base(tavi, coral).
base(bruk, rocha_negra).
base(mira, porto_azul).
base(sael, areia_dourada).
base(ivo, gelo_alto).
base(dara, brasa).

% fatos: licenças de comércio (mercador, reino)
licenca(lia, aurelia).
licenca(oren, aurelia).
licenca(oren, norvia).
licenca(tavi, aurelia).
licenca(bruk, aurelia).
licenca(mira, sulmar).
licenca(sael, aurelia).
licenca(ivo, norvia).
licenca(dara, aurelia).

% fatos: mercadores banidos (mercador)
banido(sael).

% regra: verdadeiro se existir aliança entre R1 e R2 em qualquer um dos dois sentidos
aliado(R1, R2) :-
    alianca(R1, R2) ;
    alianca(R2, R1).

% regra: verdadeiro se o mercador tiver licença para o reino, sua cidade-base
% pertencer a esse reino ou a um reino aliado a ele, e não estiver banido
% \+ banido(Mercador) garante que mercadores banidos sejam descartados
mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, ReinoBase),
    (ReinoBase = Reino ; aliado(ReinoBase, Reino)),
    \+ banido(Mercador).

% consulta equivalente no modo interativo:
% ?- mercador_apto(Mercador, aurelia).

% ponto de entrada automático para execução no SWISH Prolog
:- initialization(main).

main :-
    write('=== Mercadores Aptos em Aurelia ==='), nl,
    % findall coleta todas as soluções da regra numa lista (incluindo duplicatas)
    findall(Mercador, mercador_apto(Mercador, aurelia), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup).