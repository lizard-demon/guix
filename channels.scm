(use-modules (guix ci))

(list 
  (channel-with-substitutes-available
    (channel
      (name 'nonguix)
      (url "https://gitlab.com/nonguix/nonguix")
      (branch "master"))
    "https://substitutes.nonguix.org")

  (channel-with-substitutes-available
    %default-guix-channel
    "https://ci.guix.gnu.org"))
