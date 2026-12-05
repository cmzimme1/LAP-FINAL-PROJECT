#lang racket
(provide (all-defined-out))

;; Data: 
(define alice-grades
  '((cs101 95 3) (cs102 85 3) (math101 90 3) (math201 80 3)))
(define bob-grades
  '((cs101 75 3) (math101 65 3) (cs102 55 3)))
(define charlie-grades
  '((cs101 88 3) (cs102 92 3) (cs201 85 3) (math101 78 3) (math201 90 3)))
(define diana-grades
  '((cs101 50 3) (math101 70 3)))

;; Accessors
(define record-grade second)
(define record-credits third)

;; Basic pure functions
(define (letter-grade grade)
  (cond [(>= grade 90) "A"]
        [(>= grade 80) "B"]
        [(>= grade 70) "C"]
        [(>= grade 60) "D"]
        [else "F"]))

(define (grade-points grade)
  (cond [(>= grade 90) 4.0]
        [(>= grade 80) 3.0]
        [(>= grade 70) 2.0]
        [(>= grade 60) 1.0]
        [else 0.0]))

(define (passing? record) (>= (record-grade record) 60))

;; Recursive functions 
(define (count-courses records)
  (if (null? records)
      0
      (+ 1 (count-courses (rest records)))))

(define (total-credits records)
  (if (null? records)
      0
      (+ (record-credits (first records)) (total-credits (rest records)))))

(define (earned-credits records)
  (cond [(null? records) 0]
        [(passing? (first records))
         (+ (record-credits (first records)) (earned-credits (rest records)))]
        [else (earned-credits (rest records))]))

;; Higher-order functions 
(define (extract-grades records)
  (map (lambda (r) (record-grade r)) records))

(define (passed-courses records)
  (filter (lambda (r) (>= (record-grade r) 60)) records))

(define (failed-courses records)
  (filter (lambda (r) (< (record-grade r) 60)) records))

(define (honor-courses records)
  (filter (lambda (r) (>= (record-grade r) 90)) records))

(define (calculate-average records)
  (if (null? records)
      0
      (/ (foldl + 0 (extract-grades records)) (exact->inexact (length records)))))

(define (apply-to-grades func records)
  (map (lambda (r) (func (record-grade r))) records))

;; GPA and composition 
(define (calculate-gpa records)
  (if (null? records)
      0
      (/ (foldl + 0 (map (lambda (r) (* (grade-points (record-grade r))
                                        (record-credits r)))
                         records))
         (exact->inexact (total-credits records)))))

(define (standing-for-gpa gpa)
  (cond [(>= gpa 3.5) "Excellent"]
        [(>= gpa 3.0) "Good"]
        [(>= gpa 2.0) "Satisfactory"]
        [else "Academic Probation"]))

(define (academic-standing records)
  (if (null? records)
      "No Records"
      ((compose standing-for-gpa calculate-gpa) records)))

;; Report 
(define (fmt x) (real->decimal-string x 2))

(define (summary-row name records)
  (printf "~a  avg ~a  gpa ~a  earned ~a  ~a\n"
          name
          (fmt (calculate-average records))
          (fmt (calculate-gpa records))
          (earned-credits records)
          (academic-standing records)))

(module+ main
  (summary-row "Alice  " alice-grades)
  (summary-row "Bob    " bob-grades)
  (summary-row "Charlie" charlie-grades)
  (summary-row "Diana  " diana-grades))
