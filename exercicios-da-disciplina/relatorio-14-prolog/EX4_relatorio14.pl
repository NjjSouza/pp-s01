% ==========================================
% RELATÓRIO 14 - EXERCÍCIO 4: LINHAGEM
% ==========================================

% fatos: linhagem de treinamento (mestre, discípulo)
mestre(hashirama, hiruzen).
mestre(tobirama, hiruzen).
mestre(hiruzen, jiraiya).
mestre(hiruzen, tsunade).
mestre(hiruzen, orochimaru).
mestre(jiraiya, minato).
mestre(jiraiya, nagato).
mestre(jiraiya, naruto).
mestre(minato, kakashi).
mestre(minato, obito).
mestre(minato, rin).
mestre(kakashi, naruto).
mestre(kakashi, sasuke).
mestre(kakashi, sakura).
mestre(tsunade, sakura).
mestre(orochimaru, sasuke).
mestre(orochimaru, kabuto).
mestre(guy, lee).
mestre(guy, neji).
mestre(guy, tenten).
mestre(kurenai, hinata).
mestre(kurenai, kiba).
mestre(kurenai, shino).
mestre(asuma, shikamaru).
mestre(asuma, ino).
mestre(asuma, choji).
mestre(naruto, konohamaru).
mestre(sasuke, boruto).
mestre(naruto, boruto).

% caso base: M é mestre direto de D (relação de um único passo)
linhagem(M, D) :-
    mestre(M, D).

% passo recursivo: M é mestre de Z e Z está na linhagem de D
% isso permite encontrar discípulos indiretos através de intermediários Z
linhagem(M, D) :-
    mestre(M, Z),
    linhagem(Z, D).

% consulta equivalente no modo interativo:
% ?- linhagem(jiraiya, Discipulo).

% ponto de entrada automático para execução no OneCompiler
:- initialization(main).

main :-
    write('=== Linhagem de Jiraiya ==='), nl,
    % findall coleta todos os discípulos diretos e indiretos de Jiraiya (incluindo duplicatas)
    findall(Discipulo, linhagem(jiraiya, Discipulo), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup),
    halt.