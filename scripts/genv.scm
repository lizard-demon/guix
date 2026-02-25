#!/usr/bin/env -S guile --no-auto-compile -s
!#
(use-modules (guix channels)
             (guix derivations)
             (guix store))

(define (env-file name)
  (string-append ".env/" name))

(define (load-scm file default)
  (if (file-exists? file)
      (call-with-input-file file
        (lambda (port)
          (let loop ((last-val default))
            (let ((expr (read port)))
              (if (eof-object? expr)
                  last-val
                  (loop (primitive-eval expr)))))))
      default))

(define (main args)
  (let ((manifest (env-file "manifest.scm"))
        (channels (env-file "channels.scm"))
        (shell    (env-file "shell.scm")))

    ;; 1. Enforce required environment layout
    (unless (file-exists? manifest)
      (format (current-error-port) "guix-env: Error: Required file ~s not found.\n" manifest)
      (exit 1))

    ;; 2. Evaluate dynamic shell flags and compute the Guix binary
    (let* ((shell-flags (load-scm shell '()))
           (guix-bin
            (if (file-exists? channels)
                (with-store store
                  (let* ((chans (load-scm channels '()))
                         (instances (latest-channel-instances store chans))
                         (drv (run-with-store store (channel-instances->derivation instances))))
                    (build-derivations store (list drv))
                    (string-append (derivation->output-path drv) "/bin/guix")))
                "guix"))
           (cmd-args (cdr args))) ; Extract trailing arguments passed to guix-env

      ;; 3. Replace the current process with the configured shell
      (apply execlp guix-bin "guix" "shell"
             (append shell-flags 
                     (list "-m" manifest) 
                     cmd-args)))))

(main (command-line))
