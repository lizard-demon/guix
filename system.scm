;; sudo -E guix system reconfigure ~/.config/guix/system.scm

(use-modules (gnu) 
             (guix) 
             (nongnu packages linux) 
             (nongnu packages firmware) 
             (gnu packages firmware) 
             (nongnu system linux-initrd))
(use-service-modules cups desktop networking ssh xorg docker)

(define %us-kb (keyboard-layout "us"))

(define %nonguix-key
  (plain-file "nonguix.pub" 
              "(public-key (ecc (curve Ed25519) (q #C1FD53E5D4CE971933EC50C9F307AE2171A2D3B52C804642A7A35F84F3A4EA98#)))"))

(operating-system
  (kernel linux)
  (initrd microcode-initrd)
  (firmware (list sof-firmware linux-firmware))
  (locale "en_US.utf8")
  (timezone "America/New_York")
  (keyboard-layout %us-kb)
  (host-name "guix")

  (users (cons (user-account 
                (name "lizard") 
                (group "users") 
                (supplementary-groups '("wheel" "netdev" "audio" "video" "docker"))) 
               %base-user-accounts))

  (packages (append (map specification->package '("librewolf" "flatpak"))
                    %base-packages))

  (services
   (modify-services
    (append (list (service plasma-desktop-service-type)
                  (service containerd-service-type)
                  (service docker-service-type)
                  (service openssh-service-type)
                  (service tor-service-type)
                  (service cups-service-type (cups-configuration (web-interface? #t)))
                  (set-xorg-configuration (xorg-configuration (keyboard-layout %us-kb))))
            %desktop-services)
    
    (guix-service-type config =>
     (guix-configuration 
      (inherit config)
      (substitute-urls (cons "https://substitutes.nonguix.org" %default-substitute-urls))
      (authorized-keys (cons %nonguix-key %default-authorized-guix-keys))))))

  (bootloader (bootloader-configuration 
               (bootloader grub-efi-bootloader) 
               (targets '("/boot/efi")) 
               (keyboard-layout %us-kb)))
  (swap-devices (list (swap-space (target (uuid "a1dbcaa6-1468-409b-bbe7-0d609c1b692e")))))
  (file-systems (cons* (file-system 
                        (mount-point "/boot/efi") 
                        (device (uuid "1ABC-2AFD" 'fat32)) 
                        (type "vfat"))
                       (file-system 
                        (mount-point "/") 
                        (device (uuid "30f673b6-fbc1-4474-8a01-ec89a118ebf8" 'ext4)) 
                        (type "ext4"))
                       %base-file-systems)))
