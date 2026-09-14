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

(setq! package-native-compile t)
(setq! native-comp-jit-compilation nil)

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

(setq-default explicit-shell-file-name "/opt/homebrew/bin/fish")
(setenv "SSH_AUTH_SOCK" (expand-file-name "~/.ssh/proton-pass-agent.sock"))
(window-divider-mode 1)

;; modeline
(setq doom-modeline-height 30)
(setq doom-modeline-icon t)
(setq doom-modeline-major-mode-icon t)
(setq doom-modeline-lsp-icon t)
(setq doom-modeline-major-mode-color-icon t)
(setq doom-modeline-buffer-file-name-style 'auto)

;; ui
(setq-default line-spacing .2)
(after! lsp-mode
  (setq lsp-enable-file-watchers nil)

  ;; (dolist (dir '("[/\\\\]\\.data\\'"
  ;;                "[/\\\\]target\\'"
  ;;                "[/\\\\]\\.git\\'"
  ;;                "[/\\\\]node_modules\\'"
  ;;                "[/\\\\]dist\\'"
  ;;                "[/\\\\]\\.terraform\\'"
  ;;                "[/\\\\]__pycache__\\'"
  ;;                "[/\\\\]site-packages\\'"
  ;;                "[/\\\\][^/\\\\]+\\.dist-info\\'"
  ;;                "[/\\\\]\\.?venv\\'"
  ;;                "[/\\\\]\\.\\(ruff\\|mypy\\|pytest\\|ast-grep\\)_cache\\'"
  ;;                ;; nobita2-core builds Lambda bundles into tf/modules/*/workspace
  ;;                "[/\\\\]tf[/\\\\]modules[/\\\\][^/\\\\]+[/\\\\]workspace\\'"))
  ;;   (add-to-list 'lsp-file-watch-ignored-directories dir))

  (setq lsp-headerline-breadcrumb-enable t)
  (setq lsp-headerline-breadcrumb-icons-enable nil))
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
(setq +workspaces-on-switch-project-behavior t)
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

;; sidebars: toggleable between a stacked right layout and a bottom layout
;; split into left (ghostel) / right (agent-shell)

(defconst my/ghostel-popup-regexp "^\\*\\(?:ghostel\\|doom:ghostel-popup\\)")

(defun my/agent-shell-popup-p (buf _action)
  (eq (buffer-local-value 'major-mode (get-buffer buf))
      'agent-shell-mode))

(defun my/sidebar-buffer-p (buf)
  "Is BUF one of our ghostel/agent-shell sidebar buffers?"
  (let ((name (if (bufferp buf) (buffer-name buf) buf)))
    (or (string-match-p my/ghostel-popup-regexp name)
        (eq (buffer-local-value 'major-mode (get-buffer name)) 'agent-shell-mode))))

(defvar my/sidebar-layout 'right
  "Current sidebar layout: `right' (stacked) or `bottom' (split left/right).")

(defun my/apply-sidebar-popup-rules (layout)
  (setq display-buffer-alist
        (cl-remove-if
         (lambda (entry)
           (let ((pred (car entry)))
             (or (equal pred my/ghostel-popup-regexp)
                 (eq pred #'my/agent-shell-popup-p))))
         display-buffer-alist))
  (pcase layout
    ('right
     (set-popup-rule! my/ghostel-popup-regexp
       :side 'right :size 85 :slot 0 :vslot 0
       :select t :quit nil :ttl nil :modeline t)
     (set-popup-rule! #'my/agent-shell-popup-p
       :side 'right :size 85 :slot 1 :vslot 0
       :select t :quit nil :ttl nil :modeline t))
    ('bottom
     (set-popup-rule! my/ghostel-popup-regexp
       :side 'bottom :height 0.35 :width 0.5 :slot 1 :vslot 100
       :select t :quit nil :ttl nil :modeline t)
     (set-popup-rule! #'my/agent-shell-popup-p
       :side 'bottom :height 0.35 :width 0.5 :slot 2 :vslot 100
       :select t :quit nil :ttl nil :modeline t))))

(after! ghostel (my/apply-sidebar-popup-rules my/sidebar-layout))
(after! agent-shell (my/apply-sidebar-popup-rules my/sidebar-layout))

(defun my/toggle-sidebar-layout ()
  (interactive)
  (let* ((new-layout (if (eq my/sidebar-layout 'right) 'bottom 'right))
         (open-buffers (cl-remove-if-not #'my/sidebar-buffer-p (buffer-list))))
    (dolist (buf open-buffers)
      (when-let* ((win (get-buffer-window buf 0)))
        (delete-window win)))
    (my/apply-sidebar-popup-rules new-layout)
    (setq my/sidebar-layout new-layout)
    (dolist (buf open-buffers)
      (display-buffer buf))
    (message "Sidebar layout: %s" new-layout)))

(map! :leader "o l" #'my/toggle-sidebar-layout)

(defun my/ghostel-buffer-name (&optional index)
  (format "*doom:ghostel-popup%s:%s<%s>*"
          (if index (format "-%d" index) "")
          (or (doom-project-name)
              (file-name-nondirectory (directory-file-name default-directory)))
          (if (bound-and-true-p persp-mode)
              (safe-persp-name (get-current-persp))
            "main")))

(defun my/ghostel-new ()
  (interactive)
  (require 'ghostel)
  (let* ((default-directory (or (doom-project-root) default-directory))
         (ghostel-buffer-name
          (cl-loop for i from 1
                   for name = (my/ghostel-buffer-name (unless (= i 1) i))
                   unless (get-buffer name) return name))
         (ghostel-buffer-name-function nil))
    (with-current-buffer (ghostel)
      (setq-local ghostel-buffer-name-function nil)
      (current-buffer))))

(after! ghostel
  (map! :map ghostel-mode-map
        :i "<M-backspace>" (lambda () (interactive) (ghostel-send-key "backspace" "alt"))
        :i "M-DEL"         (lambda () (interactive) (ghostel-send-key "backspace" "alt"))))

(map! :leader "o T"   #'my/ghostel-new)

(defun my/agent-shell-project-buffer ()
  (when (and (featurep 'agent-shell)
             (fboundp 'agent-shell-project-buffers))
    (car (agent-shell-project-buffers))))

(defun my/open-sidebars ()
  (interactive)
  (+treemacs/toggle)
  (my/ghostel-new)
  (when-let* ((buf (my/agent-shell-project-buffer)))
    (display-buffer buf)))

(map! :leader "o w" #'my/open-sidebars)

(defun my/set-window-width (window width)
  (when (window-live-p window)
    (let ((delta (- width (window-width window))))
      (unless (zerop delta)
        (window-resize window delta t)))))

(defun my/reset-sidebar-width ()
  (interactive)
  (if-let* ((win (car (cl-remove-if-not
                       (lambda (w)
                         (string-match-p "^\\*\\(?:ghostel\\|doom:ghostel-popup\\|agent-shell\\)"
                                         (buffer-name (window-buffer w))))
                       (window-list)))))
      (my/set-window-width win 85)
    (message "no window to resize")))

(map! :leader "o =" #'my/reset-sidebar-width)

;; setup copilot
(use-package! copilot
  :hook (prog-mode . copilot-mode)
  :bind (:map copilot-completion-map
              ("C-f" . 'copilot-accept-completion))
  :config
  (setq copilot-indent-offset-warning-disable t))

(add-hook 'prog-mode-hook 'copilot-mode)

(after! copilot-nes
  (let ((accept `(menu-item "" copilot-nes-accept
                  :filter ,(lambda (cmd)
                             (when copilot-nes--edit cmd)))))
    (define-key copilot-nes-mode-map (kbd "C-f") accept)
    (define-key copilot-nes-mode-map (kbd "TAB") nil)
    (define-key copilot-nes-mode-map [tab] nil)))

;; setup agent-shell
(use-package! agent-shell
  :custom
  (agent-shell-session-strategy 'prompt)

  :config
  (setq agent-shell-anthropic-claude-environment
        (agent-shell-make-environment-variables :inherit-env t))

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

(after! lsp-mode
  (let ((go-bin (expand-file-name "~/go/bin")))
    (add-to-list 'exec-path go-bin)
    (setenv "PATH" (concat go-bin ":" (getenv "PATH")))))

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

;; Go html/template files
(add-to-list 'auto-mode-alist '("\\.tmpl\\'" . web-mode))
(add-to-list 'auto-mode-alist '("\\.gotmpl\\'" . web-mode))

(after! web-mode
  (setq web-mode-engines-alist
        '(("django" . "/templates/.*\\.html\\'")
          ("go"     . "\\.tmpl\\'")
          ("go"     . "\\.gotmpl\\'"))))

(dolist (hook '(go-mode-hook go-ts-mode-hook))
  (add-hook hook (lambda () (setq tab-width 4))))

(after! lsp-mode
  (add-to-list 'lsp-language-id-configuration '("\\.tmpl\\'" . "html"))
  (add-to-list 'lsp-language-id-configuration '("\\.gotmpl\\'" . "html")))

(after! apheleia
  (setf (alist-get 'gotmplfmt apheleia-formatters)
        '("gotmplfmt"))

  (defun my/go-template-file-p ()
    (and buffer-file-name
         (string-match-p "\\.\\(go\\)?tmpl\\'" buffer-file-name)))

  (defun my/use-gotmplfmt-for-go-templates ()
    (when (my/go-template-file-p)
      (setq-local +format-with-lsp nil)
      (setq-local +format-with 'gotmplfmt)))

  (defun my/apheleia-get-formatters-for-go-templates (orig-fn &optional interactive)
    (if (my/go-template-file-p)
        '(gotmplfmt)
      (funcall orig-fn interactive)))

  (add-hook 'web-mode-hook #'my/use-gotmplfmt-for-go-templates 90)
  (add-hook 'hack-local-variables-hook #'my/use-gotmplfmt-for-go-templates)
  (advice-remove 'apheleia--get-formatters #'my/apheleia-get-formatters-for-go-templates)
  (advice-add 'apheleia--get-formatters :around #'my/apheleia-get-formatters-for-go-templates))
