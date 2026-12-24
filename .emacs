;; -*- lexical-binding: t; -*-
;;melpa
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(require 'smex)
(require 'ace-window)
(require 'move-text)
(require 'dumb-jump)

;;conf global
(tool-bar-mode 0)
(scroll-bar-mode 0)
(menu-bar-mode 0)
(electric-pair-mode 1)
(ido-mode 0)
(setq-default indent-tabs-mode nil)
(setq-default tab-width 8)
(set-frame-font "iosevka 18" nil t)
(global-display-line-numbers-mode 1)
(setq backup-directory-alist '(("." . "~/MyEmacsBackups")))

;;pkg config
(ido-mode 1)
(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "M-X") 'smex-major-mode-commands)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)
(global-set-key (kbd "M-o") 'ace-window)
(global-set-key (kbd "M-p") 'move-text-up)
(global-set-key (kbd "M-n") 'move-text-down)
(projectile-mode +1)
(define-key projectile-mode-map (kbd "s-p") 'projectile-command-map)
(define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)         

;;duplicar linea
(defun rc/duplicate-line ()
  "Duplicate current line."
  (interactive)
  (let ((col (current-column)))
    (save-excursion
      (move-beginning-of-line 1)
      (kill-line)
      (yank)
      (open-line 1)
      (forward-line 1)
      (yank))
    (move-to-column col)))
(global-set-key (kbd "C-,") #'rc/duplicate-line)

;;ts-csharp
(use-package csharp-mode
  :ensure t
  :config
  (add-to-list 'auto-mode-alist '("\\.cs\\'" . csharp-ts-mode)))

(add-hook 'xref-backend-functions #'dumb-jump-xref-activate)

(add-hook 'c-mode-common-hook
          (lambda ()
            (setq tab-width 8
                  indent-tabs-mode t
                  c-basic-offset 8)))

;; basura
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(gruber-darker))
 '(custom-safe-themes
   '("01a9797244146bbae39b18ef37e6f2ca5bebded90d9fe3a2f342a9e863aaa4fd"
     default))
 '(package-selected-packages
   '(0blayout ace-window dumb-jump gruber-darker-theme
              markdown-preview-eww markdown-preview-mode move-text
              projectile restclient rust-mode smex sudo-edit))
 '(warning-suppress-log-types '((files missing-lexbind-cookie eval-buffer))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
