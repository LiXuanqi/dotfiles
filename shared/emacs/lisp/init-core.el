;;; init-core.el --- Packages and local settings -*- lexical-binding: t; -*-

;; Leave package activation to Emacs and install packages explicitly.
(require 'package)
(require 'use-package)

(setq custom-file (locate-user-emacs-file "custom.el"))
(when (file-readable-p custom-file)
  (load custom-file nil 'nomessage))

;; Finder and desktop launchers do not inherit an interactive shell's PATH.
(defun dot-add-bin (dir)
  "Append DIR to the executable search paths when it exists."
  (let ((path (expand-file-name dir)))
    (when (file-directory-p path)
      (add-to-list 'exec-path path t)
      (unless (member (file-name-as-directory path) (parse-colon-path (getenv "PATH")))
        (setenv "PATH" (concat (getenv "PATH") path-separator path))))))

(mapc #'dot-add-bin '("~/.cargo/bin" "~/.local/share/mise/shims" "~/.local/bin"))

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(setq package-archive-priorities '(("gnu" . 20) ("nongnu" . 10))
      ;; magit-delta requires a date-versioned Magit and also uses Dash.
      package-pinned-packages '((magit . "melpa"))
      package-selected-packages
      '(apheleia cape consult consult-denote corfu dash denote diff-hl
        doom-modeline doom-themes
        embark embark-consult evil evil-collection evil-commentary evil-matchit
        evil-surround evil-visualstar fontaine forge git-timemachine jinx
        magit magit-delta marginalia markdown-mode minions mixed-pitch
        olivetti orderless org-appear org-cliplink org-download org-modern
        tempel treesit-fold vertico visual-fill-column writegood-mode))

(use-package which-key
  :if (locate-library "which-key")
  :config (which-key-mode 1))

(provide 'init-core)
