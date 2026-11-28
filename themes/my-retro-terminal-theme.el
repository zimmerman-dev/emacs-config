;;; my-retro-terminal-theme.el --- Retro terminal theme -*- lexical-binding: t; -*-

;;; Commentary:
;; Vintage terminal theme with warm amber, phosphor green,
;; and muted gold on a dark charcoal-green background.

;;; Code:

(deftheme my-retro-terminal
  "A warm vintage computer terminal-inspired dark theme.")

(let ((bg          "#191C19")
      (fg          "#D4C9A8")
      (faded       "#818575")
      (amber       "#E2A44F")
      (green       "#8FAF74")
      (gold        "#CEBA70")
      (selection   "#454A34")
      (active-line "#262C24")
      (modeline    "#303629"))

  (custom-theme-set-faces
   'my-retro-terminal

   ;; Base
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,amber))))
   `(fringe ((t (:background ,bg))))

   ;; Syntax
   `(font-lock-builtin-face ((t (:foreground ,gold :weight bold))))
   `(font-lock-comment-face ((t (:foreground ,faded :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,faded))))
   `(font-lock-function-name-face ((t (:foreground ,amber :weight bold))))
   `(font-lock-keyword-face ((t (:foreground ,amber :weight bold))))
   `(font-lock-string-face ((t (:foreground ,green))))
   `(font-lock-constant-face ((t (:foreground ,gold))))
   `(font-lock-type-face ((t (:foreground ,gold :weight bold))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-warning-face ((t (:foreground ,amber :weight bold))))

   ;; Dashboard
   `(dashboard-heading-face ((t (:foreground ,amber :weight bold))))

   ;; Highlighting
   `(highlight ((t (:background ,selection :foreground ,fg))))
   `(hl-line ((t (:background ,active-line))))
   `(region ((t (:background ,selection :foreground ,fg))))
   `(isearch ((t (:background ,amber :foreground ,bg))))
   `(lazy-highlight ((t (:background ,selection :foreground ,fg))))

   ;; Line numbers
   `(line-number ((t (:foreground ,faded :background ,bg))))
   `(line-number-current-line
     ((t (:foreground ,amber :background ,bg :weight bold))))

   ;; Minibuffer
   `(minibuffer-prompt ((t (:foreground ,amber :weight bold))))

   ;; Mode line
   `(mode-line
     ((t (:background ,modeline :foreground ,fg :box nil))))
   `(mode-line-inactive
     ((t (:background ,bg :foreground ,faded :box nil))))

      ;; Tab Bar
   `(tab-bar
     ((t (:background ,bg
          :foreground ,faded
          :box nil))))

   `(tab-bar-tab
     ((t (:background ,modeline
          :foreground ,amber
          :weight bold
          :box (:line-width 2
                :color ,amber
                :style flat-button)))))

   `(tab-bar-tab-inactive
     ((t (:background ,bg
          :foreground ,faded
          :weight normal
          :box nil))))
   
   ;; Pulsar
   `(pulsar-generic ((t (:background ,selection :extend t))))

   ;; Parentheses
   `(show-paren-match
     ((t (:background ,selection :foreground ,green :weight bold))))
   `(show-paren-mismatch
     ((t (:background ,amber :foreground ,bg :weight bold))))

   ;; Borders
   `(vertical-border ((t (:foreground ,modeline))))
   `(window-divider ((t (:foreground ,modeline))))

   ;; Links
   `(link ((t (:foreground ,gold :underline t))))))

(provide-theme 'my-retro-terminal)

;;; my-retro-terminal-theme.el ends here
