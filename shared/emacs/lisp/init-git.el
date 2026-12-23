;;; init-git.el --- Review changes without touching the index -*- lexical-binding: t; -*-

(use-package magit
  :if (locate-library "magit")
  :defer t
  :custom (magit-diff-refine-hunk t))

;; Use the Git leader menu instead of modifying Magit's transient layout.
(setq forge-add-default-bindings nil)

(use-package diff-hl
  :if (locate-library "diff-hl")
  :config
  (global-diff-hl-mode 1)
  (unless (display-graphic-p) (diff-hl-margin-mode 1)))

(provide 'init-git)
