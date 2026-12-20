;; init.el --- Emacs configuration -*- lexical-binding: t; -*-

(setq modus-vivendi-palette-overrides ;; reduces halation slightly
      '((fg-main "#c8c8c8")
        (comment "#707070")))
(load-theme 'modus-operandi t)
(add-to-list 'default-frame-alist `(font . "FantasqueSansMono-17"))
(setq-default bidi-paragraph-direction 'left-to-right)
(setq bidi-inhibit-bpa t)

(setopt inhibit-startup-screen t)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(blink-cursor-mode 0)

(setopt display-line-numbers-type 'relative)
(global-display-line-numbers-mode)
(setopt line-number-mode t) ;; Show current line in modeline
(setopt column-number-mode t)

;; Disable emacs file creation
(setq auto-save-default nil) ;; Disable automatic #filename# files.
(setq make-backup-files nil) ;; Disable filename~ backup files.
(setq create-lockfiles nil) ;; Disable .#filename lock files.

;; Prefer spaces over literal tab characters.
(setq-default indent-tabs-mode nil)

;; A tab character, if one exists, occupies four columns.
(setq-default tab-width 4)

;; Use four spaces as the general programming indentation default.
(setq-default standard-indent 4)

(setopt sentence-end-double-space nil)

;; reindent lines after certain edits.
(electric-indent-mode 1)
(electric-pair-mode 1)


;; Make C-family modes use the Python indentation style.
(setq c-default-style "python"
      c-basic-offset 4)

;; fido mode
(require 'ido)
(ido-mode 1) ;; Find Files and Buffers
(fido-mode 1) ;; Command Completion
(fido-vertical-mode 1)
(setopt ido-enable-flex-matching t)

(use-package which-key
  :config
  (which-key-mode))

(use-package typst-ts-mode
  :config
  (setq typst-ts-math-script-display '(nil . nil))
  ;; Restore normal font size.
  (with-eval-after-load 'typst-ts-mode
    (set-face-attribute 'typst-ts-subscript-face nil :height 1.0)
    (set-face-attribute 'typst-ts-superscript-face nil :height 1.0))
  :ensure t)

(use-package markdown-mode
  :ensure t)

(use-package magit
  :ensure t)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(magit markdown-mode typst-ts-mode)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
