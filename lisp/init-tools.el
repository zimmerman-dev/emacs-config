;; ~/.emacs.d/lisp/init-tools.el

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; File History & Backups
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Recent files
(setq recentf-max-saved-items 100)
(recentf-mode 1)

;; Remember cursor position when reopening files
(save-place-mode 1)

;; Disable automatic backup (~) files
(setq make-backup-files nil)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Navigation & Visual Feedback
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Avy (fast jump to visible characters)
(use-package avy
  :bind
  ("M-j" . avy-goto-char-timer))

;; Pulsar (highlight cursor line after jumps/window switches)
(use-package pulsar
  :custom
  (pulsar-delay 0.055)
  (pulsar-iterations 10)
  (pulsar-face 'pulsar-generic)
  :config
  (dolist (command
           '(recenter-top-bottom
             reposition-window
             other-window
             delete-window
             delete-other-windows
             next-buffer
             previous-buffer
             consult-goto-line
             xref-find-definitions
             xref-go-back
             scroll-up-command
             scroll-down-command))
    (add-to-list 'pulsar-pulse-functions command t))
  (pulsar-global-mode 1))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Terminal Integration
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package vterm
  :commands (vterm my/vterm-home)
  :custom
  (vterm-always-compile-module t)
  :bind
  ("<f7>" . vterm)
  :config
  (defun my/vterm-home ()
    "Open vterm in the home directory."
    (interactive)
    (let ((default-directory (expand-file-name "~/")))
      (vterm))))

(provide 'init-tools)
