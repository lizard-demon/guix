(use-modules (gnu home)
             (gnu home services)
             (gnu home services shells)
             (guix gexp)
             (gnu packages))

(home-environment
 (packages (map specification->package
                '("git" 
                  "htop" 
                  "curl")))
 (services
  (list
   (service home-bash-service-type
            (home-bash-configuration
             (bashrc (list (plain-file "bashrc-path" 
                                       "export PATH=\"$HOME/.local/bin:$PATH\"\n")))))
   (service home-files-service-type
            `((".local/bin" ,(local-file "local/bin" #:recursive? #t)))))))
