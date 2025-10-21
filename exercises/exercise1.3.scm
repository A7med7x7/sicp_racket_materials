#lang racket
; Define a procedure that takes three numbers
; as arguments and returns the sum of the squares of the two
; larger numbers 
(define (sum-max a b c)
  (cond
    ; case: a is the largest
    ((and (>= a b) (>= a c))
     (if (>= b c)
         (+ (* a a) (* b b))   ; a and b are the two largest
         (+ (* a a) (* c c)))) ; a and c are the two largest

    ; case: b is the largest
    ((and (>= b a) (>= b c))
     (if (>= a c)
         (+ (* b b) (* a a))   ; b and a
         (+ (* b b) (* c c)))) ; b and c

    ; otherwise c is the largest (covers ties too)
    (else
     (if (>= a b)
         (+ (* c c) (* a a))   ; c and a
         (+ (* c c) (* b b)))))) ; c and b

(sum-max 4 2 7)