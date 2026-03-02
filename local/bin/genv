#!/usr/bin/env -S guile --no-auto-compile -s
!#
(use-modules (guix channels)
             (srfi srfi-1)
             (srfi srfi-11))

(define (load-scm file)
  (if (file-exists? file)
      (call-with-input-file file
        (lambda (port)
          (let loop ((last-val '()))
            (let ((expr (read port)))
              (if (eof-object? expr)
                  last-val
                  (loop (primitive-eval expr)))))))
      '()))

(define (main args)
  (let ((manifest ".env/manifest.scm")
        (channels ".env/channels.scm")
        (shell    ".env/shell.scm"))
    (let*-values (((shell-flags)        (load-scm shell))
                  ((pkg-args cmd-suffix) (break (lambda (s) (string=? s "--")) (cdr args)))
                  ((shell-cmd)          (append (if (file-exists? manifest) (list "-m" manifest) '())
                                                pkg-args
                                                shell-flags
                                                cmd-suffix)))
      (if (file-exists? channels)
          (apply execlp "guix" "guix" "time-machine" "-C" channels "--" "shell" shell-cmd)
          (apply execlp "guix" "guix" "shell" shell-cmd)))))

(main (command-line))
