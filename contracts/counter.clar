;; title: counter
;; version:
;; summary:
;; description:

;; traits
(define-trait multiplier 
    (
    (multiply (uint uint) (response uint bool))
    )
 )
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
(define-map counters principal uint)
;;

;; public functions
(define-public (inc_count)
    (begin   
     (map-set counters tx-sender (+ (getcount tx-sender) u1))
     (ok true)
    )
)
;;

;; read only functions
(define-read-only (getcount (who principal)) 
    (default-to u0 (map-get? counters who))
)
;;

;; private functions
;;

