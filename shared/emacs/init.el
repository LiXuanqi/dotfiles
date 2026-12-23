;;; init.el --- Emacs configuration -*- lexical-binding: t; -*-

(add-to-list 'load-path (locate-user-emacs-file "lisp"))
(require 'init-core)
(require 'init-minibuffer)
(require 'init-completion)
