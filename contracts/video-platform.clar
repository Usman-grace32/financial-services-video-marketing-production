(define-constant err-unauthorized (err u1))
(define-constant err-not-found (err u2))

(define-map scripts
  ((script-id u128))
  ((title (string-ascii 50)) (content (string-ascii 200)) (status (string-ascii 15)))
)

(define-map film-sessions
  ((session-id u128))
  ((director principal) (location (string-ascii 50)) (date u128))
)

(define-map video-edits
  ((edit-id u128))
  ((video-name (string-ascii 50)) (editor principal) (revision u8))
)

(define-map distribution-channels
  ((channel-id u128))
  ((platform (string-ascii 30)) (audience-reach u128) (engagement-rate u8))
)

(public-function create-script (script-id u128 title (string-ascii 50) content (string-ascii 200))
  (begin
    (map-set scripts (tuple (script-id script-id)) (tuple (title title) (content content) (status "draft")))
    (ok true)
  )
)

(public-function schedule-filming (session-id u128 director principal location (string-ascii 50))
  (begin
    (map-set film-sessions (tuple (session-id session-id)) (tuple (director director) (location location) (date (burn-block-height))))
    (ok true)
  )
)

(public-function submit-edit (edit-id u128 video-name (string-ascii 50) editor principal)
  (begin
    (map-set video-edits (tuple (edit-id edit-id)) (tuple (video-name video-name) (editor editor) (revision u1)))
    (ok true)
  )
)

(public-function register-channel (channel-id u128 platform (string-ascii 30) reach u128)
  (begin
    (map-set distribution-channels (tuple (channel-id channel-id)) (tuple (platform platform) (audience-reach reach) (engagement-rate u75)))
    (ok true)
  )
)

(public-read-only-function get-script (script-id u128)
  (ok (map-get? scripts (tuple (script-id script-id))))
)

(public-read-only-function get-session (session-id u128)
  (ok (map-get? film-sessions (tuple (session-id session-id))))
)

(public-read-only-function get-edit (edit-id u128)
  (ok (map-get? video-edits (tuple (edit-id edit-id))))
)

(public-read-only-function get-channel (channel-id u128)
  (ok (map-get? distribution-channels (tuple (channel-id channel-id))))
)
