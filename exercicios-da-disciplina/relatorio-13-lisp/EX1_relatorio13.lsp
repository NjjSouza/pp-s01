;; definindo a estrutura 'erva' com campos nome, preco-por-grama e toxicidade
;; defstruct gera automaticamente as funções acessoras: erva-nome, erva-preco-por-grama e erva-toxicidade
(defstruct erva
  nome
  preco-por-grama
  toxicidade)

;; classifica a erva com base na toxicidade usando cond
;; cond avalia as condições de cima para baixo; 't' funciona como o 'otherwise' (senão)
(defun classifica-erva (e)
  (cond
    ((>= (erva-toxicidade e) 7) "veneno")
    ((>= (erva-toxicidade e) 4) "use com cuidado")
    (t "segura")))

;; calcula o preço da dose multiplicando o preço por grama pela quantidade de gramas
(defun preco-da-dose (e gramas)
  (* (erva-preco-por-grama e) gramas))

;; retorna uma string formatada (format nil não imprime no console, apenas retorna o texto)
;; ~,2f formata números reais com duas casas decimais
(defun descreve-erva (e)
  (format nil "~a - R$ ~,2f/g (~a)"
          (erva-nome e)
          (erva-preco-por-grama e)
          (classifica-erva e)))

;; emite aviso de segurança usando a expressão condicional if
(defun aviso (e)
  (if (>= (erva-toxicidade e) 7)
      "Aviso: Toxicidade alta! Maomao vai testar a erva em si mesma antes."
      "Liberada para uso pelo paciente."))

;; função principal
(defun main ()
  ;; criando três ervas, uma em cada faixa de classificação
  (let ((ervas (list
                (make-erva :nome "Flor de Lotu da Lua"      :preco-por-grama 5.50  :toxicidade 2)  ; segura (< 4)
                (make-erva :nome "Raiz de Ginseng Selvagem" :preco-por-grama 12.00 :toxicidade 5)  ; use com cuidado (4 a 6)
                (make-erva :nome "Genciana Roxa Mortal"     :preco-por-grama 35.00 :toxicidade 9)))) ; veneno (>= 7)

    (format t "=== Catalogo de Ervas da Maomao ===~%")
    ;; dolist itera sobre cada erva da lista exibindo a descrição e o aviso
    (dolist (e ervas)
      (format t "~a~%" (descreve-erva e))
      (format t "   ~a~%" (aviso e)))

    ;; exibindo o preço de uma dose de 15 gramas de Raiz de Ginseng Selvagem
    (let* ((erva-dose (second ervas))
           (gramas 15)
           (valor (preco-da-dose erva-dose gramas)))
      (format t "~%=== Calculo de Dose ===~%")
      (format t "Dose de ~ag de ~a: R$ ~,2f~%"
              gramas
              (erva-nome erva-dose)
              valor))))

;; chamada automática da main no fim do arquivo para execução no OneCompiler
(main)