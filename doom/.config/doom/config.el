;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'catppuccin)

(setq auto-dark-allow-osascript t)
(use-package auto-dark
  :ensure t
  :config
  (ignore-errors
    (setq auto-dark-themes '((catppuccin) (catppuccin)))

    (add-hook 'auto-dark-dark-mode-hook
              (lambda ()
                (setq catppuccin-flavor 'mocha)
                (catppuccin-reload)

                (let ((cursor-color "#cdd6f4"))
                  (setq evil-normal-state-cursor `(box ,cursor-color)
                        evil-insert-state-cursor `(bar ,cursor-color)
                        evil-visual-state-cursor `(hollow ,cursor-color))
                  (set-cursor-color cursor-color))))

    (add-hook 'auto-dark-light-mode-hook
              (lambda ()
                (setq catppuccin-flavor 'latte)
                (catppuccin-reload)

                (let ((cursor-color "#4c4f69"))
                  (setq evil-normal-state-cursor `(box ,cursor-color)
                        evil-insert-state-cursor `(bar ,cursor-color)
                        evil-visual-state-cursor `(hollow ,cursor-color))
                  (set-cursor-color cursor-color))))

    (auto-dark-mode 1)))

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; Configure for fish shell
(setq shell-file-name (executable-find "bash"))

(setq-default vterm-shell "/opt/homebrew/bin/fish")
(setq-default explicit-shell-file-name "/opt/homebrew/bin/fish")
(window-divider-mode 1)

;; modeline
(setq doom-modeline-height 30)
(setq doom-modeline-icon t)
(setq doom-modeline-major-mode-icon t)
(setq doom-modeline-lsp-icon t)
(setq doom-modeline-major-mode-color-icon t)
(setq doom-modeline-buffer-file-name-style 'auto)

;; ui
(setq-default line-spacing .3)
(after! lsp-mode
  ;; Ignore massive generated/build directories
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]\\.data\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]target\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]\\.git\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]\\node_modules\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]\\dist\\'")

  (setq lsp-headerline-breadcrumb-enable t))
(setq lsp-idle-delay 0.5)

