;;; init-core.el --- Packages and local settings -*- lexical-binding: t; -*-

;; Leave package activation to Emacs and install packages explicitly.
(require 'package)
(require 'use-package)

(setq custom-file (locate-user-emacs-file "custom.el"))
(when (file-readable-p custom-file)
  (load custom-file nil 'nomessage))

(provide 'init-core)
