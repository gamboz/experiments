(defun primep (n)
  (cond
   ((eq 0 (% n 2)) nil)
   (t
    (let ((candidate_divisor (/ n 2)))
      (catch 'found
        (while (> candidate_divisor 2)
          (when (eq 0 (% n candidate_divisor))
            (message "%d divisible by %d" n candidate_divisor)
            (throw nil))
          )
        )
      t
      ))))
