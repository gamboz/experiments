;;; prime-tests.el --- Tests for prime.el  -*- lexical-binding: t; -*-

;;; Commentary:

;; ERT tests for `primep'.  Run with:
;;   M-x ert RET t RET
;; or from the shell:
;;   emacs -batch -L . -l prime-tests.el -f ert-run-tests-batch-and-exit

;;; Code:

(require 'ert)
(require 'prime)

(ert-deftest primep-small-primes ()
  "Small primes should be reported as prime."
  (should (primep 2))
  (should (primep 3))
  (should (primep 5))
  (should (primep 7))
  (should (primep 11))
  (should (primep 13)))

(ert-deftest primep-small-composites ()
  "Small composites should not be reported as prime."
  (should-not (primep 4))
  (should-not (primep 6))
  (should-not (primep 8))
  (should-not (primep 9))
  (should-not (primep 15))
  (should-not (primep 25)))

(ert-deftest primep-larger-numbers ()
  "Spot-check a few larger values."
  (should (primep 97))
  (should (primep 101))
  (should-not (primep 100))
  (should-not (primep 121)))

(provide 'prime-tests)
;;; prime-tests.el ends here
