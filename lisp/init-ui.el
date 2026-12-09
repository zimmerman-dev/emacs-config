;; ~/.emacs.d/lisp/init-ui.el

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Clean Centered Focus Mode (Olivetti)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;(use-package olivetti
;;  :custom
;;  (olivetti-body-width 100)
;;  :init
;;  (add-hook 'org-mode-hook #'olivetti-mode)
;;  (add-hook 'markdown-mode-hook #'olivetti-mode)
;;  (add-hook 'olivetti-mode-hook
;;            (lambda ()
;;              (if olivetti-mode
;;                  (progn
;;                    (display-line-numbers-mode -1)
;;                    (setq-local line-spacing 4))
;;               (display-line-numbers-mode 1)
;;                (setq-local line-spacing nil)))))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Stripes (off)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;(use-package stripes
;;  :ensure t
;;  :hook ((text-mode prog-mode) . stripes-mode)
;;  :config
;;  ;; Set to 1 for every other line, or 2/3 for wider bands
;;  (setq stripes-unit 1)
;;  ;; Pick a subtle background shade that slightly contrasts with your theme
;;  (set-face-background 'stripes "#fcfcfc"))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Themes
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Custom theme directory
(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))

;; Default theme
(load-theme 'doom-sourcerer t)
(set-face-attribute 'fringe nil :background nil) ; Apply on Startup

;; Curated list of favorite themes
(defvar my/favorite-themes
  '(alabaster-themes-light-bg
    alabaster-themes-dark
    base16-ayu-light
    base16-catppuccin-latte
    base16-helsinki
    base16-cerulean-signal-light
    base16-chicago-day
    base16-chinoiserie
    base16-circus
    base16-default-light
    base16-google-dark
    base16-heetch-light
    base16-kanagawa
    base16-neovim-light
    base16-vice
    base16-unikitty-reversible
    base16-unikitty-light
    doom-one-light
    doom-oksolar-light
    doom-nova
    doom-monokai-pro
    doom-material-dark
    doom-horizon
    doom-dark+
    doom-ayu-light
    doom-ayu-dark
    doom-xcode
    doom-oceanic-next
    doom-one
    doom-sourcerer
    doom-spacegrey
    modus-operandi-deuteranopia)
  "List of favorite themes for quick cycling.")

(defun my/cycle-theme-from-list (themes)
  "Cycle to the next theme in THEMES."
  (let* ((current (seq-find #'custom-theme-enabled-p themes))
         (remaining (cdr (memq current themes)))
         (next (or (car remaining) (car themes))))
    (mapc #'disable-theme custom-enabled-themes)
    (load-theme next t)
    (set-face-attribute 'fringe nil :background nil) ; Re-apply after theme load
    (message "Theme: %s" next)))

(defun my/cycle-all-themes ()
  "Cycle through all installed and custom themes."
  (interactive)
  (my/cycle-theme-from-list (custom-available-themes)))

(defun my/cycle-favorite-themes ()
  "Cycle through `my/favorite-themes'."
  (interactive)
  (my/cycle-theme-from-list my/favorite-themes))

;; Modeline
(use-package doom-modeline
  :hook (after-init . doom-modeline-mode))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; GUI & Appearance
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Classic Emacs interface
(menu-bar-mode 1)
(tool-bar-mode -1)
(tooltip-mode -1)
(tab-bar-mode 1)
(scroll-bar-mode -1)
(global-visual-line-mode 1)
(fringe-mode '())

;; Frame and Window appearance and behavior
(set-frame-parameter nil 'undecorated t)
(setq frame-resize-pixelwise t)
(setq window-resize-pixelwise t)

;; Font
(set-face-attribute 'default nil
                    :family "FiraCode Nerd Font"
                    :height 150)

;; Disable audible bell
(setq ring-bell-function 'ignore)

;; Line numbers & highlighting
(global-display-line-numbers-mode 1)
(column-number-mode 1)
(global-hl-line-mode 1)
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq c-basic-offset 4)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Custom Startup Screen Spacing & Centering
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Prevent auto-save-list files and the startup recovery notice
(setq auto-save-list-file-prefix nil)

(defun my/center-splash-buffer (&optional window)
  "Center the *GNU Emacs* splash buffer and push the version footer to the bottom."
  (let ((win (or window (get-buffer-window "*GNU Emacs*"))))
    (when (and win (window-live-p win))
      (with-current-buffer (window-buffer win)
        (let ((inhibit-read-only t))
          ;; 1. Keep vertical line spacing active
          (setq-local line-spacing 10)

          ;; 2. Horizontal centering via left margin
          (let* ((win-width (window-body-width win))
                 (content-width 74)
                 (left-margin (max 0 (/ (- win-width content-width) 2))))
            (set-window-margins win left-margin 0))

          ;; 3. Strip any existing blank padding lines at top & before footer
          (save-excursion
            (goto-char (point-min))
            (while (looking-at-p "^$")
              (delete-char 1))
            (when (re-search-forward "^This is GNU Emacs" nil t)
              (beginning-of-line)
              (while (and (> (point) (point-min))
                          (save-excursion (forward-line -1) (looking-at-p "^$")))
                (forward-line -1)
                (delete-char 1))))

          ;; 4. Center top content & push footer all the way down
          (save-excursion
            (let* ((win-height (window-body-height win))
                   (line-scale 1.6)
                   (visual-rows (floor (/ win-height line-scale)))
                   (footer-pos (progn
                                 (goto-char (point-min))
                                 (if (re-search-forward "^This is GNU Emacs" nil t)
                                     (line-beginning-position)
                                   (point-max))))
                   (main-lines (count-lines (point-min) footer-pos))
                   (footer-lines (count-lines footer-pos (point-max)))
                   (available-for-main (- visual-rows footer-lines 1))
                   (top-pad (max 1 (/ (- available-for-main main-lines) 2)))
                   (bottom-pad (max 1 (- visual-rows top-pad main-lines footer-lines 1))))
              (goto-char (point-min))
              (insert (make-string top-pad ?\n))
              (when (re-search-forward "^This is GNU Emacs" nil t)
                (beginning-of-line)
                (insert (make-string bottom-pad ?\n))))))))))

(defun my/setup-splash-screen (&rest _)
  "Apply spacing and auto-centering hooks to the startup screen."
  (when-let ((buf (get-buffer "*GNU Emacs*")))
    (with-current-buffer buf
      (add-hook 'window-size-change-functions #'my/center-splash-buffer nil t)
      (my/center-splash-buffer))))

(advice-add 'fancy-startup-screen :after #'my/setup-splash-screen)
(advice-add 'about-emacs :after #'my/setup-splash-screen)

(provide 'init-ui)
