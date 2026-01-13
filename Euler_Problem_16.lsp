;; Problem 16

(defun number-to-list (n)
    (loop for c across (write-to-string n) collect (digit-char-p c)))

(defvar input (expt 2 1000))
(defvar sum(apply '+ (number-to-list input)))
(princ "The sum of the digits of the number 2^1000 is: ")
(write sum)