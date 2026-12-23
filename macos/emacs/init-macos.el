;;; init-macos.el --- Tools for macOS applications -*- lexical-binding: t; -*-

(require 'init-core)
(defvar dot-use-jinx)
(mapc #'dot-add-bin '("/opt/homebrew/bin" "/usr/local/bin"))

;; Enchant loads another GIO into Emacs Plus, duplicating Objective-C classes.
;; Use Aspell in a separate process when the app already bundles GIO.
(when (file-exists-p (expand-file-name "../Frameworks/libgio-2.0.0.dylib"
                                       invocation-directory))
  (setq dot-use-jinx nil))

(provide 'init-macos)
