;; estrutura criatura com campos nome, bioma, profundidade e perigo
;; o perigo será sempre uma das keywords: :inofensiva, :agressiva ou :leviata
(defstruct criatura
  nome
  bioma
  profundidade
  perigo)

;; converte a keyword de perigo para texto descritivo usando case
(defun texto-do-perigo (perigo)
  (case perigo
    (:inofensiva "Inofensiva")
    (:agressiva "Agressiva")
    (:leviata "Leviata: mantenha distancia")
    (otherwise "Desconhecido")))

;; descreve os dados da criatura em uma string formatada usando format nil
(defun descreve-criatura (c)
  (format nil "~a | Bioma: ~a | Profundidade: ~am | Perigo: ~a"
          (criatura-nome c)
          (criatura-bioma c)
          (criatura-profundidade c)
          (texto-do-perigo (criatura-perigo c))))

;; filtra criaturas com profundidade estritamente maior que metros
;; remove-if-not seleciona os itens para os quais a expressão lambda retorna verdadeiro (filtro)
(defun abaixo-de (metros catalogo)
  (remove-if-not (lambda (c) (> (criatura-profundidade c) metros)) catalogo))

;; catálogo global definido fora da main com defparameter
;; contém 4 criaturas cobrindo todos os níveis de perigo
(defparameter *catalogo*
  (list
   (make-criatura :nome "Peeper"           :bioma "Safe Shallows"   :profundidade 50  :perigo :inofensiva)
   (make-criatura :nome "Stalker"          :bioma "Kelp Forest"     :profundidade 120 :perigo :agressiva)
   (make-criatura :nome "Sandshark"        :bioma "Grassy Plateaus" :profundidade 180 :perigo :agressiva)
   (make-criatura :nome "Reaper Leviathan" :bioma "Crash Zone"      :profundidade 300 :perigo :leviata)))

;; função principal
(defun main ()
  (format t "=== Todas as Criaturas Escaneadas no Planeta 4546B ===~%")
  ;; mapcar aplica a função descreve-criatura em cada elemento da lista
  (let ((textos-catalogo (mapcar #'descreve-criatura *catalogo*)))
    (dolist (txt textos-catalogo)
      (format t "~a~%" txt)))

  ;; filtrando criaturas abaixo de 100 metros
  (let* ((metros-filtro 100)
         (criaturas-profundas (abaixo-de metros-filtro *catalogo*))
         (textos-profundas (mapcar #'descreve-criatura criaturas-profundas)))
    (format t "~%=== Criaturas Abaixo de ~am ===~%" metros-filtro)
    (dolist (txt textos-profundas)
      (format t "~a~%" txt))
    ;; length retorna o total de elementos da lista resultante
    (format t "Total de criaturas encontradas abaixo de ~am: ~a~%"
            metros-filtro
            (length criaturas-profundas))))

;; chamada automática no OneCompiler
(main)