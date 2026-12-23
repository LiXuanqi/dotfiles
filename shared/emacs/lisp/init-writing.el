;;; init-writing.el --- Shared prose layout and checks -*- lexical-binding: t; -*-

(use-package jinx
  :if (locate-library "jinx")
  :defer t
  :config
  (when (member jinx-languages '("C" "POSIX" ""))
    (setq jinx-languages "en_US")))

(defvar dot-use-jinx
  (and (bound-and-true-p module-file-suffix)
       (executable-find "enchant-2")
       (or (locate-library (concat "jinx-mod" module-file-suffix) t)
           (and (executable-find "pkg-config") (executable-find "cc")))
       (locate-library "jinx")))

(defun dot-prose ()
  "Keep paragraphs unbroken on disk and limit their displayed width."
  (visual-line-mode 1)
  (setq-local line-spacing 0.18)
  (when (and (display-graphic-p) (require 'mixed-pitch nil t))
    (setq-local mixed-pitch-variable-pitch-cursor nil)
    (mixed-pitch-mode 1))
  (when (require 'visual-fill-column nil t)
    (setq-local visual-fill-column-width 84
                visual-fill-column-center-text t)
    (visual-fill-column-mode 1))
  (cond (dot-use-jinx (jinx-mode 1))
        ((executable-find "aspell")
         (setq-local ispell-program-name "aspell")
         (flyspell-mode 1))))

(defun dot-focus ()
  "Toggle a narrower writing column without stacking two margin modes."
  (interactive)
  (unless (require 'olivetti nil t)
    (user-error "Install Olivetti to use focus mode"))
  (if (bound-and-true-p olivetti-mode)
      (progn (olivetti-mode -1)
             (when (fboundp 'visual-fill-column-mode) (visual-fill-column-mode 1)))
    (when (bound-and-true-p visual-fill-column-mode) (visual-fill-column-mode -1))
    (setq-local olivetti-body-width 70)
    (olivetti-mode 1)))

(add-hook 'org-mode-hook #'dot-prose)
(add-hook 'markdown-mode-hook #'dot-prose)

(provide 'init-writing)
