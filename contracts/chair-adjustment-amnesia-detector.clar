;; Chair Adjustment Amnesia Detector
;; Monitors and tracks chair adjustment patterns to detect when users forget optimal ergonomic settings

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-registered (err u102))
(define-constant err-invalid-value (err u103))
(define-constant err-unauthorized (err u104))

;; Compliance thresholds
(define-constant max-deviation u10)
(define-constant min-compliance-score u50)
(define-constant adjustment-frequency-days u7)

;; Data Variables
(define-data-var total-users uint u0)
(define-data-var total-adjustments uint u0)

;; User Profile Structure
(define-map user-profiles
  principal
  {
    optimal-height: uint,
    optimal-angle: uint,
    optimal-lumbar: uint,
    registration-block: uint,
    last-adjustment-block: uint,
    total-adjustments: uint,
    compliance-score: uint,
    is-active: bool
  }
)

;; Adjustment History
(define-map adjustment-history
  { user: principal, adjustment-id: uint }
  {
    height: uint,
    angle: uint,
    lumbar: uint,
    stacks-block-height: uint,
    deviation-score: uint,
    timestamp: uint
  }
)

;; User adjustment counter
(define-map user-adjustment-count principal uint)

;; Amnesia Detection Events
(define-map amnesia-events
  { user: principal, event-id: uint }
  {
    detected-block: uint,
    severity: uint,
    height-deviation: uint,
    angle-deviation: uint,
    lumbar-deviation: uint
  }
)

;; User amnesia event counter
(define-map user-amnesia-count principal uint)

;; Statistics tracking
(define-map user-statistics
  principal
  {
    avg-deviation: uint,
    max-deviation: uint,
    days-since-optimal: uint,
    amnesia-incidents: uint
  }
)

;; Private Functions

(define-private (calculate-deviation (current uint) (optimal uint))
  (if (> current optimal)
    (- current optimal)
    (- optimal current)
  )
)

(define-private (calculate-total-deviation (height-dev uint) (angle-dev uint) (lumbar-dev uint))
  (+ (+ height-dev angle-dev) lumbar-dev)
)

(define-private (calculate-compliance (total-deviation uint))
  (if (<= total-deviation max-deviation)
    u100
    (if (>= total-deviation u50)
      u0
      (- u100 (* total-deviation u2))
    )
  )
)

(define-private (is-amnesia-threshold (deviation uint))
  (>= deviation (* max-deviation u3))
)

(define-private (calculate-severity (deviation uint))
  (if (< deviation u20) u1
    (if (< deviation u40) u2
      (if (< deviation u60) u3
        u4
      )
    )
  )
)

;; Read-only Functions

(define-read-only (get-user-profile (user principal))
  (ok (map-get? user-profiles user))
)

(define-read-only (get-adjustment (user principal) (adjustment-id uint))
  (ok (map-get? adjustment-history { user: user, adjustment-id: adjustment-id }))
)

(define-read-only (get-amnesia-event (user principal) (event-id uint))
  (ok (map-get? amnesia-events { user: user, event-id: event-id }))
)

(define-read-only (get-user-statistics (user principal))
  (ok (map-get? user-statistics user))
)

(define-read-only (get-total-users)
  (ok (var-get total-users))
)

(define-read-only (get-total-adjustments)
  (ok (var-get total-adjustments))
)

(define-read-only (get-user-adjustment-count (user principal))
  (ok (default-to u0 (map-get? user-adjustment-count user)))
)

(define-read-only (get-user-amnesia-count (user principal))
  (ok (default-to u0 (map-get? user-amnesia-count user)))
)

(define-read-only (is-user-registered (user principal))
  (ok (is-some (map-get? user-profiles user)))
)

(define-read-only (get-compliance-score (user principal))
  (match (map-get? user-profiles user)
    profile (ok (get compliance-score profile))
    err-not-found
  )
)

;; Public Functions

(define-public (register-user (optimal-height uint) (optimal-angle uint) (optimal-lumbar uint))
  (let
    (
      (user tx-sender)
    )
    (asserts! (is-none (map-get? user-profiles user)) err-already-registered)
    (asserts! (> optimal-height u0) err-invalid-value)
    (asserts! (> optimal-angle u0) err-invalid-value)
    (asserts! (> optimal-lumbar u0) err-invalid-value)
    
    (map-set user-profiles user {
      optimal-height: optimal-height,
      optimal-angle: optimal-angle,
      optimal-lumbar: optimal-lumbar,
      registration-block: stacks-block-height,
      last-adjustment-block: stacks-block-height,
      total-adjustments: u0,
      compliance-score: u100,
      is-active: true
    })
    
    (map-set user-statistics user {
      avg-deviation: u0,
      max-deviation: u0,
      days-since-optimal: u0,
      amnesia-incidents: u0
    })
    
    (map-set user-adjustment-count user u0)
    (map-set user-amnesia-count user u0)
    (var-set total-users (+ (var-get total-users) u1))
    
    (ok true)
  )
)

