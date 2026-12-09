# Personal Emacs Config

My modular Emacs configuration for coding, note-taking, and general tinkering on WSL.

## Structure

Everything is split into focused modules under `lisp/` and loaded via `init.el`:

- **`init.el`** — Package management (`use-package` + MELPA), `exec-path`, and module loader.
- **`lisp/init-ui.el`** — Themes (defaulting to `alabaster-themes-light-bg`), theme cyclers, `doom-modeline`, fonts, and splash screen centering.
- **`lisp/init-dirvish.el`** — 2-pane `dirvish` file explorer setup with custom window/tab splitting and dotfile toggling.
- **`lisp/init-tools.el`** — Navigation and utilities (`avy`, `pulsar`, `vterm`, `recentf`, `save-place`).
- **`lisp/init-org.el`** — `org-mode`, `org-roam`, and Markdown (`markdown-mode` + `grip-mode`).
- **`lisp/init-dev.el`** — LSP (`lsp-mode`, `lsp-ui`, `lsp-java`), web dev (`web-mode`, `emmet`, `js2`, `php`, `sql`), `yasnippet`, and SLIME.
- **`lisp/init-eaf.el`** — Emacs Application Framework (browser, PDF viewer, media players, Git, etc.).
- **`lisp/init-keybindings.el`** — Global custom shortcuts and window/buffer helpers.
- **`keybindings.org`** — Quick-reference cheat sheet (accessible anytime with `C-c k`).
- **`lisp/init-completion.el`** — Minibuffer completion (`vertico`, `orderless`, `marginalia`, `savehist`), `which-key`, and in-buffer autocomplete (`corfu` with `nerd-icons` and doc popups).

## Setup

1. Clone this repo into `~/.emacs.d`:
   ```bash
   git clone https://github.com ~/.emacs.d
   ```
2. Launch Emacs—`use-package` will automatically install the configured MELPA packages on first startup.
3. *(Optional)* Install [Nerd Fonts](https://nerdfonts.com) (`FiraCode Nerd Font`) and clone [EAF](https://github.com) into `site-lisp/emacs-application-framework/` if using EAF modules.
4. EAF needs to be installed from github.
5. Themes are installed through `M-x: list-packages RET`, search for doom-themes, alabaster-themes, modus-themes, ayu-themes, base16-themes.

## License

This configuration is licensed under the [GPL-2.0](LICENSE).

