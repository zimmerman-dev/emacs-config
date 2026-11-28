;;; my-matrix-theme.el --- Matrix-inspired dark theme -*- lexical-binding: t; -*-

;;; Commentary:
;; Extremely dark black-and-green theme inspired by old phosphor terminals
;; and the Matrix aesthetic.

;;; Code:

(deftheme my-matrix
  "A black-and-green Matrix-inspired theme.")

(let ((bg          "#000000")
      (fg          "#8CFF5F")
      (dim         "#3F7F3F")
      (green       "#00FF41")
      (bright      "#B7FFB7")
      (deep        "#0B1F0B")
      (selection   "#103010")
      (modeline    "#061206"))

  (custom-theme-set-faces
   'my-matrix

   ;; Base
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,green))))
   `(fringe ((t (:background ,bg))))

   ;; Syntax
   `(font-lock-builtin-face ((t (:foreground ,green :weight bold))))
   `(font-lock-comment-face ((t (:foreground ,dim :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,dim))))
   `(font-lock-function-name-face ((t (:foreground ,bright :weight bold))))
   `(font-lock-keyword-face ((t (:foreground ,green :weight bold))))
   `(font-lock-string-face ((t (:foreground ,fg))))
   `(font-lock-constant-face ((t (:foreground ,bright))))
   `(font-lock-type-face ((t (:foreground ,green :weight bold))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-warning-face ((t (:foreground ,bright :weight bold))))

   ;; Dashboard
   `(dashboard-heading-face ((t (:foreground ,green :weight bold))))

   ;; Highlighting
   `(highlight ((t (:background ,selection :foreground ,bright))))
   `(hl-line ((t (:background ,deep))))
   `(region ((t (:background ,selection :foreground ,bright))))
   `(isearch ((t (:background ,green :foreground ,bg :weight bold))))
   `(lazy-highlight ((t (:background ,deep :foreground ,bright))))

   ;; Line numbers
   `(line-number ((t (:foreground ,dim :background ,bg))))
   `(line-number-current-line
     ((t (:foreground ,green :background ,bg :weight bold))))

   ;; Minibuffer
   `(minibuffer-prompt ((t (:foreground ,green :weight bold))))

   ;; Mode line
   `(mode-line
     ((t (:background ,modeline :foreground ,green :box nil))))
   `(mode-line-inactive
     ((t (:background ,bg :foreground ,dim :box nil))))

   ;; Pulsar
   `(pulsar-generic ((t (:background ,selection :extend t))))

   ;; Parentheses
   `(show-paren-match
     ((t (:background ,deep :foreground ,bright :weight bold))))
   `(show-paren-mismatch
     ((t (:background ,green :foreground ,bg :weight bold))))

   ;; Borders
   `(vertical-border ((t (:foreground ,deep))))
   `(window-divider ((t (:foreground ,deep))))

   ;; Links
   `(link ((t (:foreground ,bright :underline t))))))

(provide-theme 'my-matrix)

;;; my-matrix-theme.el ends here