(define-public (record-adjustment (height uint) (angle uint) (lumbar uint))
  (let
    (
      (user tx-sender)
      (profile (unwrap! (map-get? user-profiles user) err-not-found))
      (adjustment-count (default-to u0 (map-get? user-adjustment-count user)))
      (height-dev (calculate-deviation height (get optimal-height profile)))
      (angle-dev (calculate-deviation angle (get optimal-angle profile)))
      (lumbar-dev (calculate-deviation lumbar (get optimal-lumbar profile)))
      (total-dev (calculate-total-deviation height-dev angle-dev lumbar-dev))
      (compliance (calculate-compliance total-dev))
      (new-adjustment-id (+ adjustment-count u1))
    )
    (asserts! (get is-active profile) err-unauthorized)
    (asserts! (> height u0) err-invalid-value)
    (asserts! (> angle u0) err-invalid-value)
    (asserts! (> lumbar u0) err-invalid-value)
    
    ;; Record adjustment
    (map-set adjustment-history
      { user: user, adjustment-id: new-adjustment-id }
      {
        height: height,
        angle: angle,
        lumbar: lumbar,
        stacks-block-height: stacks-block-height,
        deviation-score: total-dev,
        timestamp: stacks-block-height
      }
    )
    
    ;; Update user profile
    (map-set user-profiles user
      (merge profile {
        last-adjustment-block: stacks-block-height,
        total-adjustments: new-adjustment-id,
        compliance-score: compliance
      })
    )
    
    ;; Update counters
    (map-set user-adjustment-count user new-adjustment-id)
    (var-set total-adjustments (+ (var-get total-adjustments) u1))
    
    ;; Update statistics
    (try! (update-user-statistics user total-dev))
    
    ;; Check for amnesia threshold
    (if (is-amnesia-threshold total-dev)
      (begin
        (try! (record-amnesia-event user height-dev angle-dev lumbar-dev total-dev))
        true
      )
      true
    )
    
    (ok { adjustment-id: new-adjustment-id, compliance-score: compliance, deviation: total-dev })
  )
)

(define-public (record-amnesia-event (user principal) (height-dev uint) (angle-dev uint) (lumbar-dev uint) (total-dev uint))
  (let
    (
      (profile (unwrap! (map-get? user-profiles user) err-not-found))
      (amnesia-count (default-to u0 (map-get? user-amnesia-count user)))
      (new-event-id (+ amnesia-count u1))
      (severity (calculate-severity total-dev))
    )
    (map-set amnesia-events
      { user: user, event-id: new-event-id }
      {
        detected-block: stacks-block-height,
        severity: severity,
        height-deviation: height-dev,
        angle-deviation: angle-dev,
        lumbar-deviation: lumbar-dev
      }
    )
    
    (map-set user-amnesia-count user new-event-id)
    (ok true)
  )
)

(define-public (update-user-statistics (user principal) (deviation uint))
  (let
    (
      (profile (unwrap! (map-get? user-profiles user) err-not-found))
      (current-stats (default-to 
        { avg-deviation: u0, max-deviation: u0, days-since-optimal: u0, amnesia-incidents: u0 }
        (map-get? user-statistics user)
      ))
      (new-max (if (> deviation (get max-deviation current-stats)) deviation (get max-deviation current-stats)))
      (amnesia-count (default-to u0 (map-get? user-amnesia-count user)))
    )
    (map-set user-statistics user
      (merge current-stats {
        max-deviation: new-max,
        amnesia-incidents: amnesia-count
      })
    )
    (ok true)
  )
)

(define-public (update-optimal-settings (optimal-height uint) (optimal-angle uint) (optimal-lumbar uint))
  (let
    (
      (user tx-sender)
      (profile (unwrap! (map-get? user-profiles user) err-not-found))
    )
    (asserts! (get is-active profile) err-unauthorized)
    (asserts! (> optimal-height u0) err-invalid-value)
    (asserts! (> optimal-angle u0) err-invalid-value)
    (asserts! (> optimal-lumbar u0) err-invalid-value)
    
    (map-set user-profiles user
      (merge profile {
        optimal-height: optimal-height,
        optimal-angle: optimal-angle,
        optimal-lumbar: optimal-lumbar
      })
    )
    (ok true)
  )
)

(define-public (deactivate-user)
  (let
    (
      (user tx-sender)
      (profile (unwrap! (map-get? user-profiles user) err-not-found))
    )
    (map-set user-profiles user (merge profile { is-active: false }))
    (ok true)
  )
)

(define-public (reactivate-user)
  (let
    (
      (user tx-sender)
      (profile (unwrap! (map-get? user-profiles user) err-not-found))
    )
    (map-set user-profiles user (merge profile { is-active: true }))
    (ok true)
  )
)

;; title: chair-adjustment-amnesia-detector
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

