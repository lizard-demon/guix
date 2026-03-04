(use-modules (gnu home)
             (gnu home services)
             (guix gexp)
             (gnu home services shells)
             (gnu packages))

(home-environment
 (packages (specifications->packages '("git" "htop" "curl")))
 (services
  (list
   (service home-bash-service-type
            (home-bash-configuration
             (environment-variables '(("PATH" . "$HOME/.local/bin:$PATH")))))
   (service home-files-service-type
            `((".local/bin" ,(local-file "local/bin" #:recursive? #t)))))))
