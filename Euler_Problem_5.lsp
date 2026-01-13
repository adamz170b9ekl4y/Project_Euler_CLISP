;; Problem 5
(defun leastcommon (a b)
  (/ (* a b) (gcd a b)))
  
(princ
(let ((x 1))
(loop for y from 1 to 20
do (setf x (leastcommon x y)))x))
