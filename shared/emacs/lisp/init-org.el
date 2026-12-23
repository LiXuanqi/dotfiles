;;; init-org.el --- Org notes -*- lexical-binding: t; -*-

(use-package org
  :defer t
  :custom
  (org-hide-emphasis-markers t)
  (org-pretty-entities t)
  (org-startup-indented t)
  (org-startup-with-inline-images t))

(use-package org-download
  :if (locate-library "org-download")
  :commands org-download-clipboard
  :hook (org-mode . org-download-enable)
  :custom
  (org-download-image-dir "./images")
  (org-download-heading-lvl nil))

(use-package org-modern
  :if (locate-library "org-modern")
  :hook (org-mode . org-modern-mode))

(use-package org-appear
  :if (locate-library "org-appear")
  :hook (org-mode . org-appear-mode))

(provide 'init-org)
