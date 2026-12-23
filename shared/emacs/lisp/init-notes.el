;;; init-notes.el --- File-based notes -*- lexical-binding: t; -*-

(defvar denote-directory (expand-file-name "~/notes/"))

(defvar org-capture-templates)
(when (locate-library "denote")
  (with-eval-after-load 'org-capture
    (unless (assoc "n" org-capture-templates)
      (add-to-list 'org-capture-templates
                   '("n" "Denote note" plain (file denote-last-path)
                     (function denote-org-capture) :no-save t :jump-to-captured t)))))

(use-package consult-denote
  :if (locate-library "consult-denote")
  :after denote
  :config
  (when (executable-find "rg")
    (setq consult-denote-grep-command #'consult-ripgrep))
  (consult-denote-mode 1))

(provide 'init-notes)
