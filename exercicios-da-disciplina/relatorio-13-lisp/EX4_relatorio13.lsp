;; estrutura domínio com campos nome, elemento, dificuldade e mora
(defstruct dominio
  nome
  elemento
  dificuldade
  mora)

;; retorna multiplicador de mora baseado no elemento usando case
(defun bonus-elemental (elemento)
  (case elemento
    (:electro 1.5)
    (:hydro 1.2)
    (otherwise 1.0)))

;; calcula a recompensa final multiplicando a mora base pelo bônus elementar
(defun recompensa-final (d)
  (* (dominio-mora d) (bonus-elemental (dominio-elemento d))))

;; monta a rota encadeada usando let* (permite usar variáveis anteriores nas seguintes):
;; - filtra os domínios cuja dificuldade <= dificuldade-maxima (remove-if-not)
;; - transforma os domínios filtrados em textos informativos (mapcar com format nil)
(defun rota (lista dificuldade-maxima)
  (let* ((filtrados (remove-if-not (lambda (d) (<= (dominio-dificuldade d) dificuldade-maxima)) lista))
         (textos (mapcar (lambda (d)
                           (format nil "~a (~a, Dif. ~a) - Recompensa: ~,0f mora"
                                   (dominio-nome d)
                                   (dominio-elemento d)
                                   (dominio-dificuldade d)
                                   (recompensa-final d)))
                         filtrados)))
    textos))

;; função principal
(defun main ()
  ;; lista com 5 domínios cobrindo diferentes elementos e dificuldades
  (let ((dominios (list
                   (make-dominio :nome "Palacio de Guizang"    :elemento :pyro    :dificuldade 4 :mora 50000)
                   (make-dominio :nome "Jardim de Cecilia"     :elemento :hydro   :dificuldade 2 :mora 30000)
                   (make-dominio :nome "Corte da Hibernacao"   :elemento :electro :dificuldade 3 :mora 40000)
                   (make-dominio :nome "Pico de Vindagnyr"     :elemento :cryo    :dificuldade 5 :mora 60000)
                   (make-dominio :nome "Labirinto de Liangshan" :elemento :anemo   :dificuldade 1 :mora 20000))))

    (format t "=== Rota de Exploracao do Viajante (Dificuldade Maxima: 3) ===~%")
    (let ((minha-rota (rota dominios 3)))
      (dolist (txt minha-rota)
        (format t "-> ~a~%" txt)))

    ;; reduz toda a lista somando a recompensa-final de cada domínio
    (let ((total-mora (reduce #'+ (mapcar #'recompensa-final dominios))))
      (format t "~%Total de Mora de todos os dominios: ~,0f mora~%" total-mora))

    ;; demonstrando a possibilidade de mutabilidade no Common Lisp via copy-dominio e setf
    (format t "~%=== Demonstracao de Mutabilidade (copy-dominio e setf) ===~%")
    (let* ((original (first dominios))
           (copia (copy-dominio original)))
      ;; alterando o campo mora da cópia
      (setf (dominio-mora copia) 99999)
      (format t "Mora do dominio original (~a): ~a~%"
              (dominio-nome original)
              (dominio-mora original))
      (format t "Mora da copia alterada (~a): ~a~%"
              (dominio-nome copia)
              (dominio-mora copia)))))

;; chamada automática no OneCompiler
(main)