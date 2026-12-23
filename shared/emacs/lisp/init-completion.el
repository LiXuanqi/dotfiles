;;; init-completion.el --- In-buffer completion -*- lexical-binding: t; -*-

(use-package corfu
  :if (locate-library "corfu")
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 2)
  (corfu-preselect 'prompt)
  (corfu-preview-current nil)
  :config
  (global-corfu-mode 1)
  (corfu-history-mode 1)
  (corfu-popupinfo-mode 1))

(use-package cape
  :if (locate-library "cape")
  :defer t
  :init
  ;; Give each major mode's own completion sources priority.
  (add-hook 'completion-at-point-functions #'cape-file t)
  (add-hook 'completion-at-point-functions #'cape-dabbrev t))

(provide 'init-completion)
