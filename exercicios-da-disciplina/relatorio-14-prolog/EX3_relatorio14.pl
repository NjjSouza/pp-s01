% ==========================================
% RELATÓRIO 14 - EXERCÍCIO 3: RIVAIS DE TREINO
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

% fatos: clã (ninja, clã)
cla(naruto, uzumaki).
cla(nagato, uzumaki).
cla(boruto, uzumaki).
cla(sasuke, uchiha).
cla(itachi, uchiha).
cla(obito, uchiha).
cla(minato, namikaze).
cla(kakashi, hatake).
cla(hashirama, senju).
cla(tobirama, senju).
cla(tsunade, senju).
cla(hiruzen, sarutobi).
cla(asuma, sarutobi).
cla(konohamaru, sarutobi).
cla(hinata, hyuga).
cla(neji, hyuga).
cla(shikamaru, nara).
cla(ino, yamanaka).
cla(choji, akimichi).
cla(kiba, inuzuka).
cla(shino, aburame).

% regra: verdadeiro se A e B tiverem o mesmo mestre, não forem o mesmo ninja
% e pertencerem a clãs diferentes
% A \= B evita que um ninja seja rival de si mesmo
% ClaA \= ClaB garante que os clãs sejam distintos
rivais(A, B) :-
    mestre(Mestre, A),
    mestre(Mestre, B),
    A \= B,
    cla(A, ClaA),
    cla(B, ClaB),
    ClaA \= ClaB.

% consulta equivalente no modo interativo:
% ?- rivais(naruto, Rival).

% ponto de entrada automático para execução no OneCompiler
:- initialization(main).

main :-
    write('=== Rivais de Treino de Naruto ==='), nl,
    % findall coleta todos os rivais de Naruto (incluindo duplicatas por backtracking)
    findall(Rival, rivais(naruto, Rival), Lista),
    % sort remove duplicatas e ordena alfabeticamente
    sort(Lista, ListaSemDup),
    % maplist(writeln, ListaSemDup) percorre cada elemento e imprime com quebra de linha
    maplist(writeln, ListaSemDup),
    halt.