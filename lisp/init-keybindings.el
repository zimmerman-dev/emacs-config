;; ~/.emacs.d/lisp/init-keybindings.el

;; Quick access to config files
(defun my/open-init-file ()
  "Open init.el."
  (interactive)
  (find-file user-init-file))

(defun my/open-keybindings-file ()
  "Open keybindings.org cheat sheet."
  (interactive)
  (find-file (expand-file-name "keybindings.org" user-emacs-directory)))

(global-set-key (kbd "C-c i") #'my/open-init-file)
(global-set-key (kbd "C-c k") #'my/open-keybindings-file)

;; Theme cycling (defined in init-ui.el)
(global-set-key (kbd "C-c t") #'my/cycle-all-themes)
(global-set-key (kbd "C-c T") #'my/cycle-favorite-themes)

;; EAF Git
(global-set-key (kbd "C-c g") #'eaf-open-git)

;; Frame management
;; NOTE: C-c n conflicts with Org-roam's C-c n prefix; consider C-c F or C-x 5 n if you use Org-roam
(global-set-key (kbd "C-c n") #'make-frame-command)
(global-unset-key (kbd "C-x 5 2"))

(global-set-key (kbd "C-c f") #'other-frame)
(global-unset-key (kbd "C-x 5 o"))

;; Editing & Line Navigation
(global-set-key (kbd "C-;") #'move-end-of-line)

(defun open-line-above ()
  "Insert an empty line above the current line without moving point."
  (interactive)
  (save-excursion
    (beginning-of-line)
    (open-line 1)))

(defun my/newline-below ()
  "Create a new line below the current line, no matter where point is."
  (interactive)
  (end-of-line)
  (newline-and-indent))

(global-set-key (kbd "C-M-o") #'open-line-above)
(global-set-key (kbd "C-<return>") #'my/newline-below)

;; Window Resizing
(global-set-key (kbd "C-<left>")  #'shrink-window-horizontally)
(global-set-key (kbd "C-<right>") #'enlarge-window-horizontally)
(global-set-key (kbd "C-<down>")  #'shrink-window)
(global-set-key (kbd "C-<up>")    #'enlarge-window)

;; Tab Bar Management
(global-set-key (kbd "<C-tab>") #'tab-next)
(global-set-key (kbd "C-x K")   #'tab-close)
(global-set-key (kbd "C-x N")   #'tab-new)

;; Transient Buffer Navigation (C-x t then n / p)
(defun my/buffer-toggle-map ()
  "Transient keymap where `n` and `p` navigate buffers."
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "n") #'next-buffer)
    (define-key map (kbd "p") #'previous-buffer)
    map))

(defun my/enter-buffer-toggle-mode ()
  "Enter transient buffer navigation mode with `n` and `p`."
  (interactive)
  (message "Buffer Toggle Mode: [n] next | [p] previous | [any other key] exit")
  (set-transient-map (my/buffer-toggle-map) t))

(global-set-key (kbd "C-x t") #'my/enter-buffer-toggle-mode)

(provide 'init-keybindings)

