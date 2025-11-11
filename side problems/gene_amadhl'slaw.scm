#lang racket
(define total-distance 2.500)
(define speed 100) 
(define required 25) ;Original total execution time
(define montana 1.500)
(define new-speed 150)

(define lambda-ratio (/ montana total-distance))
(define k (/ new-speed speed))

(define t-old
  (+ (* lambda-ratio required)
     (* (- 1 lambda-ratio) required)))

(define t-new
  (+ (* (- 1 lambda-ratio) t-old)
     (/ (* lambda-ratio t-old) k)))
; 1.25x
(displayln t-new)
(define s (/ t-old t-new))
(displayln s)