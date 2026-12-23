;;; init-minibuffer.el --- Matching, navigation and actions -*- lexical-binding: t; -*-

(use-package savehist
  :config (savehist-mode 1))

(use-package recentf
  :config (recentf-mode 1))

(use-package orderless
  :if (locate-library "orderless")
  :config
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles partial-completion))))
  (when (boundp 'completion-pcm-leading-wildcard)
    (setq completion-pcm-leading-wildcard t)))

(use-package vertico
  :if (locate-library "vertico")
  :demand t
  :bind (:map vertico-map
              ("RET" . vertico-directory-enter)
              ("DEL" . vertico-directory-delete-char)
              ("M-DEL" . vertico-directory-delete-word))
  :config (vertico-mode 1))

(use-package marginalia
  :if (locate-library "marginalia")
  :config (marginalia-mode 1))

(use-package consult
  :if (locate-library "consult")
  :bind (("C-x b" . consult-buffer)
         ("C-c l" . consult-line)
         ("C-c r" . consult-ripgrep)))

(use-package embark
  :if (locate-library "embark")
  :bind ("C-c a" . embark-act))

(use-package embark-consult
  :if (locate-library "embark-consult")
  :after embark)

(provide 'init-minibuffer)
