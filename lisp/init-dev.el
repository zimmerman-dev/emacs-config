;; ~/.emacs.d/lisp/init-dev.el

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; LSP (Language Server Protocol)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package lsp-mode
  :commands (lsp lsp-deferred)
  :hook
  ((c-mode . lsp-deferred)
   (c++-mode . lsp-deferred)
   (php-mode . lsp-deferred)
   (web-mode . lsp-deferred)
   (js2-mode . lsp-deferred)
   (sql-mode . lsp-deferred)
   (css-mode . lsp-deferred))
  :init
  (setq lsp-keymap-prefix "C-c l")
  :custom
  (lsp-diagnostics-provider :flymake)
  (lsp-enable-symbol-highlighting t)
  (lsp-enable-snippet t)
  (lsp-enable-on-type-formatting nil)
  ;; Use Emacs built-in completion instead of Company
  (lsp-completion-provider :none))

(use-package lsp-ui
  :after lsp-mode
  :hook
  (lsp-mode . lsp-ui-mode)
  :custom
  (lsp-ui-doc-enable t)
  (lsp-ui-doc-position 'at-point)
  (lsp-ui-sideline-enable t))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Java Development
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package lsp-java
  :hook ((java-mode . lsp-deferred)
         (java-ts-mode . lsp-deferred))
  :custom
  (lsp-java-format-tab-size 4)
  (lsp-java-format-insert-spaces t))

;; Java comment continuation
(add-hook 'java-mode-hook
          (lambda ()
            (local-set-key (kbd "RET")
                           #'c-context-line-break)))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Web Development & Databases
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; HTML
(use-package web-mode
  :mode "\\.html?\\'"
  :custom
  (web-mode-enable-auto-quoting nil))

;; Emmet
(use-package emmet-mode
  :hook (web-mode css-mode)
  :custom
  (emmet-self-closing-tag-style " /"))

;; JavaScript
(use-package js2-mode
  :mode "\\.js\\'"
  :interpreter "node"
  :custom
  (js2-basic-offset 2))

;; PHP
(use-package php-mode
  :mode "\\.php\\'")

;; SQL
(use-package sql
  :ensure nil
  :mode ("\\.sql\\'" . sql-mode)
  :init
  (setq sql-connection-alist
        '((azure-mysql
           (sql-product 'mysql)
           (sql-server "madcoll-sql.mysql.database.azure.com")
           (sql-user "jzimmerman3")
           (sql-port 3306))))
  :custom
  (sql-product 'mysql)
  (sql-mysql-program "mycli")
  (sql-mysql-options '("--ssl"))
  :config
  (with-eval-after-load 'lsp-mode
    (add-to-list 'lsp-disabled-clients 'sql-ls))
  
  (defun my/lsp-sql-execute ()
    "Execute active region (trimmed), or current SQL paragraph via `sql`."
    (interactive)
    (if (use-region-p)
        (let ((beg (region-beginning))
              (end (save-excursion
                     (goto-char (region-end))
                     (skip-chars-backward " \t\n\r")
                     (point))))
      (lsp-sql-execute-query beg end))
  (lsp-sql-execute-paragraph)))

(define-key sql-mode-map (kbd "C-c C-e") #'my/lsp-sql-execute)
(define-key sql-mode-map (kbd "C-c C-d") #'lsp-sql-switch-database)
(define-key sql-mode-map (kbd "C-c C-t") #'lsp-sql-show-tables)
(define-key sql-mode-map (kbd "C-c C-b") #'sql-send-buffer)
(define-key sql-mode-map (kbd "C-c C-r") #'sql-send-region))

;; Clutch
(use-package clutch
  :ensure t
  :commands (clutch-connect clutch-query-mysql))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Lisp, Completion, Snippets & Editing Helpers
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; SLIME (Common Lisp)
(setq inferior-lisp-program "sbcl")

;; Built-in completion preview (Emacs 30+) [commented out for corfu]
;;(use-package completion-preview
;;  :ensure nil
;;  :hook (prog-mode . completion-preview-mode))

;; Snippets
(use-package yasnippet
  :config
  (yas-global-mode 1))

(use-package yasnippet-snippets
  :after yasnippet)

;; Color codes highlighting
(use-package rainbow-mode
  :hook
  (prog-mode . rainbow-mode))

;; Autopairs
(electric-pair-mode 1)

(provide 'init-dev)
