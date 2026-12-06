;; init.el --- Emacs configuration -*- lexical-binding: t; -*-

;; ---------------------------------------------------------------------------
;; THE RULE FOR THIS FILE
;; This file (and custom.el) is edited ONLY in the Sunday 1h block. Any other
;; time it is read-only (chmod a-w). The point of the trial is to learn Emacs
;; as it is, not to tune it. Wanting to change something on a Tuesday is data:
;; write it in a notes file and decide on Sunday whether it was real friction.
;;
;; Trial started: 2026-11-21    Trial verdict date: 2026-12-31
;; ---------------------------------------------------------------------------

;; [added] Emacs 31 warns whenever it loads an .el file whose first line lacks
;; the "lexical-binding: t" cookie. The ones you see come from third-party
;; packages (evil 1.15.0's evil.el), not from your files: this file has the
;; cookie on line 1. It is harmless noise, and fixing it is upstream's job.
;; This hides only that one warning type, everywhere. Delete this line once
;; the packages you use ship fixed releases (or if you want to see it again).
;; Harmless on older Emacs versions: it just adds an entry to a list.
;; (require 'warnings) first: the variable does not exist until that library
;; is loaded, and touching it before then is an init error.
(require 'warnings)
(add-to-list 'warning-suppress-types '(files missing-lexbind-cookie))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; [changed] Was a hardcoded path + load-file. locate-user-emacs-file follows
;; wherever this Emacs keeps its config (~/.config/emacs or ~/.emacs.d), so it
;; works unchanged on another machine. 'noerror stops a missing custom.el from
;; aborting the whole init on a fresh install.
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror 'nomessage)

(setopt ring-bell-function 'ignore)

;; Disable automatic #filename# files.
(setq auto-save-default nil)

;; Disable filename~ backup files.
(setq make-backup-files nil)

;; Disable .#filename lock files.
(setq create-lockfiles nil)



;; disable gui clutter

(setopt inhibit-startup-screen t)
(menu-bar-mode 1) ;; keeping for discoverability
(tool-bar-mode 0)
(scroll-bar-mode 0)
(blink-cursor-mode 0)


;; ido mode
(require 'ido)
(ido-mode 1)
(ido-everywhere 1)
(setopt ido-enable-flex-matching t)

(use-package smex
  :ensure t
  :config (global-set-key (kbd "M-x") 'smex)
  )

(setopt display-line-numbers-type 'relative)
(global-display-line-numbers-mode)
(setopt line-number-mode t)                        ; Show current line in modeline
(setopt column-number-mode t)                      ; Show column as well

(load-theme 'modus-operandi :no-confirm)
(add-to-list 'default-frame-alist `(font . "Iosevka-17"))
(setq-default bidi-paragraph-direction 'left-to-right)
(setq bidi-inhibit-bpa t)

;; Customize Org mode appearance
(add-hook 'org-mode-hook #'visual-line-mode)

(custom-set-faces
 '(org-level-1 ((t (:height 1.6 :weight bold))))
 '(org-level-2 ((t (:height 1.4 :weight bold))))
 '(org-level-3 ((t (:height 1.2 :weight bold))))
 '(org-level-4 ((t (:height 1.1 :weight semi-bold))))
 '(org-level-5 ((t (:height 1.0 :weight semi-bold))))
 '(org-level-6 ((t (:height 1.0 :weight normal))))
 '(org-level-7 ((t (:height 1.0 :weight normal))))
 '(org-level-8 ((t (:height 1.0 :weight normal))))
)

(with-eval-after-load 'org
  ;; Use dvisvgm for SVG previews
  (setq org-preview-latex-default-process 'dvisvgm)

  ;; Increase equation preview size
  (setq org-format-latex-options
        (plist-put org-format-latex-options :scale 1.8)))


(setopt window-combination-resize t)

;; tabs
(setq-default indent-tabs-mode nil)
(setq tab-always-indent t)
(setq-default tab-width 4)
(setq-default fill-column 80)
(setopt sentence-end-double-space nil)

(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode . "awk")
                                (other . "bsd")))

(defun count-non-whitespace-chars ()
  "Count characters in the current buffer (or active region) excluding whitespace."
  (interactive)
  (let* ((start (if (use-region-p) (region-beginning) (point-min)))
         (end   (if (use-region-p) (region-end) (point-max)))
         (count (cl-count-if-not
                 (lambda (ch) (memq (char-syntax ch) '(?\s ?\-)))
                 (buffer-substring-no-properties start end))))
    (message "Non-whitespace characters: %d" count)))

;; autopairs not used in nvim, might consider adding later
(electric-pair-mode 1)

(setq-default compilation-scroll-output t)

;; Mouse support
(when (display-graphic-p)
  (mouse-shift-adjust-mode)
  (context-menu-mode))


(use-package which-key
  :config
  (which-key-mode))

(use-package markdown-mode
  :ensure t
  )

(use-package typst-ts-mode
  :ensure t
  )

;; Workaround for evil 1.15.0 / Emacs 31.
(defvar evil-mode-buffers '())

(use-package evil
  :ensure t

  :init
  ;; EXPERIMENTAL: use emacs bindings for all non-text buffers
  (setopt evil-default-state 'emacs)
  ;; C-u scrolls up half a page, like vim. Default Emacs C-u is the universal
  ;; argument (C-u 4 ...); that still works in insert state and via M-1..M-9.
  (setopt evil-want-C-u-scroll t)
  ;; Y yanks to end of line (y$), matching Neovim's default since 0.6.
  ;; Evil's default is the older vi behaviour, where Y == yy.
  (setopt evil-want-Y-yank-to-eol t)
  ;; Real undo/redo (u and C-r) using Emacs's own built-in undo-redo (Emacs 28+).
  (setopt evil-undo-system 'undo-redo)

  ;; Use native vim bindings for window management
  (setopt evil-want-C-w-in-emacs-state t)
  (setopt evil-want-C-w-delete t)
  (setopt evil-vsplit-window-right t)
  (setopt evil-split-window-below t)

  ;; Make evil not have to use g-[j|k] to move in vis-l
  (setopt evil-respect-visual-line-mode t)

  ;; Make emacs treat words more like vim
  (setopt evil-symbol-word-search t)
  :config
  (evil-set-initial-state 'prog-mode 'normal)
  (evil-set-initial-state 'text-mode 'normal)
  (evil-set-initial-state 'conf-mode 'normal)
  (evil-set-initial-state 'fundamental-mode 'normal)
  (evil-set-initial-state 'git-commit-mode 'emacs)
  (evil-set-initial-state 'compilation-mode 'emacs)
  (defalias #'forward-evil-word #'forward-evil-symbol)

  ;; ;; This is huge: Different cursor color for emacs mode
  ;; (setq
  ;;  evil-normal-state-cursor  '(box "#1565c0")
  ;;  evil-insert-state-cursor  '(bar "#1565c0")
  ;;  evil-visual-state-cursor  '(box "#1565c0")
  ;;   ;; use default for emacs in case config breaks
  ;;  evil-emacs-state-cursor   nil) 

  (evil-mode 1))


;; ===========================================================================
;; MAGIT: git inside Emacs. Part of what the trial is testing.
;; ===========================================================================
;; Needs the `git' binary on PATH (you have it). Its dependencies (transient,
;; with-editor, magit-section, ...) are installed automatically.

(use-package magit
  ;; A bare (use-package magit) only CONFIGURES a package, it never installs
  ;; one. That is why it failed with "Cannot load magit". :ensure t installs
  ;; it from NonGNU ELPA on first start (needs network, and writes custom.el,
  ;; so do it in an unlocked Sunday block).
  :ensure t

  ;; C-x g is the key magit's own manual recommends, and it is unbound in
  ;; stock Emacs, so it collides with nothing. :bind also loads magit lazily,
  ;; on the first press, which keeps startup fast.
  :bind ("C-x g" . magit-status))

;; How magit and evil coexist, with no extra config: evil already starts
;; magit's buffers (status, log, diff, revision, process, refs, stash,
;; reflog, interactive rebase) in Emacs state, so magit's own keys work
;; as documented: s stage, u unstage, c commit, TAB expand, q quit, ? help.
;; Do not try to learn them as vim keys. Learn them as magit's, since
;; discovering them is part of the trial. Press ? for the full list.
;; Known gap: two rarely used list views (magit-repolist-mode and
;; magit-submodule-list-mode) start in normal state. Press C-z there to get
;; magit's own keys.
;;
;; Commit message buffers are ordinary text buffers: press i to type, then
;; C-c C-c to finish the commit or C-c C-k to abort.