;; show documentation on hover
(after! lsp-ui
  (setq lsp-ui-doc-enable t)
  (setq lsp-ui-doc-show-with-cursor t)
  (setq lsp-ui-doc-position 'at-point)
  (setq lsp-ui-doc-delay 0.5))

;; send files to trash instead of fully deleting
(setq delete-by-moving-to-trash t)

;; save automatically
(setq auto-save-default t)

;; project behavior
(setq +workspaces-on-switch-project-behavior nil)
(after! projectile
  (setq projectile-indexing-method 'alien)
  (setq projectile-sort-order 'recently-active)
  (setq projectile-enable-caching t))
(after! treemacs
  (treemacs-project-follow-mode 1)
  (with-eval-after-load 'treemacs
    (define-key treemacs-mode-map [mouse-1] #'treemacs-single-click-expand-action)))
(after! orderless
  (setq orderless-smart-case nil))

;; right sidebar
(after! vterm
  (set-popup-rule! "^\\*vterm" :ignore t))

(after! agent-shell
  (set-popup-rule! "^\\*agent-shell" :ignore t))

(defun my/vterm-buffer-p (buf _action)
  (with-current-buffer buf (derived-mode-p 'vterm-mode)))

(defun my/agent-shell-buffer-p (buf _action)
  (with-current-buffer buf (derived-mode-p 'agent-shell-mode)))

(add-to-list 'display-buffer-alist
             `(my/vterm-buffer-p
               (display-buffer-in-side-window)
               (side . right)
               (slot . 0)
               (window-width . 85)
               (window-parameters . ((no-delete-other-windows . t)
                                     (no-other-window . nil)))))

(add-to-list 'display-buffer-alist
             `(my/agent-shell-buffer-p
               (display-buffer-in-side-window)
               (side . right)
               (slot . 1)
               (window-width . 85)
               (window-parameters . ((no-delete-other-windows . t)
                                     (no-other-window . nil)))))

(add-hook 'vterm-mode-hook (lambda () (setq-local window-size-fixed nil)))
(add-hook 'agent-shell-mode-hook (lambda () (setq-local window-size-fixed nil)))

;; show cursor in vterm
(after! vterm
  ;; Make M-backspace and M-DEL send the correct sequence to delete the previous word in vterm
  (map! :map vterm-mode-map
        :i "<M-backspace>" (lambda () (interactive) (vterm-send-string "\e\x7f"))
        :i "M-DEL"         (lambda () (interactive) (vterm-send-string "\e\x7f")))

  ;; Prevent vterm from hijacking the cursor shape from Evil mode
  (defadvice! my/vterm-redraw-cursor-fix (fun &rest args)
    :around #'vterm--redraw
    (let ((cursor-type cursor-type))
      (apply fun args))))
(setq-hook! 'vterm-mode-hook line-spacing nil)

;; setup copilot
(use-package! copilot
  :hook (prog-mode . copilot-mode)
  :bind (:map copilot-completion-map
              ("C-<tab>" . 'copilot-accept-completion)
              ("C-TAB"   . 'copilot-accept-completion))
  :config
  (setq copilot-indent-offset-warning-disable t))

(add-hook 'prog-mode-hook 'copilot-mode)

;; setup agent-shell
(use-package! agent-shell
  :custom
  (agent-shell-session-strategy 'prompt)

  :config
  (setq agent-shell-anthropic-claude-environment
        (agent-shell-make-environment-variables :inherit-env t))

  (setq agent-shell-mcp-servers
        '(((name . "sentry")
           (type . "http")
           (headers . [])
           (url . "https://mcp.sentry.dev/mcp"))))

  (evil-define-key 'insert agent-shell-mode-map (kbd "RET") #'newline)
  (evil-define-key 'normal agent-shell-mode-map (kbd "RET") #'comint-send-input)

  (evil-define-key 'insert agent-shell-mode-map (kbd "<up>") nil)
  (evil-define-key 'insert agent-shell-mode-map (kbd "<down>") nil)

  (add-hook 'diff-mode-hook
            (lambda ()
              (when (string-match-p "\\*agent-shell-diff\\*" (buffer-name))
                (evil-emacs-state))))
  :ensure t)


;; python config
(after! python
  (define-key python-mode-map (kbd "<tab>") 'python-indent-shift-right)
  (define-key python-mode-map (kbd "<backtab>") 'python-indent-shift-left))
(setq-default python-indent-offset 4)
(setq lsp-disabled-clients '(basedpyright pylsp))
(add-hook 'python-mode-hook 'ruff-format-on-save-mode)

(setq completion-styles '(orderless basic substring))
(setq completion-ignore-case t)
(setq read-buffer-completion-ignore-case t)
(setq read-file-name-completion-ignore-case t)

(after! lsp-mode
  (setq lsp-completion-filter-on-incomplete nil)
  (require 'lsp-eslint)

  ;; vue config
  ;; from https://github.com/emacs-lsp/lsp-mode/issues/4838
  (setq lsp-volar-as-add-on t)
  (setq lsp-clients-typescript-plugins
        (let ((vue-plugin-path (expand-file-name "../../lib/node_modules/@vue/language-server"
                                                 (executable-find "vue-language-server"))))
          (vector
           `(:name "@vue/typescript-plugin"
             :location ,vue-plugin-path
             :languages ["vue"]))))

  (advice-add 'lsp-typescript-javascript-tsx-jsx-activate-p :around
              (lambda (orig-fn filename &rest args)
                (or (string-match-p "\\.vue\\'" filename)
                    (apply orig-fn filename args)))))

(add-hook 'web-mode-hook
          (lambda ()
            (when (and buffer-file-name (string-match-p "\\.vue\\'" buffer-file-name))
              (setq-local +format-with-lsp nil))))

(defun my/apply-eslint-fix-on-save ()
  (when (and (eq major-mode 'web-mode)
             buffer-file-name
             (string-match-p "\\.vue\\'" buffer-file-name)
             (bound-and-true-p lsp-mode))
    (lsp-eslint-apply-all-fixes)))

(add-hook 'before-save-hook #'my/apply-eslint-fix-on-save)

(setq-default tab-width 2)
(setq-default indent-tabs-mode nil)

(after! web-mode
  (setq web-mode-code-indent-offset 2
        web-mode-css-indent-offset 2
        web-mode-markup-indent-offset 2
        web-mode-script-padding 0
        web-mode-style-padding 0))

(after! js2-mode
  (setq js2-basic-offset 2))

(after! typescript-mode
  (setq typescript-indent-level 2))

;; git
(map! :leader
      "g d" #'magit-diff-buffer-file)
