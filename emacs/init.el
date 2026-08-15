
;; additional repos - nongnu and melpa
(require 'package)
;(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/packages/"))
;;(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/"))
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;;(package-initialize)


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(column-number-mode t)
 '(company-quickhelp-color-background "black")
 '(company-quickhelp-color-foreground "white smoke")
 '(company-quickhelp-delay 1.5)
 '(company-quickhelp-mode t)
 '(doc-view-continuous t)
 '(geiser-guile-warning-level 'high)
 '(geiser-mode-smart-tab-p t)
 '(geiser-repl-highlight-output-p t)
 '(geiser-repl-query-on-kill-p nil)
 '(global-company-fuzzy-mode t nil (company-fuzzy))
 '(global-linum-mode t)
 '(indent-tabs-mode nil)
 '(indicate-buffer-boundaries 'left)
 '(indicate-empty-lines 1)
 '(inhibit-startup-screen t)
 '(ispell-dictionary nil)
 '(make-backup-files nil)
 '(show-paren-mode t)
 '(tool-bar-mode nil)
 '(vertico-mode t))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "DejaVu Sans Mono" :foundry "PfEd" :slant normal :weight normal :height 120 :width normal)))))


(add-hook 'prog-mode-hook 'display-line-numbers-mode)

(use-package purp-theme
  :ensure t
  :config
  (load-theme 'purp-light))

(display-time-mode t)

(server-start)

;;;; switch between windows with S-<left> S-<up> etc
(windmove-default-keybindings)

(use-package hide-mode-line
  :ensure t)

(use-package which-key
  :ensure t
  :config
  (which-key-mode t))

;; vterm with 256 color support
(use-package eterm-256color
  :ensure t)
(use-package vterm
  :ensure t
  :config
  (add-hook 'vterm-mode-hook #'eterm-256color-mode))
(use-package multi-vterm
  :ensure t
  :config
  (setq multi-vterm-program "/bin/bash")
  (global-set-key "\C-T" 'multi-vterm))

;; minibuffer
(use-package vertico
  :ensure t
  :config
  (add-hook 'after-init-hook 'vertico-mode))
(use-package marginalia
  :ensure t
  :config
  (add-hook 'after-init-hook 'marginalia-mode))

;; company
(use-package orderless
  :ensure t)
(use-package company
  :ensure t
  :config
  (add-hook 'after-init-hook 'global-company-mode))
(use-package company-fuzzy
  :ensure t)
(use-package company-quickhelp
  :ensure t
  :config
  (setq company-quickhelp-color-background "black")
  (setq company-quickhelp-color-foreground "white smoke")
  (setq company-quickhelp-delay 1.5)
  (company-quickhelp-mode t))



;;;; diff highlight
(use-package diff-hl
  :ensure t
  :config
  (global-diff-hl-mode)   ; enables diff-hl for all buffers
  (diff-hl-flydiff-mode)  ; enables diff on the fly - no need to save file to see changes
  (add-hook 'dired-mode-hook 'diff-hl-dired-mode))  ; adds diff-hl to dired

;;;; similar to meld - code comparison side by side
(use-package vdiff
  :ensure t
  :config
  (define-key vdiff-mode-map (kbd "C-c") vdiff-mode-prefix-map))


;;;; check code on the fly
(use-package flycheck
  :ensure t
  :config
  (add-hook 'after-init-hook #'global-flycheck-mode))

;;;; rainbow delimiters etc
(use-package rainbow-delimiters
  :ensure t
  (add-hook 'prog-mode-hook #'rainbow-delimiters-mode))
;; (use-package rainbow-identifiers
;;   :ensure t
;;   :config
;;   (add-hook 'prog-mode-hook #'rainbow-identifiers-mode))

;;;; dired
(use-package dired-icon
  :ensure t)
(use-package dired-rainbow
  :ensure t)


;;;; languages ;;;;;;;;;;
(use-package graphviz-dot-mode
  :ensure t)

(use-package markdown-mode
  :ensure t)
(use-package php-mode
  :ensure t)

(use-package geiser-guile
  :ensure t)
(use-package flycheck-guile
  :ensure t)

(use-package js2-mode
  :ensure t
  :config
  (add-to-list 'auto-mode-alist '("\\.js\\'" . js2-mode)))


;;;;;;;;;;;;;;;;;;;;;;;;;
;; exwm ;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;
(use-package exwm
  :ensure t
  :config
  ;; Set the initial workspace number.
  (setq exwm-workspace-number 4)
  ;; Make class name the buffer name.
  (add-hook 'exwm-update-class-hook
            (lambda () (exwm-workspace-rename-buffer exwm-class-name)))
  ;; Global keybindings.
  (setq exwm-input-global-keys
        `(([?\s-r] . exwm-reset) ;; s-r: Reset (to line-mode).
          ([?\s-w] . exwm-workspace-switch) ;; s-w: Switch workspace.
          ([?\s-&] . (lambda (cmd) ;; s-&: Launch application.
                       (interactive (list (read-shell-command "$ ")))
                       (start-process-shell-command cmd nil cmd)))
          ;; s-N: Switch to certain workspace.
          ,@(mapcar (lambda (i)
                      `(,(kbd (format "s-%d" i)) .
                        (lambda ()
                          (interactive)
                          (exwm-workspace-switch-create ,i))))
                    (number-sequence 0 9))))

  (setq exwm-input-simulation-keys
        '(
          ;; movement
          ([?\C-b] . [left])
          ([?\M-b] . [C-left])
          ([?\C-f] . [right])
          ([?\M-f] . [C-right])
          ([?\C-p] . [up])
          ([?\C-n] . [down])
          ([?\C-a] . [home])
          ([?\C-e] . [end])
          ([?\M-v] . [prior])
          ([?\C-v] . [next])
          ([?\C-d] . [delete])
          ([?\C-k] . [S-end delete])
          ;; cut/paste.
          ([?\C-w] . [?\C-x])
          ([?\M-w] . [?\C-c])
          ([?\C-y] . [?\C-v])
          ;; search
          ([?\C-s] . [?\C-f])
          ;; esc
          ([?\C-g] . [escape]))))

;; Enable EXWM
(exwm-wm-mode)
