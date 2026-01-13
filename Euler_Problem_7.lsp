;; Problem 7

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

(defvar y 1)
(let  ((ct 0)
      (temp 0))
      (loop
        (setq temp (isprime y))
        (if (= temp 1)
          (setq ct (+ ct 1)))
        (when (= ct 10001) (return y))
        (setq y (+ y 1))
      )
)
(princ "The 10001th prime number is: ")
(write y)
