;;; prime.el --- Primality testing  -*- lexical-binding: t; -*-

;;; Commentary:

;; A simple primality test.

;;; Code:

(defun primep (n)
  "Return non-nil if N is prime."
  (cond
   ((eq 1 n) t)
   ((eq 2 n) t)
   ((eq 0 (% n 2)) nil)
   (t
    (catch 'found
      (let ((candidate_divisor (/ n 2)))
        (while (> candidate_divisor 2)
          (when (eq 0 (% n candidate_divisor))
            (message "%d divisible by %d" n candidate_divisor)
            (throw 'found nil))
          (setq candidate_divisor (- candidate_divisor 1))
          )
        )
      t
      ))))

(provide 'prime)
;;; prime.el ends here

(primep 121)
