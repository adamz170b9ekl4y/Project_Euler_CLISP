; Problem 3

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

(defun iswhole(n)
(let ((var1 (ceiling n))
      (var2 (floor n)))
      (cond
        ((= var1 var2) 1)
        (t 0)
      )
))

(let ((input 13195)
      (y 1)
      (z 0))
        (loop
          (let* ((temp2 (/ input y))
                (temp3 (isprime y))
                (temp4 (iswhole temp2))
                (temp5 (isprime input)))
                (if (and (= temp3 1) (= temp4 1))
	                 (setq input temp2))
                (setq temp5 (isprime input))
                (if (= temp5 1) 
                  (progn
                    (format t "Largest prime factor is: ~A~%" input)
                    (return input)))
                (setq y (+ y 1))
                (setq z (+ z 1))
                (when (> y input) (return y)))))
				
