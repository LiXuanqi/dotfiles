;;; init-programming.el --- Code reading and opt-in tools -*- lexical-binding: t; -*-

(defconst dot-grammars '(python javascript jsdoc typescript tsx rust go gomod gowork json yaml toml))

(defun dot-install-grammars ()
  "Install missing grammars from the recipes shipped with Emacs 31."
  (interactive)
  (unless (and (treesit-available-p) (fboundp 'treesit-ensure-installed))
    (user-error "Grammar setup requires Emacs 31 with Tree-sitter"))
  (dolist (lib '(python js typescript-ts-mode rust-ts-mode go-ts-mode
                        json-ts-mode yaml-ts-mode toml-ts-mode))
    (require lib))
  (dolist (lang dot-grammars)
    (unless (treesit-language-available-p lang)
      (treesit-install-language-grammar lang)))
  (message "Restart Emacs to enable the newly installed modes"))

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (when (boundp 'treesit-auto-install-grammar)
    (setq treesit-auto-install-grammar 'never))
  (dolist (entry '((python python-mode python-ts-mode)
                   (javascript js-mode js-ts-mode)
                   (javascript javascript-mode js-ts-mode)
                   (json js-json-mode json-ts-mode)
                   (toml conf-toml-mode toml-ts-mode)))
    (when (and (treesit-language-available-p (car entry)) (fboundp (nth 2 entry)))
      (add-to-list 'major-mode-remap-alist (cons (cadr entry) (nth 2 entry)))))
  (when (treesit-language-available-p 'gomod)
    (add-to-list 'auto-mode-alist '("/go\\.mod\\'" . go-mod-ts-mode)))
  (when (and (treesit-language-available-p 'gowork) (fboundp 'go-work-ts-mode))
    (add-to-list 'auto-mode-alist '("/go\\.work\\'" . go-work-ts-mode))))

(defun dot-code-reading ()
  "Enable navigation aids without starting a language server."
  (setq-local display-line-numbers 'relative)
  (when (and (fboundp 'treesit-parser-list) (treesit-parser-list)
             (locate-library "treesit-fold"))
    (treesit-fold-mode 1)))

(dolist (hook '(prog-mode-hook yaml-ts-mode-hook toml-ts-mode-hook))
  (add-hook hook #'dot-code-reading))
(show-paren-mode 1)

(defun dot-typescript-server (&optional _interactive)
  "Prefer project TypeScript, falling back to mise's separate npm install."
  (let* ((file "node_modules/typescript/lib/tsserver.js")
         (root (and (not (file-remote-p default-directory))
                    (not (locate-dominating-file default-directory file))
                    (executable-find "mise")
                    (ignore-errors (car (process-lines "mise" "where" "npm:typescript")))))
         (path (and root (expand-file-name file root))))
    `("typescript-language-server" "--stdio"
      ,@(when (and path (file-readable-p path))
          `(:initializationOptions (:tsserver (:path ,path)))))))

(defvar eglot-server-programs)
(with-eval-after-load 'eglot
  (when (executable-find "pyright-langserver")
    (add-to-list 'eglot-server-programs
                 '((python-mode python-ts-mode) . ("pyright-langserver" "--stdio"))))
  (when (executable-find "typescript-language-server")
    (add-to-list 'eglot-server-programs
                 '(((js-mode :language-id "javascript")
                    (js-ts-mode :language-id "javascript")
                    (typescript-ts-mode :language-id "typescript")
                    (tsx-ts-mode :language-id "typescriptreact"))
                   . dot-typescript-server))))

;; Run formatters explicitly.
(use-package apheleia
  :if (locate-library "apheleia")
  :defer t
  :config
  (dolist (pair '((python-ts-mode . ruff) (python-mode . ruff)
                  (js-ts-mode . prettier-javascript)
                  (typescript-ts-mode . prettier-typescript)
                  (tsx-ts-mode . prettier-typescript)
                  (go-ts-mode . gofmt) (rust-ts-mode . rustfmt)))
    (setf (alist-get (car pair) apheleia-mode-alist) (cdr pair))))

(provide 'init-programming)
