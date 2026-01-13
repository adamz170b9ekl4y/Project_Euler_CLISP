;; Problem 2

(loop
	with x = 0
	with y = 1
	for temp = (+ x y)
	do (setf x y
			y temp)
	when (evenp temp)
		sum temp into evensum
	until (> temp 4000000)
	finally (write evensum))
