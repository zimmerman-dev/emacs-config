;; ~/.emacs.d/lisp/init-markdown.el

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Markdown Core
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Major mode for Markdown and GitHub Flavored Markdown
(use-package markdown-mode
  :mode (("README\\.md\\'" . gfm-mode)
         ("\\.md\\'" . markdown-mode)
         ("\\.markdown\\'" . markdown-mode)))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Table Formatting & Visual Wrapping
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Visually wrap long Markdown table cells without altering underlying text
(use-package markdown-table-wrap
  :after markdown-mode
  :custom
  (markdown-table-wrap-pretty-default-on-major-modes '(markdown-mode gfm-mode))
  :hook
  ((markdown-mode gfm-mode) . markdown-table-wrap-pretty-mode)
  :bind
  (:map markdown-mode-map
        ("C-c C-x C-k" . markdown-table-wrap-pretty-toggle))
  :config
  (require 'markdown-table-wrap-pretty))

(provide 'init-markdown)
