; K6. State (h,y,c) records the presence of H and Y and the number of C.
; Labels 0,1,2 stand for tau,a,b. Run with z3 on this file.
(set-logic LIA)
(define-fun weak ((h Bool) (y Bool) (c Int) (label Int)
                  (hh Bool) (yy Bool) (cc Int)) Bool
  (and (>= c 0) (>= cc 0) (=> hh h)
       (or (and (= label 0) (= yy y) (or h y (<= cc c)))
           (and (= label 1) (= yy y) (or h y (< cc c)))
           (and (= label 2) y (not yy)))))
(define-fun cap ((h Bool) (c Int) (t Int)) Int
  (ite (or h (>= c t)) t c))
(define-fun cert ((h Bool) (y Bool) (c Int) (g Bool) (w Bool) (e Int)
                  (t Int)) Bool
  (and (>= t 0) (>= c 0) (>= e 0) (= y w)
       (or y (= (cap h c t) (cap g e t)))))

; Can the initial pair violate the certificate at any natural budget?
(declare-const k Int)
(push)
(assert (and (>= k 0) (not (cert true true 0 false true 0 k))))
(check-sat)
(pop)

; Can a legal attack from a related pair have no suitable reply?
; The source pair is arbitrary and cert is symmetric, covering both sides.
(declare-const h Bool)
(declare-const y Bool)
(declare-const c Int)
(declare-const g Bool)
(declare-const w Bool)
(declare-const e Int)
(declare-const label Int)
(declare-const hh Bool)
(declare-const yy Bool)
(declare-const cc Int)
(assert (>= k 0))
(assert (cert h y c g w e (+ 1 (* 3 k))))
(assert (weak h y c label hh yy cc))
(assert (not (exists ((gg Bool) (ww Bool) (ee Int))
               (and (weak g w e label gg ww ee)
                    (cert hh yy cc gg ww ee k)))))
(check-sat-using (then simplify qe smt))
