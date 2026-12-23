;;; init-markdown.el --- Blog posts and GitHub Markdown -*- lexical-binding: t; -*-

(use-package markdown-mode
  :if (locate-library "markdown-mode")
  :commands (markdown-preview markdown-toggle-markup-hiding markdown-toggle-inline-images)
  :mode (("\\.\\(?:md\\|markdown\\|mdown\\)\\'" . markdown-mode)
         ("README\\.md\\'" . gfm-mode))
  :custom
  (markdown-fontify-code-blocks-natively t)
  (markdown-hide-markup t)
  :config
  (when (executable-find "pandoc")
    (setq markdown-command "pandoc --from=gfm --to=html5")))

(provide 'init-markdown)
