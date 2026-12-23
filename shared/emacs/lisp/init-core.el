;;; init-core.el --- Packages and local settings -*- lexical-binding: t; -*-

;; Leave package activation to Emacs and install packages explicitly.
(require 'package)
(require 'use-package)

(setq custom-file (locate-user-emacs-file "custom.el"))
(when (file-readable-p custom-file)
  (load custom-file nil 'nomessage))

(setq package-selected-packages
      '(cape consult corfu embark embark-consult evil marginalia orderless vertico))

(use-package which-key
  :if (locate-library "which-key")
  :config (which-key-mode 1))

(use-package evil
  :if (locate-library "evil")
  :init (setq evil-undo-system 'undo-redo)
  :config
  ;; Evil 1.15 on Emacs 31: https://github.com/emacs-evil/evil/issues/1983
  (defvar evil-mode-buffers nil)
  (evil-mode 1))

(provide 'init-core)
