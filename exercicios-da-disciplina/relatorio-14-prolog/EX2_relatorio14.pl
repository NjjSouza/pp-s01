% ==========================================
% RELATÓRIO 14 - EXERCÍCIO 2: NINJA VERSÁTIL
% ==========================================

% fatos: vila de origem (ninja, vila)
vila(naruto, konoha).
vila(sasuke, konoha).
vila(sakura, konoha).
vila(kakashi, konoha).
vila(jiraiya, konoha).
vila(tsunade, konoha).
vila(hiruzen, konoha).
vila(hashirama, konoha).
vila(minato, konoha).
vila(guy, konoha).
vila(lee, konoha).
vila(hinata, konoha).
vila(shikamaru, konoha).
vila(gaara, suna).
vila(kisame, kiri).
vila(deidara, iwa).
vila(nagato, ame).

% fatos: natureza do chakra (ninja, elemento)
natureza(naruto, vento).
natureza(sasuke, fogo).
natureza(sasuke, raio).
natureza(sakura, terra).
natureza(kakashi, raio).
natureza(kakashi, agua).
natureza(kakashi, terra).
natureza(jiraiya, fogo).
natureza(jiraiya, terra).
natureza(hiruzen, fogo).
natureza(hiruzen, terra).
natureza(hashirama, terra).
natureza(hashirama, agua).
natureza(tobirama, agua).
natureza(obito, fogo).
natureza(itachi, fogo).
natureza(itachi, agua).
natureza(asuma, vento).
natureza(gaara, vento).
natureza(deidara, terra).
natureza(deidara, raio).
natureza(kisame, agua).
natureza(boruto, raio).
natureza(boruto, vento).

% regra: verdadeiro se o ninja for de Konoha e tiver pelo menos duas naturezas distintas
% X \= Y garante que as duas naturezas encontradas são diferentes entre si
ninja_versatil(Ninja) :-
    vila(Ninja, konoha),
    natureza(Ninja, X),
    natureza(Ninja, Y),
    X \= Y.

% consulta equivalente no modo interativo:
% ?- ninja_versatil(Ninja).

% ponto de entrada automático para execução no OneCompiler
:- initialization(main).

main :-
    write('=== Ninjas Versateis de Konoha ==='), nl,
    % findall coleta todos os ninjas versáteis (incluindo duplicatas por backtracking)
    findall(Ninja, ninja_versatil(Ninja), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup),
    halt.