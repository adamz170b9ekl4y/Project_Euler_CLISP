;; Problem 6

(defun sum_square ()
(loop for y from 1 to  100
 sum (expt y 2) 
	)
)

(defun square_sum ()
(let ((s (loop for y from 1 to  100 sum y)))
(expt s 2))
)
 
(write (- (square_sum) (sum_square)))
