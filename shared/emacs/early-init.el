;;; early-init.el --- Frame defaults -*- lexical-binding: t; -*-

;; Hide the tool bar and scroll bars before the first graphical frame.
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)
(push '(internal-border-width . 12) default-frame-alist)
