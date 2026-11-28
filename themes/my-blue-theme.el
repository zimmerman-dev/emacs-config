
;;; my-blue-theme.el --- Personal dark blue theme -*- lexical-binding: t; -*-

;;; Commentary:
;; Custom dark blue theme for Emacs.

;;; Code:

(deftheme my-blue
  "Personal dark blue color scheme.")

(custom-theme-set-faces
 'my-blue

 ;; Base colors
 '(default ((t (:background "#0D1317" :foreground "#F0FFF0"))))
 '(cursor ((t (:background "#8BADD6"))))
 '(fringe ((t (:background "#0D1317"))))

 ;; Syntax highlighting
 '(font-lock-builtin-face ((t (:foreground "#0E6BA8" :weight bold))))
 '(font-lock-comment-face ((t (:foreground "#4c4f69" :slant italic))))
 '(font-lock-function-name-face ((t (:foreground "#4279BD"))))
 '(font-lock-keyword-face ((t (:foreground "#4279BD" :weight bold))))
 '(font-lock-string-face ((t (:foreground "#0E6BA8"))))
 '(font-lock-type-face ((t (:foreground "#0E6BA8" :weight bold))))
 '(font-lock-variable-name-face ((t (:foreground "#F0FFF0"))))
 '(font-lock-warning-face ((t (:foreground "#89D2DC" :weight bold))))

 ;; Dashboard
 '(dashboard-heading-face ((t (:foreground "#4279BD" :weight bold))))

 ;; Highlighting
 '(highlight ((t (:background "#8BADD6" :foreground "#0D1317"))))
 '(hl-line ((t (:background "#101D42"))))
 '(region ((t (:background "#8BADD6" :foreground "#0D1317"))))

 ;; Line numbers
 '(line-number ((t (:foreground "#4c4f69" :background "#0D1317"))))
 '(line-number-current-line
   ((t (:foreground "#F0FFF0" :background "#0D1317" :weight bold))))

 ;; Minibuffer
 '(minibuffer-prompt ((t (:foreground "#8BADD6" :weight bold))))

 ;; Mode line
 '(mode-line ((t (:background "#0D1317" :foreground "#F0FFF0" :box nil))))
 '(mode-line-inactive
   ((t (:background "#0D1317" :foreground "#4c4f69" :box nil))))

 ;; Pulsar
 '(pulsar-generic ((t (:background "#89D2DC" :extend t))))

 ;; Parentheses
 '(show-paren-match ((t (:foreground "#29bf12"))))
 '(show-paren-mismatch ((t (:foreground "#29bf12")))))

(provide-theme 'my-blue)

;;; my-blue-theme.el ends here
