;; Problem 1

(defun divisible (a b) (mod a b))

(let ((x 1)
      (y 1000)
      (s 0))
      (loop 
	      (cond ((= (divisible x 3) 0) (setq s (+ s x)))
		      ((= (divisible x 5) 0) (setq s (+ s x))))
	      (setq x (+ x 1))
	      (when (>= x y) (progn
                          (format t "The Sum of all multiples of 3 or 5 below 1000 is: ~A~%" s)
                          (return s)))))