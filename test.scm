#!/usr/bin/env guile
!#
(use-modules (gnu system)
             (guix packages))

(for-each (lambda (pkg)
            (format #t "~a-~a~%" 
                    (package-name pkg) 
                    (package-version pkg)))
          %base-packages)
