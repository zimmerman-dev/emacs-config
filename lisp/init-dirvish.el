;; ~/.emacs.d/lisp/init-dirvish.el

(use-package dired-x
  :ensure nil
  :hook (dired-mode . dired-omit-mode)
  :custom
  (dired-omit-files (concat "\\`[.]\\'" "\\|\\`[.][.]\\'" "\\|\\`[.].+")))

(use-package dirvish
  :ensure t
  :init
  (dirvish-override-dired-mode)
  :custom
  (dirvish-default-layout '(0 0.25 0.75)) ; 0 parent panes, 25% current dir, 75% preview
  (dirvish-attributes
   '(nerd-icons subtree-state collapse file-size))
  :config
  (defun my/dirvish-toggle ()
    "Open Dirvish if not active; close it if a Dirvish session is open."
    (interactive)
    (if (dirvish-curr)
        (dirvish-quit)
      (dirvish)))

  (defun my/dirvish-find-file-vertical ()
    "Close Dirvish and open the file under cursor in a vertical split."
    (interactive)
    (let ((file (dired-get-file-for-visit)))
      (dirvish-quit)
      (select-window (split-window-right))
      (find-file file)))

  (defun my/dirvish-find-file-horizontal ()
    "Close Dirvish and open the file under cursor in a horizontal split."
    (interactive)
    (let ((file (dired-get-file-for-visit)))
      (dirvish-quit)
      (select-window (split-window-below))
      (find-file file)))

  (defun my/dirvish-find-file-other-window ()
    "Close Dirvish and open the file under cursor in another existing window."
    (interactive)
    (let ((file (dired-get-file-for-visit)))
      (dirvish-quit)
      (find-file-other-window file)))

  (defun my/dirvish-find-file-other-tab ()
    "Close Dirvish and open the file under cursor in a new tab."
    (interactive)
    (let ((file (dired-get-file-for-visit)))
      (dirvish-quit)
      (find-file-other-tab file)))
  :bind
  (("C-c d" . my/dirvish-toggle)
   :map dirvish-mode-map
   ("TAB" . dirvish-subtree-toggle)
   ("."   . dired-omit-mode)
   ("s"   . dirvish-quicksort)
   ("?"   . dirvish-file-info-menu)
   ("c f" . dired-create-empty-file)
   ("c d" . dired-create-directory)
   ("o"   . nil)
   ("o v" . my/dirvish-find-file-vertical)
   ("o h" . my/dirvish-find-file-horizontal)
   ("o o" . my/dirvish-find-file-other-window)
   ("o t" . my/dirvish-find-file-other-tab)))

(provide 'init-dirvish)
