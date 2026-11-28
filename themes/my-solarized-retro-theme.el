
;;; my-solarized-retro-theme.el --- Retro solarized light theme -*- lexical-binding: t; -*-

;;; Commentary:
;; Vintage workstation aesthetic with warm pale green paper,
;; teal syntax, copper strings, and muted blue accents.

;;; Code:

(deftheme my-solarized-retro
  "A retro solarized-inspired light theme.")

(let ((bg          "#F0EBCF")
      (fg          "#344B4A")
      (faded       "#65756B")
      (teal        "#217C78")
      (copper      "#B45E35")
      (blue        "#446D9B")
      (olive       "#727F38")
      (selection   "#C8D9C5")
      (active-line "#E4E6CE")
      (modeline    "#D6DDBF"))

  (custom-theme-set-faces
   'my-solarized-retro

   ;; Base
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,copper))))
   `(fringe ((t (:background ,bg))))

   ;; Syntax
   `(font-lock-builtin-face ((t (:foreground ,teal :weight bold))))
   `(font-lock-comment-face ((t (:foreground ,faded :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,faded))))
   `(font-lock-function-name-face ((t (:foreground ,blue :weight bold))))
   `(font-lock-keyword-face ((t (:foreground ,teal :weight bold))))
   `(font-lock-string-face ((t (:foreground ,copper))))
   `(font-lock-constant-face ((t (:foreground ,copper))))
   `(font-lock-type-face ((t (:foreground ,olive :weight bold))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-warning-face ((t (:foreground ,copper :weight bold))))

   ;; Dashboard
   `(dashboard-heading-face ((t (:foreground ,teal :weight bold))))

   ;; Highlighting
   `(highlight ((t (:background ,selection :foreground ,fg))))
   `(hl-line ((t (:background ,active-line))))
   `(region ((t (:background ,selection :foreground ,fg))))
   `(isearch ((t (:background ,copper :foreground ,bg))))
   `(lazy-highlight ((t (:background ,selection :foreground ,fg))))

   ;; Line numbers
   `(line-number ((t (:foreground ,faded :background ,bg))))
   `(line-number-current-line
     ((t (:foreground ,teal :background ,bg :weight bold))))

   ;; Minibuffer
   `(minibuffer-prompt ((t (:foreground ,teal :weight bold))))

   ;; Mode line
   `(mode-line
     ((t (:background ,modeline :foreground ,fg :box nil))))
   `(mode-line-inactive
     ((t (:background ,active-line :foreground ,faded :box nil))))

   ;; Pulsar
   `(pulsar-generic ((t (:background ,selection :extend t))))

   ;; Parentheses
   `(show-paren-match
     ((t (:background ,selection :foreground ,teal :weight bold))))
   `(show-paren-mismatch
     ((t (:background ,copper :foreground ,bg :weight bold))))

   ;; Borders
   `(vertical-border ((t (:foreground ,modeline))))
   `(window-divider ((t (:foreground ,modeline))))

   ;; Links
   `(link ((t (:foreground ,blue :underline t))))))

(provide-theme 'my-solarized-retro)

;;; my-solarized-retro-theme.el ends here
