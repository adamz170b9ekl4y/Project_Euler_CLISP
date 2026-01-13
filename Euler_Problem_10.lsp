;; Problem 10
(defun isprime(n)
(cond
  ((= n 1 )0)
  ((= n 2) 1)
  (t
    (let ((x 2)
          (sqroot (floor (sqrt n))))
          (loop 
            (if (= (mod n x) 0)
		      (return-from isprime 0))
        (setq x (+ x 1))
        (when (> x sqroot) (return 1))))
  )
))
(princ
(loop for y from 2 to 1999999
	when (= (isprime y) 1) sum y)
)