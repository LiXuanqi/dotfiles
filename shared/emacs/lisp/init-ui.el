;;; init-ui.el --- Appearance and type -*- lexical-binding: t; -*-

(defun dot-theme (appearance)
  "Match the Modus theme to APPEARANCE."
  (let ((theme (if (eq appearance 'dark) 'modus-vivendi 'modus-operandi)))
    (unless (custom-theme-enabled-p theme)
      (mapc #'disable-theme '(modus-operandi modus-vivendi))
      (load-theme theme t))))

(dot-theme (or (and (display-graphic-p) (bound-and-true-p ns-system-appearance))
               (frame-parameter nil 'background-mode)))
(when (boundp 'ns-system-appearance-change-functions)
  (add-hook 'ns-system-appearance-change-functions #'dot-theme))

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

(use-package minions
  :if (locate-library "minions")
  :config (minions-mode 1))

(provide 'init-ui)
