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
             (aliases '(("sys" . "~/.config/guix/build.scm")
                        ("guix-env" . "~/.config/guix/scripts/env.scm"))))))))
