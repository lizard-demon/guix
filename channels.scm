(use-modules (guix ci))

(list (channel
        (name 'nonguix)
        (url "https://gitlab.com/nonguix/nonguix")
        (branch "master"))
      (channel-with-substitutes-available
       %default-guix-channel
       "https://ci.guix.gnu.org"))
