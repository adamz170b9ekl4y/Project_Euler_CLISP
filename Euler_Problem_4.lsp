;; Problem 4

(defun palindrome-p (l)
  (equal l (reverse l)))

(defun number-to-list (n)
    (loop for c across (write-to-string n) collect (digit-char-p c)))
	
(defvar biggest 0)
(let ((test1 0)
      (a 300)
      (b 300)
      (output 0))
      (loop 
        (setq b a)
        (loop 
          (setq b (+ b 1))
          (setq test1 (* a b))
          (setq output (number-to-list test1))
	        (if (palindrome-p output) (if(> test1 biggest)(setq biggest test1)))
          (when (> b 998) (return b)))
       (setq a (+ a 1))
      (when (> a 998) (return a))))
(write biggest)
