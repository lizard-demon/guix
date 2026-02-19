;; ~/.config/guix/channels.scm
(list (channel
        (name 'nonguix)
        (url "https://gitlab.com/nonguix/nonguix")
        (branch "master")
        (commit "6c0ea215e0bd089bf3b2097e5c59dd726fbbe304")) ;; Commit from Gen 6
      (channel
        (name 'guix)
        (url "https://git.guix.gnu.org/guix.git")
        (branch "master")
        (commit "3a3533826b2c68872c7fb966b2b8bc141164ea37"))) ;; Commit from Gen 6
