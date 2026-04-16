;;;; AquaNote Product Configuration DSL
;;;; Common Lisp implementation for flexible product variant definitions
;;;; "Data is code" philosophy - product formulas as executable Lisp

;; ============================================
;; Core Product Configuration Language
;; ============================================

;; Define material types
(defparameter *material-types*
  '(:bopp "Biaxially Oriented Polypropylene"
    :pet "Polyethylene Terephthalate"
    :pvc "Polyvinyl Chloride"))

;; Define grade levels
(defparameter *grade-levels*
  '(:standard "AquaNote Standard - Everyday waterproof"
    :industrial "AquaNote Industrial - Chemical resistant"
    :flame-proof "AquaNote Flame-Proof - Safety certified"))

;; Define adhesive types
(defparameter *adhesive-types*
  '(:acrylic-standard "Standard acrylic adhesive - removable"
    :acrylic-industrial "Industrial grade - permanent"
    :rubber "Rubber-based - high tack"))

;; Define coating types
(defparameter *coating-types*
  '(:none "No additional coating"
    :uv-resistant "UV stabilization for outdoor use"
    :anti-slip "Textured surface for grip"
    :flame-retardant "FR-rated coating"))

;; ============================================
;; Product Definition Macro
;; ============================================

(defmacro define-product (name &body specs)
  "Define a product variant with specifications"
  (let ((material (getf specs :material))
        (grade (getf specs :grade))
        (thickness (getf specs :thickness))
        (adhesive (getf specs :adhesive))
        (coating (getf specs :coating))
        (temp-range (getf specs :temp-range))
        (chemical-resistance (getf specs :chemical-resistance))
        (target-cost (getf specs :target-cost)))
    `(defparameter ,name
       (list
        :material ,material
        :grade ,grade
        :thickness ,thickness
        :adhesive ,adhesive
        :coating ,coating
        :temp-range ,temp-range
        :chemical-resistance ,chemical-resistance
        :target-cost ,target-cost
        :created-at (get-universal-time)))))

;; ============================================
;; Product Price Calculator
;; ============================================

(defparameter *material-costs*
  '(:bopp 0.00015  ; $/micron/cm²
    :pet 0.00025
    :pvc 0.00020))

(defparameter *adhesive-costs*
  '(:acrylic-standard 0.015
    :acrylic-industrial 0.025
    :rubber 0.020))

(defparameter *coating-costs*
  '(:none 0.0
    :uv-resistant 0.010
    :anti-slip 0.012
    :flame-retardant 0.035))

(defun calculate-material-cost (product)
  "Calculate material cost per sheet (100mm x 100mm default)"
  (let* ((material (getf product :material))
         (thickness (getf product :thickness))
         (mat-cost (getf *material-costs* material))
         (area (* 100 100)))  ; 100mm x 100mm = 10000mm² = 100cm²
    (* mat-cost thickness area)))

(defun calculate-adhesive-cost (product)
  "Calculate adhesive cost per sheet"
  (let ((adhesive (getf product :adhesive)))
    (getf *adhesive-costs* adhesive)))

(defun calculate-coating-cost (product)
  "Calculate coating cost per sheet"
  (let ((coating (getf product :coating)))
    (getf *coating-costs* coating)))

(defun calculate-total-cost (product)
  "Calculate total cost per sheet"
  (let ((material-cost (calculate-material-cost product))
        (adhesive-cost (calculate-adhesive-cost product))
        (coating-cost (calculate-coating-cost product)))
    (+ material-cost adhesive-cost coating-cost)))

(defun calculate-margin (product target-price)
  "Calculate profit margin percentage"
  (let ((cost (calculate-total-cost product)))
    (if (zerop cost)
        0
        (/ (* (- target-price cost) 100.0) target-price))))

;; ============================================
;; Sample Product Definitions
;; ============================================

;; AquaNote Standard Grade
(define-product *standard-grade*
  :material :bopp
  :grade :standard
  :thickness 80  ; microns
  :adhesive :acrylic-standard
  :coating :uv-resistant
  :temp-range (0 . 60)
  :chemical-resistance '(:water :humidity)
  :target-cost 0.08)

;; AquaNote Industrial Grade
(define-product *industrial-grade*
  :material :pet
  :grade :industrial
  :thickness 120
  :adhesive :acrylic-industrial
  :coating :uv-resistant
  :temp-range (-20 . 100)
  :chemical-resistance '(:water :oil :alcohol :mild-acids)
  :target-cost 0.12)

;; AquaNote Flame-Proof Grade
(define-product *flame-proof-grade*
  :material :pet
  :grade :flame-proof
  :thickness 150
  :adhesive :acrylic-industrial
  :coating :flame-retardant
  :temp-range (-20 . 120)
  :chemical-resistance '(:water :oil :solvents :high-temp)
  :target-cost 0.18)

;; ============================================
;; Product Validation Functions
;; ============================================

(defun validate-product (product)
  "Validate product specifications"
  (let ((errors nil))
    
    ;; Check material
    (unless (member (getf product :material) '(:bopp :pet :pvc))
      (push "Invalid material type" errors))
    
    ;; Check thickness
    (let ((thickness (getf product :thickness)))
      (when (or (< thickness 20) (> thickness 300))
        (push "Thickness must be between 20-300 microns" errors)))
    
    ;; Check grade
    (unless (member (getf product :grade) '(:standard :industrial :flame-proof))
      (push "Invalid grade level" errors))
    
    ;; Return errors or success
    (if errors
        (values nil errors)
        (values t "Product specifications valid"))))

;; ============================================
;; Product Catalog Management
;; ============================================

(defparameter *product-catalog*
  (list *standard-grade* *industrial-grade* *flame-proof-grade*))

(defun get-product-by-grade (grade)
  "Find product by grade level"
  (find grade *product-catalog* :key #'(lambda (p) (getf p :grade))))

(defun list-all-products ()
  "Return formatted list of all products"
  (mapcar #'(lambda (p)
              (format nil "~A (~A): $~A/sheet (cost: $~A)"
                      (string-upcase (getf p :grade))
                      (getf p :material)
                      (getf p :target-cost)
                      (calculate-total-cost p)))
          *product-catalog*))

;; ============================================
;; Test and Demo Functions
;; ============================================

(defun run-product-demo ()
  "Run demonstration of product configuration system"
  (format t "~%==========================================~%")
  (format t "AquaNote Product Config DSL - Demo~%")
  (format t "==========================================~%~%")
  
  ;; Show all products
  (format t "Available Products:~%")
  (dolist (p (list-all-products))
    (format t "  - ~A~%" p))
  (format t "~%")
  
  ;; Calculate costs for each
  (format t "Cost Analysis:~%")
  (dolist (product *product-catalog*)
    (let ((cost (calculate-total-cost product))
          (target (getf product :target-cost))
          (margin (calculate-margin product (getf product :target-cost))))
      (format t "  ~A: Cost=$~A, Target=$~A, Margin=~A%~%"
              (getf product :grade)
              (round-to cost 3)
              target
              (round-to margin 1))))
  (format t "~%")
  
  ;; Validate standard grade
  (format t "Validation Test (Standard Grade):~%")
  (multiple-value-bind (valid msg) (validate-product *standard-grade*)
    (if valid
        (format t "  ✓ ~A~%" msg)
        (format t "  ✗ ~A~%" msg)))
  
  (format t "~%==========================================~%")
  (format t "Demo Complete~%")
  (format t "==========================================~%"))

(defun round-to (number decimals)
  "Round number to specified decimal places"
  (let ((div (expt 10 decimals)))
    (float (/ (round (* number div)) div))))

;; Run demo when loaded
;; (run-product-demo)