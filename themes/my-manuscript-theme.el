
;;; my-manuscript-theme.el --- Old academic manuscript theme -*- lexical-binding: t; -*-

;;; Commentary:
;; A warm, paper-inspired light theme with restrained syntax colors.

;;; Code:

(deftheme my-manuscript
  "An old academic manuscript-inspired light theme.")

(let ((paper       "#F3EBDD")
      (ink         "#292824")
      (faded       "#777166")
      (brown       "#78452F")
      (rust        "#A35A40")
      (olive       "#326B60")
      (selection   "#DCCDB7")
      (active-line "#EBE1D2"))

  (custom-theme-set-faces
   'my-manuscript

   ;; Base colors
   `(default ((t (:background ,paper :foreground ,ink))))
   `(cursor ((t (:background ,brown))))
   `(fringe ((t (:background ,paper))))

   ;; Syntax highlighting
   `(font-lock-builtin-face ((t (:foreground ,olive :weight bold))))
   `(font-lock-comment-face ((t (:foreground ,faded :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,faded))))
   `(font-lock-function-name-face ((t (:foreground ,brown))))
   `(font-lock-keyword-face ((t (:foreground ,brown :weight bold))))
   `(font-lock-string-face ((t (:foreground ,rust))))
   `(font-lock-constant-face ((t (:foreground ,rust))))
   `(font-lock-type-face ((t (:foreground ,olive :weight bold))))
   `(font-lock-variable-name-face ((t (:foreground ,ink))))
   `(font-lock-warning-face ((t (:foreground ,rust :weight bold))))

   ;; Dashboard
   `(dashboard-heading-face ((t (:foreground ,brown :weight bold))))

   ;; Highlighting and selection
   `(highlight ((t (:background ,selection :foreground ,ink))))
   `(hl-line ((t (:background ,active-line))))
   `(region ((t (:background ,selection :foreground ,ink))))
   `(isearch ((t (:background ,brown :foreground ,paper))))
   `(lazy-highlight ((t (:background ,selection :foreground ,ink))))

   ;; Line numbers
   `(line-number ((t (:foreground ,faded :background ,paper))))
   `(line-number-current-line
     ((t (:foreground ,ink :background ,paper :weight bold))))

   ;; Minibuffer
   `(minibuffer-prompt ((t (:foreground ,brown :weight bold))))

   ;; Mode line
   `(mode-line
     ((t (:background ,selection :foreground ,ink :box nil))))
   `(mode-line-inactive
     ((t (:background ,active-line :foreground ,faded :box nil))))

   ;; Pulsar
   `(pulsar-generic ((t (:background ,selection :extend t))))

   ;; Parentheses
   `(show-paren-match
     ((t (:background ,selection :foreground ,olive :weight bold))))
   `(show-paren-mismatch
     ((t (:background ,rust :foreground ,paper :weight bold))))

   ;; Borders and separators
   `(vertical-border ((t (:foreground ,selection))))
   `(window-divider ((t (:foreground ,selection))))

   ;; Links
   `(link ((t (:foreground ,brown :underline t))))))

(provide-theme 'my-manuscript)

;;; my-manuscript-theme.el ends here
