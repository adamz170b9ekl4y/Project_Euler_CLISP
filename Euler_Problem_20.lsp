;; Problem 20
(defun factorial (input)
  (if (zerop input)
    1
    (* input (factorial (- input 1)))))

(defun number-to-list (n)
    (loop for c across (write-to-string n) collect (digit-char-p c)))

(print(apply '+ (number-to-list (factorial 100))))