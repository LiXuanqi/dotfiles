;;; init-editing.el --- Modal editing -*- lexical-binding: t; -*-

(use-package evil
  :if (locate-library "evil")
  :init
  (setq evil-undo-system 'undo-redo)
  (when (locate-library "evil-collection")
    (setq evil-want-keybinding nil))
  :config
  ;; Evil 1.15 on Emacs 31: https://github.com/emacs-evil/evil/issues/1983
  (defvar evil-mode-buffers nil)
  (evil-mode 1)
  (when (require 'evil-collection nil t)
    (evil-collection-init '(dired help info magit magit-section markdown-mode)))
  (when (require 'evil-surround nil t) (global-evil-surround-mode 1))
  (when (require 'evil-commentary nil t) (evil-commentary-mode 1))
  (when (require 'evil-visualstar nil t) (global-evil-visualstar-mode 1))
  (when (require 'evil-matchit nil t) (global-evil-matchit-mode 1)))

(provide 'init-editing)
