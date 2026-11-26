% ==========================================
% RELATÓRIO 14 - EXERCÍCIO 1: APRENDIZ DE ELITE
% ==========================================

% fatos: linhagem de treinamento (mestre, discípulo)
mestre(kakashi, naruto).
mestre(kakashi, sasuke).
mestre(kakashi, sakura).
mestre(orochimaru, sasuke).
mestre(sasuke, boruto).
mestre(naruto, boruto).

% fatos: natureza do chakra (ninja, elemento)
natureza(naruto, vento).
natureza(sasuke, fogo).
natureza(sasuke, raio).
natureza(sakura, terra).
natureza(boruto, raio).
natureza(boruto, vento).

% regra: verdadeiro se o ninja for discípulo de Kakashi ou de Sasuke
% e possuir natureza de chakra raio ou fogo
aprendiz_de_elite(Ninja) :-
    (mestre(kakashi, Ninja) ; mestre(sasuke, Ninja)),
    (natureza(Ninja, raio) ; natureza(Ninja, fogo)).

% consulta equivalente no modo interativo:
% ?- aprendiz_de_elite(Ninja).

% ponto de entrada automático para execução no OneCompiler
:- initialization(main).

main :-
    write('=== Aprendizes de Elite ==='), nl,
    % findall coleta todas as soluções da regra numa lista (incluindo duplicatas)
    findall(Ninja, aprendiz_de_elite(Ninja), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup),
    halt.