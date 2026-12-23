;; init.el --- Emacs configuration -*- lexical-binding: t; -*-
;; Config state at Wed Dec 23 01:19:07 AM CET 2026'
;; Meant for little stability during trial period of emacs. 

;; File for emacs-generated content 
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror 'nomessage)

;; Font and theme
(setq modus-vivendi-palette-overrides ;; reduces halation slightly
      '((fg-main "#c8c8c8")
        (comment "#707070")))
(load-theme 'modus-operandi t)
(add-to-list 'default-frame-alist `(font . "FantasqueSansMono-17"))

;; optimize for left to right text
(setq-default bidi-paragraph-direction 'left-to-right)
(setq bidi-inhibit-bpa t)

;; turn off unecessary UI
(setopt inhibit-startup-screen t)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(blink-cursor-mode 0)
;; (menu-bar-mode 0) Add once comfortable

;; Line numbers
(setopt display-line-numbers-type 'relative)
(global-display-line-numbers-mode)
(setopt column-number-mode t)

;; Disable emacs file creation
(setq auto-save-default nil) ;; Disable automatic #filename# files.
(setq make-backup-files nil) ;; Disable filename~ backup files.
(setq create-lockfiles nil) ;; Disable .#filename lock files.

;; Prefer spaces over literal tab characters.
(setq-default indent-tabs-mode nil)

;; A tab character, if one exists, occupies four columns.
(setq-default tab-width 4)

;; Use four spaces as the general indentation (when no other specified).
(setq-default standard-indent 4)

;; more sensible default for "sentence" definition
(setopt sentence-end-double-space nil)

;; reindent lines after certain edits.
(electric-indent-mode 1)
(electric-pair-mode 1)

;; Update buffer when file changes on disk
(global-auto-revert-mode 1)
;; (global-auto-revert-non-file-buffers 1)


;; Make C-family modes use the Python indentation style.
(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode . "awk")
                                (other . "bsd")))


;; fido mode
(ido-mode 1) ;; Find Files and Buffers
(fido-vertical-mode 1)
(setopt ido-enable-flex-matching t)

(use-package which-key
  :config
  (which-key-mode))

(use-package typst-ts-mode
  :config
  (setq typst-ts-math-script-display '(nil . nil))
  ;; Restore normal font size. Default kinda sucks.
  (set-face-attribute 'typst-ts-subscript-face nil :height 1.0)
  (set-face-attribute 'typst-ts-superscript-face nil :height 1.0)
  :ensure t)

(use-package markdown-mode
  :ensure t)

(use-package magit
  :ensure t)
