;; To apply: guix home reconfigure home.scm
(use-modules (gnu home)
             (gnu home services)
             (gnu home services shells)
             (guix gexp)
             (gnu packages)
             (gnu services))

(home-environment
 (packages (map specification->package
                '("direnv" "git" "htop" "curl")))

 (services
  (list
   ;; 1. Configure Bash to hook into direnv automatically
   (service home-bash-service-type
            (home-bash-configuration
             (bashrc (list (plain-file "direnv-hook" "eval \"$(direnv hook bash)\"")))))

   ;; 2. Place the .direnvrc file in the home directory
   (simple-service 'direnv-config
                   home-files-service-type
                   `((".direnvrc" ,(local-file "direnvrc")))))))
