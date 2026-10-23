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

(defun my/catppuccin-set-flavor (flavor cursor-color)
  (setq catppuccin-flavor flavor)
  (catppuccin-reload)
  (setq evil-normal-state-cursor `(box ,cursor-color)
        evil-insert-state-cursor `(bar ,cursor-color)
        evil-visual-state-cursor `(hollow ,cursor-color))
  (set-cursor-color cursor-color))

(use-package! auto-dark
  :defer t
  :init
  (setq auto-dark-allow-osascript t)
  ;; Deferred until the theme is loaded, so the first flavor switch can reload it.
  (add-hook 'doom-after-init-hook #'auto-dark-mode)
  :config
  (setq auto-dark-themes '((catppuccin) (catppuccin)))
  (add-hook! 'auto-dark-dark-mode-hook
    (defun my/catppuccin-dark-h () (my/catppuccin-set-flavor 'mocha "#cdd6f4")))
  (add-hook! 'auto-dark-light-mode-hook
    (defun my/catppuccin-light-h () (my/catppuccin-set-flavor 'latte "#4c4f69"))))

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

(let ((go-bin (expand-file-name "~/go/bin")))
  (add-to-list 'exec-path go-bin)
  (unless (member go-bin (split-string (getenv "PATH") path-separator))
    (setenv "PATH" (concat go-bin path-separator (getenv "PATH")))))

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
  (require 'lsp-eslint)
  (setq lsp-enable-snippet nil)
  (setq lsp-enable-file-watchers nil)
  (setq lsp-headerline-breadcrumb-enable t)
  (setq lsp-headerline-breadcrumb-icons-enable nil)
  (setq lsp-completion-filter-on-incomplete nil)
  (setq lsp-eslint-run "onSave")
  (add-to-list 'lsp-language-id-configuration '("\\.tmpl\\'" . "html"))
  (add-to-list 'lsp-language-id-configuration '("\\.gotmpl\\'" . "html")))

;; show documentation on hover
(after! lsp-ui
  (setq lsp-ui-doc-enable t)
  (setq lsp-ui-doc-show-with-cursor t)
  (setq lsp-ui-doc-position 'at-point)
  (setq lsp-ui-doc-delay 0.5))

;; project behavior
(setq +workspaces-on-switch-project-behavior t)
(after! projectile
  (setq projectile-enable-caching nil)
  (setq projectile-sort-order 'recently-active))
(after! treemacs
  (treemacs-project-follow-mode 1)
  (define-key treemacs-mode-map [mouse-1] #'treemacs-single-click-expand-action))
(after! orderless
  (setq orderless-smart-case nil)
  (add-to-list 'completion-styles 'substring t))
(after! ws-butler
  (setq ws-butler-keep-whitespace-before-point nil))

(defconst my/ghostel-popup-regexp "^\\*\\(?:ghostel\\|doom:ghostel-popup\\)")
(defconst my/agent-shell-condition '(derived-mode . agent-shell-mode))
(defconst my/sidebar-width 85)

(defun my/sidebar-buffer-p (buf)
  (buffer-match-p `(or ,my/ghostel-popup-regexp ,my/agent-shell-condition) buf))

(defvar my/sidebar-layout 'right
  "Current sidebar layout: `right' (stacked) or `bottom' (split left/right).")

