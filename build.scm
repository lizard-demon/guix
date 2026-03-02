#!/usr/bin/env guile
!#
(use-modules (guix build utils) (ice-9 match))

(define (build action)
  (match action
    ("pull"   (invoke "guix" "pull" "-C" "channels.scm"))
    ("system" (invoke "sudo" "-E" "guix" "system" "reconfigure" "system.scm"))
    ("home"   (invoke "guix" "home" "reconfigure" "home.scm" "--allow-downgrades"))
    ("all"    (for-each build '("pull" "system" "home")))
    (_        (error "Usage: build.scm [pull|system|home|all]"))))

(build (if (null? (cdr (command-line))) "all" (cadr (command-line))))
