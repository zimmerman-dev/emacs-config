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

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; In-Buffer Autocomplete Popup (Corfu + Icons + Docs)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package corfu
  :custom
  (corfu-auto t)                 ; Open popup automatically as you type
  (corfu-auto-delay 0.2)         ; Slight delay so it doesn't flicker
  (corfu-auto-prefix 2)          ; Trigger after typing 2 characters
  (corfu-cycle t)                ; Wrap around top/bottom of list
  (corfu-popupinfo-delay '(0.5 . 0.2)) ; Show docs after 0.5s, update in 0.2s
  :init
  (global-corfu-mode 1)
  (corfu-popupinfo-mode 1))      ; Built-in extension for side-by-side doc popups

;; Add Nerd Icons (method, variable, class, snippet, etc.) to Corfu
(use-package nerd-icons-corfu
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(provide 'init-completion)