(defadvice! my/popup-preserve-slots-a (state)
  :override #'+popup-alist-from-window-state
  (let ((params (alist-get 'parameters state)))
    `((side          . ,(alist-get 'window-side params))
      (slot          . ,(alist-get 'window-slot params))
      (vslot         . ,(alist-get 'window-vslot params))
      (window-width  . ,(alist-get 'total-width state))
      (window-height . ,(alist-get 'total-height state))
      (window-parameters ,@params))))

(defun my/apply-sidebar-popup-rules (layout)
  (setq +popup--display-buffer-alist
        (cl-remove-if (lambda (entry)
                        (member (car entry)
                                (list my/ghostel-popup-regexp my/agent-shell-condition)))
                      +popup--display-buffer-alist))
  (when (bound-and-true-p +popup-mode)
    (setq display-buffer-alist +popup--display-buffer-alist))
  (pcase layout
    ('right
     (set-popup-rule! my/ghostel-popup-regexp
       :side 'right :size my/sidebar-width :slot 0 :vslot 0
       :select t :quit nil :ttl nil :modeline t)
     (set-popup-rule! my/agent-shell-condition
       :side 'right :size my/sidebar-width :slot 1 :vslot 0
       :select t :quit nil :ttl nil :modeline t))
    ('bottom
     (set-popup-rule! my/ghostel-popup-regexp
       :side 'bottom :height 0.35 :width 0.5 :slot 1 :vslot 100
       :select t :quit nil :ttl nil :modeline t)
     (set-popup-rule! my/agent-shell-condition
       :side 'bottom :height 0.35 :width 0.5 :slot 2 :vslot 100
       :select t :quit nil :ttl nil :modeline t))))

(after! agent-shell (my/apply-sidebar-popup-rules my/sidebar-layout))

(defun my/toggle-sidebar-layout ()
  (interactive)
  (let* ((new-layout (if (eq my/sidebar-layout 'right) 'bottom 'right))
         (open-buffers (cl-remove-if-not #'my/sidebar-buffer-p
                                         (mapcar #'window-buffer (window-list)))))
    (dolist (buf open-buffers)
      (when-let* ((win (get-buffer-window buf)))
        (delete-window win)))
    (my/apply-sidebar-popup-rules new-layout)
    (setq my/sidebar-layout new-layout)
    (dolist (buf open-buffers)
      (display-buffer buf))
    (message "Sidebar layout: %s" new-layout)))

(map! :leader "o L" #'my/toggle-sidebar-layout)

(defun my/ghostel-buffer-suffix ()
  (format "%s<%s>"
          (or (doom-project-name)
              (file-name-nondirectory (directory-file-name default-directory)))
          (if (bound-and-true-p persp-mode)
              (safe-persp-name (get-current-persp))
            "main")))

(defun my/ghostel-buffer-name (&optional index)
  (format "*doom:ghostel-popup%s:%s*"
          (if index (format "-%d" index) "")
          (my/ghostel-buffer-suffix)))

(defun my/ghostel-project-buffers ()
  (let ((re (format "\\`\\*doom:ghostel-popup\\(?:-[0-9]+\\)?:%s\\*\\'"
                    (regexp-quote (my/ghostel-buffer-suffix)))))
    (cl-remove-if-not (lambda (buf) (string-match-p re (buffer-name buf)))
                      (buffer-list))))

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
  (setq ghostel-enable-osc52 t)
  (my/apply-sidebar-popup-rules my/sidebar-layout)
  (map! :map ghostel-mode-map
        :i "<M-backspace>" (lambda () (interactive) (ghostel-send-key "backspace" "alt"))
        :i "M-DEL"         (lambda () (interactive) (ghostel-send-key "backspace" "alt"))))

