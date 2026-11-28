;; ~/.emacs.d/lisp/init-completion.el

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Minibuffer Completion (Vertico + Orderless + Marginalia)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Vertical minibuffer dropdown UI
(use-package vertico
  :init
  (vertico-mode 1))

;; Space-separated, out-of-order fuzzy matching in minibuffer
(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

;; Helpful annotations (docstrings, keybindings, file sizes/permissions)
(use-package marginalia
  :init
  (marginalia-mode 1))

;; Persist minibuffer history across Emacs restarts (sorts M-x by most used)
(use-package savehist
  :ensure nil
  :init
  (savehist-mode 1))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Keybinding Discovery (Built into Emacs 30+)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package which-key
  :ensure nil
  :custom
  (which-key-idle-delay 0.5)
  :init
  (which-key-mode 1))

(provide 'init-completion)
