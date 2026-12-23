;;; init-macos.el --- Tools for macOS applications -*- lexical-binding: t; -*-

(require 'init-core)
(defvar dot-use-jinx)
(mapc #'dot-add-bin '("/opt/homebrew/bin" "/usr/local/bin"))

;; Blend the native title bar into the editor background.
(add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
(when (display-graphic-p)
  (set-frame-parameter nil 'ns-transparent-titlebar t))

(defun dot-macos-titlebar (_theme)
  "Keep title text legible when previewing themes in Consult."
  (dolist (frame (frame-list))
    (when (eq (window-system frame) 'ns)
      (set-frame-parameter frame 'ns-appearance (frame-parameter frame 'background-mode)))))

(add-hook 'enable-theme-functions #'dot-macos-titlebar)

;; Enchant loads another GIO into Emacs Plus, duplicating Objective-C classes.
;; Use Aspell in a separate process when the app already bundles GIO.
(when (file-exists-p (expand-file-name "../Frameworks/libgio-2.0.0.dylib"
                                       invocation-directory))
  (setq dot-use-jinx nil))

(provide 'init-macos)
