;;; init-ui.el --- Appearance and type -*- lexical-binding: t; -*-

;; Keep a dark theme even before the first package install.
(load-theme (if (locate-library "doom-themes") 'doom-one 'modus-vivendi) t)

(use-package fontaine
  :if (and (display-graphic-p) (locate-library "fontaine"))
  :config
  (let ((mono (if (find-font (font-spec :family "JetBrainsMono Nerd Font"))
                  "JetBrainsMono Nerd Font" "Monospace"))
        (prose (if (find-font (font-spec :family "Georgia")) "Georgia" "Serif")))
    (setq fontaine-presets
          `((regular :default-height 140)
            (large :default-height 170)
            (t :default-family ,mono :fixed-pitch-family ,mono
               :variable-pitch-family ,prose :variable-pitch-height 1.15))))
  (fontaine-set-preset 'regular))

(use-package doom-modeline
  :if (locate-library "doom-modeline")
  :init
  (setq nerd-icons-font-family "JetBrainsMono Nerd Font")
  :custom
  (doom-modeline-icon (and (display-graphic-p)
                           (member nerd-icons-font-family (font-family-list)) t))
  (doom-modeline-height 30)
  (doom-modeline-bar-width 3)
  (doom-modeline-buffer-encoding nil)
  (doom-modeline-env-version nil)
  (doom-modeline-enable-word-count t)
  :config (doom-modeline-mode 1))

(use-package minions
  :if (and (not (bound-and-true-p doom-modeline-mode)) (locate-library "minions"))
  :config (minions-mode 1))

(provide 'init-ui)