(after! evil-ghostel
  (setq evil-ghostel-escape 'evil)
  (map! :map evil-ghostel-mode-map
        "C-c <escape>" (lambda () (interactive) (ghostel-send-key "escape"))
        :i "S-<return>" (lambda () (interactive) (ghostel-send-key "return" "shift"))))

(defvar-local my/ghostel-scroll-pixels 0)

(defadvice! my/ghostel-scroll-by-pixels-a (fn event button)
  :around #'ghostel--forward-scroll-event
  (let ((lines (nth 3 event))
        (pixels (cdr-safe (nth 4 event))))
    (if (not (and (numberp pixels)
                  ghostel--term
                  (ghostel--terminal-input-mode-p)
                  (cl-some (lambda (mode) (ghostel--mode-enabled ghostel--term mode))
                           '(1000 1002 1003))))
        (funcall fn event button)
      (let* ((step (frame-char-height))
             (total (+ my/ghostel-scroll-pixels (abs pixels)))
             (clicks (max lines (floor total step))))
        (setq my/ghostel-scroll-pixels (max 0 (- total (* clicks step))))
        (dotimes (_ clicks)
          (funcall fn event button))
        t))))

(map! :leader "o T"   #'my/ghostel-new)

(defun my/agent-shell-project-buffer ()
  (when (and (featurep 'agent-shell)
             (fboundp 'agent-shell-project-buffers))
    (car (agent-shell-project-buffers))))

(defun my/open-sidebars ()
  (interactive)
  (require 'treemacs)
  (let ((ghostel-bufs (my/ghostel-project-buffers))
        (agent-buf (my/agent-shell-project-buffer)))
    (unless (eq (treemacs-current-visibility) 'visible)
      (save-selected-window (+treemacs/toggle)))
    (cond ((null ghostel-bufs)
           (save-selected-window (my/ghostel-new)))
          ((not (cl-some #'get-buffer-window ghostel-bufs))
           (save-selected-window (display-buffer (car ghostel-bufs)))))
    (when (and agent-buf (not (get-buffer-window agent-buf)))
      (save-selected-window (display-buffer agent-buf)))))

(map! :leader "o w" #'my/open-sidebars)

(defun my/reset-sidebar-width ()
  (interactive)
  (let* ((wins (cl-remove-if-not
                (lambda (w) (my/sidebar-buffer-p (window-buffer w)))
                (window-list)))
         (win (car wins))
         (delta (pcase my/sidebar-layout
                  ('right (when win (- my/sidebar-width (window-width win))))
                  ('bottom (when (cdr wins)
                             (- (/ (+ (window-total-width win)
                                      (window-total-width (cadr wins)))
                                   2)
                                (window-total-width win)))))))
    (cond ((not delta) (message "no window to resize"))
          ((not (zerop delta)) (window-resize win delta t)))))

(map! :leader "o =" #'my/reset-sidebar-width)

;; setup copilot
(use-package! copilot
  :hook (prog-mode . copilot-mode)
  :bind (:map copilot-completion-map
              ("C-f" . 'copilot-accept-completion))
  :config
  (setq copilot-indent-offset-warning-disable t))

(after! copilot-nes
  (let ((accept `(menu-item "" copilot-nes-accept
                  :filter ,(lambda (cmd)
                             (when copilot-nes--edit cmd)))))
    (define-key copilot-nes-mode-map (kbd "C-f") accept)
    (define-key copilot-nes-mode-map (kbd "TAB") nil)
    (define-key copilot-nes-mode-map [tab] nil))

  ;; Upstream only checks the response against the version at request time,
  ;; so a reply that arrives after further edits gets applied at stale positions.
  (defadvice! my/copilot-nes-drop-stale-response-a (fn response uri version)
    :around #'copilot-nes--handle-response
    (when (= version copilot--doc-version)
      (funcall fn response uri version))))

;; setup agent-shell
(use-package! agent-shell
  :custom
  (agent-shell-session-strategy 'prompt)
  (agent-shell-opencode-default-model-id "mapi-openweight/zai.glm-5.3")

  :config
  (setq agent-shell-anthropic-claude-environment
        (agent-shell-make-environment-variables :inherit-env t))

  (evil-define-key 'insert agent-shell-mode-map (kbd "RET") #'newline)
  (evil-define-key 'normal agent-shell-mode-map (kbd "RET") #'comint-send-input)

  (evil-define-key 'insert agent-shell-mode-map (kbd "<up>") nil)
  (evil-define-key 'insert agent-shell-mode-map (kbd "<down>") nil)

  (add-hook! 'diff-mode-hook
    (defun my/agent-shell-diff-emacs-state-h ()
      (when (string-match-p "\\*agent-shell-diff\\*" (buffer-name))
        (evil-emacs-state)))))

;; python config
(after! python
  (define-key python-base-mode-map (kbd "<tab>") 'python-indent-shift-right)
  (define-key python-base-mode-map (kbd "<backtab>") 'python-indent-shift-left))
(setq lsp-disabled-clients '(basedpyright pylsp))

(setq completion-ignore-case t)
(setq read-buffer-completion-ignore-case t)
(setq read-file-name-completion-ignore-case t)

;; vue config
(after! lsp-volar
  ;; Workaround for an lsp-mode bug: `lsp-volar--tsserver-request-handler'
  ;; forwards the volar server's proxied tsserver requests to the first `ts-ls'
  ;; workspace in the session. With multiple projects open that is usually
  ;; another project's tsserver, which has never seen the requested .vue file
  ;; and answers with "No Project." errors. Route each request to the ts-ls
  ;; workspace of the project its file belongs to instead.
  (defun lsp-volar--tsserver-request-handler (volar-workspace params)
    (-let [[[id command payload]] params]
      (let* ((file (cond
                    ((and (vectorp payload) (> (length payload) 0)
                          (stringp (aref payload 0)))
                     (aref payload 0))
                    ((listp payload) (lsp-get payload :file))))
             (ts-ls-workspace (or (and file
                                       (lsp-find-workspace lsp-volar-typescript-server-id file))
                                  (when-let* ((root (lsp--workspace-root volar-workspace)))
                                    (lsp-find-workspace lsp-volar-typescript-server-id root)))))
        (if ts-ls-workspace
            (with-lsp-workspace ts-ls-workspace
              (lsp-request-async
               "workspace/executeCommand"
               (list :command "typescript.tsserverRequest"
                     :arguments (vector command payload))
               (lambda (response)
                 (let ((body (lsp-get response :body)))
                   (lsp-volar--send-notify volar-workspace "tsserver/response"
                                           (vector (vector id body)))))
               :error-handler
               (lambda (error-response)
                 (lsp--warn "tsserver/request async error: %S" error-response))))
          (lsp--error "[lsp-volar] Could not found `%s' lsp client, lsp-volar would not work without it"
                      lsp-volar-typescript-server-id))))))

(setq-default tab-width 2)
(setq-hook! '(go-mode-hook go-ts-mode-hook) tab-width 4)
(setq-hook! 'go-ts-mode-hook go-ts-mode-indent-offset 4)

;; Go html/template files
(add-to-list 'auto-mode-alist '("\\.tmpl\\'" . web-mode))
(add-to-list 'auto-mode-alist '("\\.gotmpl\\'" . web-mode))

(after! web-mode
  (setq web-mode-code-indent-offset 2
        web-mode-css-indent-offset 2
        web-mode-markup-indent-offset 2
        web-mode-script-padding 0
        web-mode-style-padding 0)
  (setq web-mode-engines-alist
        '(("django" . "/templates/.*\\.html\\'")
          ("go"     . "\\.tmpl\\'")
          ("go"     . "\\.gotmpl\\'"))))

(after! js
  (setq js-indent-level 2))

(after! typescript-ts-mode
  (setq typescript-ts-mode-indent-offset 2))

;; git
(map! :leader
      "g d" #'magit-diff-buffer-file)

;; formatting
(defconst my/eslint-flat-config-files
  '("eslint.config.js" "eslint.config.mjs" "eslint.config.cjs"
    "eslint.config.ts" "eslint.config.mts" "eslint.config.cts"))

(defconst my/prettier-config-files
  '(".prettierrc" ".prettierrc.json" ".prettierrc.json5"
    ".prettierrc.yml" ".prettierrc.yaml" ".prettierrc.toml"
    ".prettierrc.js" ".prettierrc.mjs" ".prettierrc.cjs"
    ".prettierrc.ts" ".prettierrc.mts" ".prettierrc.cts"
    "prettier.config.js" "prettier.config.mjs" "prettier.config.cjs"
    "prettier.config.ts" "prettier.config.mts" "prettier.config.cts"))

(defun my/config-dir-p (dir names)
  (cl-some (lambda (name) (file-exists-p (expand-file-name name dir))) names))

(defun my/eslint-project-dir (file)
  (when file
    (locate-dominating-file
     file (lambda (dir) (my/config-dir-p dir my/eslint-flat-config-files)))))

(defun my/prettier-config-dir-p (dir)
  (or (my/config-dir-p dir my/prettier-config-files)
      (let ((pkg (expand-file-name "package.json" dir)))
        (and (file-readable-p pkg)
             (with-temp-buffer
               (insert-file-contents pkg)
               (ignore-errors
                 (and (alist-get 'prettier (json-parse-buffer :object-type 'alist)) t)))))))

(defun my/prettier-project-p (file)
  "Is FILE governed by a Prettier config inside its own repository?"
  (when-let* ((dir (locate-dominating-file file #'my/prettier-config-dir-p))
              (root (or (locate-dominating-file file ".git") dir)))
    (string-prefix-p (expand-file-name root) (expand-file-name dir))))

(defun my/eslint-executable (dir)
  "Return the eslint binary governing DIR, preferring the project's own."
  (or (when-let* ((bin-dir (locate-dominating-file
                            (file-name-as-directory dir)
                            (lambda (d)
                              (file-executable-p
                               (expand-file-name "node_modules/.bin/eslint" d))))))
        (expand-file-name "node_modules/.bin/eslint" bin-dir))
      (executable-find "eslint")))

(defun my/apheleia-eslint--finish (proc output errors scratch callback)
  (let ((status (process-exit-status proc))
        (text (with-current-buffer output (buffer-string))))
    (if (> status 1)
        (funcall callback (cons 'error (string-trim
                                        (concat (with-current-buffer errors (buffer-string))
                                                text))))
      (condition-case err
          (let ((fixed (alist-get 'output
                                  (car (json-parse-string text
                                                          :object-type 'alist
                                                          :array-type 'list)))))
            (when fixed
              (with-current-buffer scratch
                (erase-buffer)
                (insert fixed)))
            (funcall callback nil))
        (error (funcall callback (cons 'error (error-message-string err))))))))

(cl-defun my/apheleia-format-with-eslint (&key buffer scratch callback &allow-other-keys)
  (let* ((file (buffer-file-name (or (buffer-base-buffer buffer) buffer)))
         (dir (my/eslint-project-dir file))
         (eslint (and dir (my/eslint-executable dir))))
    (if (not eslint)
        (funcall callback (cons 'error (format "No eslint found for %s" file)))
      (let* ((output (generate-new-buffer " *apheleia-eslint-output*"))
             (errors (generate-new-buffer " *apheleia-eslint-errors*"))
             (default-directory dir)
             (proc (make-process
                    :name "apheleia-eslint"
                    :buffer output
                    :stderr errors
                    :noquery t
                    :connection-type 'pipe
                    :command (list eslint "--stdin" "--stdin-filename" file
                                   "--fix-dry-run" "--no-warn-ignored"
                                   "--format" "json")
                    :sentinel
                    (lambda (proc _event)
                      (unless (process-live-p proc)
                        (unwind-protect
                            (my/apheleia-eslint--finish proc output errors scratch callback)
                          (kill-buffer output)
                          (kill-buffer errors)))))))
        (let ((stderr-proc (get-buffer-process errors)))
          (set-process-sentinel stderr-proc #'ignore)
          (set-process-query-on-exit-flag stderr-proc nil))
        (process-send-string proc (with-current-buffer scratch (buffer-string)))
        (process-send-eof proc)))))

(defun my/choose-apheleia-formatter ()
  "Pick a formatter apheleia's own mode-alist would get wrong.
Projects with a Prettier config keep Prettier, since their ESLint config
almost always disables formatting rules."
  (when (and (bound-and-true-p apheleia-mode) buffer-file-name)
    (cond ((string-match-p "\\.\\(?:go\\)?tmpl\\'" buffer-file-name)
           (setq-local +format-with 'gotmplfmt))
          ((and (string-match-p "\\.\\(?:[cm]?[jt]sx?\\|vue\\)\\'" buffer-file-name)
                (my/eslint-project-dir buffer-file-name)
                (not (my/prettier-project-p buffer-file-name)))
           (setq-local +format-with 'eslint)))))

(after! apheleia-formatters
  (setf (alist-get 'eslint apheleia-formatters) #'my/apheleia-format-with-eslint
        (alist-get 'gotmplfmt apheleia-formatters) '("gotmplfmt")
        (alist-get 'python-mode apheleia-mode-alist) 'ruff
        (alist-get 'python-ts-mode apheleia-mode-alist) 'ruff
        (alist-get 'terraform-mode apheleia-mode-alist) 'terraform))

(setq +format-on-save-disabled-modes
      (delq 'sql-mode +format-on-save-disabled-modes))

(add-hook 'apheleia-mode-hook #'my/choose-apheleia-formatter)
