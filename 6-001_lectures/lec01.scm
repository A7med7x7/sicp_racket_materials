#lang racket

3 
(+ 3  5)
(define (square x) (* x x))
(display (square 5))

; case analysis 

(define (abs x )
        (cond ((= x 0)0)
              ((> x 0)1)
              ((< x 0)-1)
            )
          )

(square 4)
(abs -7)
