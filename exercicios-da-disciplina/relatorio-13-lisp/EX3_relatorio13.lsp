;; estrutura garota-magica com campos nome, escuridão e bruxas
(defstruct garota-magica
  nome
  escuridao
  bruxas)

;; calcula a escuridão total usando recursão pura em lista
;; usa car (primeiro elemento), cdr (resto da lista) e null (teste de lista vazia)
;; não utiliza reduce nem mapcar
(defun escuridao-total (grupo)
  (if (null grupo)
      0                                                 ; caso base: grupo vazio vale 0
      (+ (garota-magica-escuridao (car grupo))          ; soma a escuridão da primeira garota
         (escuridao-total (cdr grupo)))))               ; chamada recursiva para o restante da lista

;; soma as bruxas derrotadas combinando reduce e mapcar
(defun total-de-bruxas (grupo)
  (reduce #'+ (mapcar #'garota-magica-bruxas grupo)))

;; purifica a joia da alma retornando uma NOVA garota-magica (imutabilidade)
;; se quantidade >= escuridão, a joia zera (fica limpa: 0)
(defun purifica (g quantidade)
  (let ((nova-escuridao (if (>= quantidade (garota-magica-escuridao g))
                            0
                            (- (garota-magica-escuridao g) quantidade))))
    (make-garota-magica
     :nome (garota-magica-nome g)
     :escuridao nova-escuridao
     :bruxas (garota-magica-bruxas g))))

;; função principal
(defun main ()
  ;; grupo inicial com 3 garotas mágicas
  (let ((grupo-original (list
                         (make-garota-magica :nome "Sayaka Miki"  :escuridao 75 :bruxas 4)
                         (make-garota-magica :nome "Mami Tomoe"    :escuridao 30 :bruxas 12)
                         (make-garota-magica :nome "Kyoko Sakura"  :escuridao 50 :bruxas 8))))

    (format t "=== Grupo Inicial de Garotas Magicas ===~%")
    (format t "Escuridao total das joias: ~a~%" (escuridao-total grupo-original))
    (format t "Total de bruxas derrotadas: ~a~%" (total-de-bruxas grupo-original))

    ;; nova garota assina o contrato e entra na frente da lista usando cons
    (let* ((madoka (make-garota-magica :nome "Madoka Kaname" :escuridao 10 :bruxas 1))
           (grupo-expandido (cons madoka grupo-original)))
      (format t "~%=== Novo Contrato com Kyubey (Entrada via CONS) ===~%")
      (format t "Escuridao total do Grupo Expandido: ~a~%" (escuridao-total grupo-expandido))
      (format t "Escuridao total do Grupo Original (inalterado): ~a~%" (escuridao-total grupo-original)))

    ;; purificando Sayaka Miki com uma Semente da Aflição (reduz 40 de escuridão)
    (let* ((sayaka (first grupo-original))
           (sayaka-purificada (purifica sayaka 40)))
      (format t "~%=== Purificacao da Joia da Alma ===~%")
      (format t "Escuridao da Sayaka Original: ~a~%" (garota-magica-escuridao sayaka))
      (format t "Escuridao da Sayaka Purificada (Nova Instancia): ~a~%" (garota-magica-escuridao sayaka-purificada)))))

;; chamada automática no OneCompiler
(main)