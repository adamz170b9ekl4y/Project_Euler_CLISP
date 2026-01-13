;; Problem 14

(defun divisible (a b) (mod a b))

(let ((x 0)
      (y 0)
      (startval 999999)
      (maxcount 0)
      (longstart 0))
      (loop
        (setq x startval)
        (setq y 0)
        (loop 
        (if (= (divisible x 2) 0)(setq x (/ x 2)) 
          (setq x (+ (* 3 x ) 1 )))
	      (setq y (+ y 1))
	      (when (<= x 1) (return x)))
	      (if (<= maxcount y) (setq maxcount y))
	      (if (<= maxcount y) (setq longstart startval))
	      (setq startval (- startval 1))
	      (when (<= startval 1) (progn
	        (write longstart)
	        (return longstart))
	      )))
