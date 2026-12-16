; https://github.com/neovim/neovim/pull/22668
; this might become the default some day, but as of 0.9, it's not
(vim.loader.enable)

(local { : file-exists } (require "stdlib"))
(import-macros { : create-autocmd : get-cursor : in-normal-mode : nmap : set-cursor } "nvim-stdlibm")

; create-autocmd macro needs this :sweat-smile:
(vim.api.nvim_create_augroup "mitchellwrosen" {})

(include "options")
(include "plugins")
(include "mappings")

(vim.cmd.sign "define" "DiagnosticSignError" "text=✗" "texthl=DiagnosticSignError" "linehl=" "numhl=")
(vim.cmd.sign "define" "DiagnosticSignWarn" "text=⚠" "texthl=DiagnosticSignWarn" "linehl=" "numhl=")
(vim.cmd.sign "define" "DiagnosticSignInfo" "text=ℹ" "texthl=DiagnosticSignInfo" "linehl=" "numhl=")
(vim.cmd.sign "define" "DiagnosticSignHint" "text=➤" "texthl=DiagnosticSignHint" "linehl=" "numhl=")

(vim.diagnostic.config
  { :float
      { ; require cursor to be over diagnostic in order to open a float window of it
        :scope "cursor"
        ; remove the default "Diagnostics:" header
        :header ""
      }
    ; only underline errors
    :underline { "severity" vim.diagnostic.severity.ERROR }
    ; the lsp_lines plugin seems to want to configure itself by making up a new `virtual_lines` key in
    ; `vim.diagnostic.config`. seems stupid as hell but here we are.
    :virtual_lines { :only_current_line true }
    ; don't put diagnostics inline, since we use lsp_lines
    :virtual_text false
  }
)

; Restore cursor position on open
; Cribbed from https://github.com/neovim/neovim/issues/16339#issuecomment-1457394370
(create-autocmd
  "BufRead"
  {}
  (fn [opts]
    (create-autocmd
      "BufWinEnter"
      { :buffer opts.buf
        :once true
      }
      (fn []
        (local last_known_pos (vim.api.nvim_buf_get_mark opts.buf "\""))
        (local last_known_line (. last_known_pos 1))
        (when (and (> last_known_line 1) (<= last_known_line (vim.api.nvim_buf_line_count opts.buf)))
          (vim.api.nvim_feedkeys "g`\"" "nx" false)
        )
        nil
      )
    )
    nil
  )
)

; Disallow edits to read-only files
(create-autocmd
  "BufReadPost"
  {}
  (fn []
    (set vim.bo.modifiable (not vim.bo.readonly))
  )
)

; Briefly highlight yanks
(create-autocmd
  "TextYankPost"
  {}
  (fn []
    (vim.highlight.on_yank { :higroup "IncSearch" :timeout 300 })
    nil
  )
)

; on cursor hold or focus gained, read the buffer in case it has been modified externally
(create-autocmd
  [ "CursorHold" "FocusGained" ]
  {}
  (fn []
    (when (= (vim.fn.getcmdwintype) "") (vim.cmd.checktime))
    nil
  )
)

; Strip trailing whitespace and save the buffer after changing it
(create-autocmd
  [ "InsertLeave" "TextChanged" ]
  {}
  (fn []
    (when (and (= vim.o.buftype "") (not= (vim.api.nvim_buf_get_name 0) ""))
      (local view (vim.fn.winsaveview))
      (vim.cmd "keeppatterns silent! %s/\\s\\+$//e")
      (vim.cmd "silent! update")
      (vim.fn.winrestview view)
    )
    nil
  )
)

; try to extract the haskell type signature from the input string, which is assumed to look like:
;
; ```haskell
; runParser :: forall e s a.
; Parsec e s a -> String -> s -> Either (ParseErrorBundle s e) a
; ```
;
; *Defined in ‘Text.Megaparsec’* *(megaparsec-9.3.0)*\
;
;
; * * *
;
; ```haskell
; _ :: Parsec Void Text (Dump, Text)
; -> String
; -> Text
; -> Either (ParseErrorBundle Text Void) (Dump, Text)
; ```
(local extract-haskell-typesig-from-markdown
  (fn [str0]
    (var str str0)
    (var i nil)

    (set i (string.find str "```haskell\n"))
    (when i
      (set str (string.sub str (+ i 11)))
      (set i (string.find str "\n```"))
      (when i
        (set str (string.sub str 1 (- i 1)))
        (set i (string.find str ":: "))
        (when i
          (set str (string.sub str (+ i 3)))
          ; chop off leading forall, if any
          (set i (string.find str "forall"))
          (when (= i 1)
            (set i (string.find str "%.")) ; need to escape '.' in lua pattern
            (when i
              (set str (string.sub str (+ i 2)))
            )
          )
          ; render entire type on one line
          (set str (string.gsub str "\n" " "))
          ; throw away multiplicity markers (well, multiplicity-1)
          (set str (string.gsub str "%%1 %->" "->")) ; need to escape '%' and '-' in lua pattern
          str
        )
      )
    )
  )
)

(local hover-namespace (vim.api.nvim_create_namespace "hover"))
(macro clear-hover-namespace [buf] `(vim.api.nvim_buf_clear_namespace ,buf hover-namespace 0 -1))

(create-autocmd
  "LspAttach"
  {}
  (fn [ { : buf :data { : client_id } } ]
    (local client (vim.lsp.get_client_by_id client_id))

    (vim.cmd "highlight LspReference guifg=NONE guibg=#665c54 guisp=NONE gui=NONE cterm=NONE ctermfg=NONE ctermbg=59")
    (vim.cmd "highlight! link LspReferenceText LspReference")
    (vim.cmd "highlight! link LspReferenceRead LspReference")
    (vim.cmd "highlight! link LspReferenceWrite LspReference")

    (vim.cmd "highlight! link DiagnosticVirtualTextError DiagnosticSignError")
    (vim.cmd "highlight! link DiagnosticVirtualTextInfo DiagnosticSignInfo")
    (vim.cmd "highlight! link DiagnosticVirtualTextWarn DiagnosticSignWarn")

    ; overwrite n/N mappings to go to next/previous highlight, which we also set/clear on cursor move
    ; this makes it convenient to cycle through the occurrences of the thing under the cursor
    ; if we're cycling through a /search, though, make that take priority.
    (fn next-reference-index [ { :row cursor-row :col cursor-col } references]
      (var ref-ix nil)
      (each [ i { :row ref-row :col ref-col } (ipairs references) &until ref-ix ]
        (when (or (> ref-row cursor-row) (and (= ref-row cursor-row) (> ref-col cursor-col)))
          (set ref-ix i)
        )
      )
      (if ref-ix ref-ix 1)
    )
    (when (client:supports_method "textDocument/documentHighlight" buf)
      (nmap
        "n"
        (fn []
          (local references (or vim.b.document-highlights {}))
          (if (and (= vim.v.hlsearch 0) (not (vim.tbl_isempty references)))
            (when (> (length references) 1)
              (local next-ref-ix (next-reference-index (get-cursor) references))
              ; add current cursor position to jumplist before jumping
              (vim.api.nvim_feedkeys "m'" "nx" false)
              ; can't use nvim_buf_set_mark for this purpose yet
              ; https://github.com/neovim/neovim/issues/17861
              ; (vim.api.nvim_buf_set_mark 0 "'" cursor.row cursor.col {})
              (set-cursor (. references next-ref-ix))
              (vim.cmd "silent! normal! zz")
              (set vim.b.moved-to-document-highlight true)
            )
            (vim.cmd "silent! normal! nzz")
          )
        )
      )
      (nmap
        "N"
        (fn []
          (local references (or vim.b.document-highlights {}))
          (if (and (= vim.v.hlsearch 0) (not (vim.tbl_isempty references)))
            (do
              (local num-refs (length references))
              (when (> num-refs 1)
                (local next-ref-ix (next-reference-index (get-cursor) references))
                (local prev-ref-ix
                  (case next-ref-ix
                    1 (- num-refs 1)
                    2 num-refs
                    _ (- next-ref-ix 2)
                  )
                )
                (vim.api.nvim_feedkeys "m'" "nx" false)
                (set-cursor (. references prev-ref-ix))
                (vim.cmd "silent! normal! zz")
                (set vim.b.moved-to-document-highlight true)
              )
            )
            (vim.cmd "silent! normal! Nzz")
          )
        )
      )
    )

    (when (client:supports_method "textDocument/codeAction" buf)
      (nmap "<Space>la" vim.lsp.buf.code_action { :buffer buf :desc "Apply code action" :silent true })
    )
    (when (client:supports_method "textDocument/codeLens" buf)
      ; enable() installs its own decoration-provider refresh; no autocmd needed
      (vim.lsp.codelens.enable true { :bufnr buf })
      (nmap "<Space>ll" vim.lsp.codelens.run { :buffer buf :desc "Run code lens" :silent true })
    )
    (nmap "gd" vim.lsp.buf.definition { :buffer buf :desc "Go to definition" :silent true })
    (nmap "<Space>ld" vim.lsp.buf.definition { :buffer buf :desc "Go to definition" :silent true })
    (when (client:supports_method "textDocument/formatting" buf)
      (nmap "<Space>d" vim.lsp.buf.format { :buffer buf :desc "Format code" :silent true })
      (nmap "<Space>lf" vim.lsp.buf.format { :buffer buf :desc "Format code" :silent true })
    )
    (when (client:supports_method "textDocument/hover" buf)
      (nmap
        "<Enter>"
        (fn []
          (vim.lsp.buf.hover
            { :border "rounded"
              :silent true ; don't notify "No information available" on empty response
            }
          )
        )
        { :buffer buf :silent true }
      )
    )
    (when (client:supports_method "textDocument/prepareCallHierarchy")
      (nmap "<Space>li" vim.lsp.buf.incoming_calls { :buffer buf :desc "Incoming calls" :silent true })
      (nmap "<Space>lo" vim.lsp.buf.outgoing_calls { :buffer buf :desc "Outgoing calls" :silent true })
    )
    (when (client:supports_method "textDocument/references")
      (nmap "<Space>lr" vim.lsp.buf.references { :buffer buf :desc "References" :silent true })
    )
    (when (client:supports_method "textDocument/rename")
      (nmap "<Space>ln" vim.lsp.buf.rename { :buffer buf :desc "Rename" :silent true })
    )
    (when (client:supports_method "textDocument/typeDefinition")
      (nmap "gt" vim.lsp.buf.type_definition { :buffer buf :desc "Go to type" :silent true })
      (nmap "<Space>lt" vim.lsp.buf.type_definition { :buffer buf :desc "Go to type" :silent true })
    )
    (let
      [ prev-diagnostic
          (fn []
            (local num-errors (length (vim.diagnostic.get buf { :severity vim.diagnostic.severity.ERROR })))
            (if (> num-errors 0)
              (vim.diagnostic.jump { :count -1 :float false :severity vim.diagnostic.severity.ERROR })
              (vim.diagnostic.jump { :count -1 :float false })
            )
          )
        next-diagnostic
          (fn []
            (local num-errors (length (vim.diagnostic.get buf { :severity vim.diagnostic.severity.ERROR })))
            (if (> num-errors 0)
              (vim.diagnostic.jump { :count 1 :float false :severity vim.diagnostic.severity.ERROR })
              (vim.diagnostic.jump { :count 1 :float false })
            )
          )
      ]
      ; float=false here means don't call vim.diagnostic.open_float once we land
      (nmap "<Up>" prev-diagnostic { :buffer buf :silent true })
      (nmap "<Down>" next-diagnostic { :buffer buf :silent true })
      (nmap "<S-Tab>" prev-diagnostic { :buffer buf :silent true })
      (nmap "<Tab>" next-diagnostic { :buffer buf :silent true })
    )

    ; temp
    (nmap "<Space>lq" vim.diagnostic.setqflist { :buffer buf :desc "Set QuickFix list" :silent true })

    ; make an autocommand group named e.g. "mitchellwrosenLsp3" for just this buffer, so we can clear it whenever it
    ; gets deleted and re-opend
    (local augroup-name (.. "mitchellwrosenLsp" buf))
    (vim.api.nvim_create_augroup augroup-name {})

    ; the requests we send on cursor move are only interesting until the cursor moves again: a reply that shows up after
    ; that is about somewhere the cursor no longer is, and painting it would be wrong. so those requests go through
    ; this, which makes a pair of functions for one kind of request:
    ;
    ;   send   : send a request, superseding the previous one
    ;   forget : supersede the previous request without sending a new one
    ;
    ; a superseded request is cancelled if it's still in flight, and its reply, if one arrives anyway (the server may
    ; have sent it before it saw the cancellation), is dropped rather than passed to the handler. so is a reply that
    ; arrives after the buffer has gone away.
    (local latest-only-request
      (fn [method handler]
        (var generation 0)
        (var request-id nil)
        (local forget
          (fn []
            (set generation (+ generation 1))
            ; neovim logs an error if asked to cancel a request it has already seen the reply to, so check first
            (when (and request-id (. client.requests request-id))
              (client:cancel_request request-id)
            )
            (set request-id nil)
            nil
          )
        )
        (local send
          (fn [params]
            (forget)
            (local this-generation generation)
            (local (_ this-request-id)
              (client:request
                method
                params
                (fn [err result context config]
                  (when (and (= this-generation generation) (vim.api.nvim_buf_is_loaded buf))
                    (handler err result context config)
                  )
                )
                buf
              )
            )
            (set request-id this-request-id)
            nil
          )
        )
        { : send : forget }
      )
    )

    ; highlight other occurrences of the thing under the cursor
    ; the colors are determined by LspReferenceText, etc. highlight groups
    (local document-highlight-request
      (latest-only-request "textDocument/documentHighlight" (. vim.lsp.handlers "textDocument/documentHighlight"))
    )
    (local highlight-thing-under-cursor
      (do
        (local do-highlight
          (fn [position]
            (vim.lsp.buf.clear_references)
            (set vim.b.document-highlights {})
            (document-highlight-request.send position)
            nil
          )
        )
        (case client.name
          (where (or "haskell" "smolang")) do-highlight
          _ (fn [] nil)
        )
      )
    )
    (local unhighlight-thing-under-cursor
      (do
        (local do-unhighlight
          (fn []
            (vim.lsp.buf.clear_references)
            (set vim.b.document-highlights {})
            (document-highlight-request.forget)
            nil
          )
        )
        (case client.name
          (where (or "haskell" "smolang")) do-unhighlight
          _ (fn [] nil)
        )
      )
    )

    ; show the type under the cursor at the end of the line
    (local hover-request
      (latest-only-request
        "textDocument/hover"
        (fn [err result context _config]
          ; an error tells us nothing new, so leave whatever's there. otherwise, whatever's there is about the wrong
          ; thing now, even if there turns out to be no type sig to replace it with.
          (when (not err)
            (clear-hover-namespace buf)
            (local contents (and result result.contents))
            (when (and (= (type contents) "table") (= (type contents.value) "string"))
              (local line
                (case client.name
                  "haskell"
                    (and (= contents.kind "markdown") (extract-haskell-typesig-from-markdown contents.value))
                  "smolang"
                    (string.gsub (vim.trim contents.value) "[\r\n]+" " ")
                )
              )
              (when (and line (not= line ""))
                (vim.api.nvim_buf_set_extmark
                  buf
                  hover-namespace
                  context.params.position.line
                  0
                  { :virt_text [ [ line "Comment" ] ] :virt_text_pos "eol" }
                )
              )
            )
          )
        )
      )
    )
    (local show-hover-somehow
      (case client.name
        (where (or "haskell" "smolang"))
          (fn [position]
            (hover-request.send position)
            nil
          )
        _ (fn [] nil)
      )
    )
    (local unshow-hover-somehow
      (case client.name
        (where (or "haskell" "smolang"))
          (fn []
            (hover-request.forget)
            (clear-hover-namespace buf)
          )
        _ (fn [] nil)
      )
    )

    (local on-cursor-move
      (fn []
        (local moved-to-document-highlight vim.b.moved-to-document-highlight)
        (set vim.b.moved-to-document-highlight false)
        (when (in-normal-mode)
          (local { : row : col } (get-cursor))
          (local current-line (vim.api.nvim_get_current_line))
          (local current-character (string.sub current-line (+ 1 col) (+ 1 col)))
          (if
            (and (not= current-character "") (not= current-character " "))
            (do
              (local position (vim.lsp.util.make_position_params 0 client.offset_encoding))
              (when
                (not moved-to-document-highlight)
                (highlight-thing-under-cursor position)
              )
              (show-hover-somehow position)
            )
            (do
              (unhighlight-thing-under-cursor)
              (unshow-hover-somehow)
            )
          )
        )
      )
    )

    (vim.api.nvim_create_autocmd
      "CursorMoved"
      { :buffer buf
        :callback on-cursor-move
        :group augroup-name
      }
    )

    ; forward workspace diagnostics the quickfix list
    (vim.api.nvim_create_autocmd
      "DiagnosticChanged"
      { :buffer buf
        :callback
          (fn [ { :data { : diagnostics } } ]
            (vim.fn.setqflist (vim.diagnostic.toqflist diagnostics) "r")
          )
        :group augroup-name
      }
    )

    (set vim.bo.omnifunc "v:lua.vim.lsp.omnifunc")
    nil
  )
)

; record macro with !, replay macro with 9
(create-autocmd
  [ "RecordingLeave" "VimEnter" ]
  {}
  (fn []
    (nmap "!" "qz")
    nil
  )
)
(create-autocmd
  "RecordingEnter"
  {}
  (fn []
    (nmap "!" "q")
    nil
  )
)
(nmap "9" "@z")

; neovim's progress handler seems like a bit of a work-in-progress, and I don't think it's a good idea to just
; overwrite it. it currently appends messages to an internal struct, emits a User LspStatusUpdate autocmd, and you can
; react to this by calling vim.lsp.util.get_client_messages, which returns a list of unseen messages
;
; that's all rather weird, so we just hook in here to do our thing (vim.notify progress updates) before passing along
; to the default handler
(do
  (local default-progress-handler (. vim.lsp.handlers "$/progress"))

  ; notifications : map client-id (map token { id : notification-id, start-ms : number, title : string })
  ;
  ; we track the notification-id for each progress update so we can update notifications in-place
  (var notifications {})

  (fn my-progress-handler [err result context config]
    (local client-id context.client_id)
    (local client (vim.lsp.get_client_by_id client-id))
    (if client
      (do
        (local notify (require "notify"))
        (local token result.token)
        (local value result.value)
        (var start-ms nil)
        (case value.kind
          "begin"
            (do
              ; Ignore annoying "Processing" messages from HLS since they happen far too frequently
              (local should-notify
                (not
                  (and
                    (= client.name "haskell")
                    (= value.title "Processing")
                  )
                )
              )
              (when should-notify
                (set start-ms (vim.loop.now))
                (when (not (. notifications client-id)) (tset notifications client-id {}))
                (local
                  notification-id
                  (notify.notify
                    (..
                      "        | "
                      client.name
                      ":"
                      (if value.title (.. " " value.title) "")
                      (if value.message (.. " " value.message) "")
                    )
                    vim.log.levels.INFO
                    { :render "minimal"
                      :timeout false
                    }
                  )
                )
                (tset notifications client-id token { :id notification-id :start-ms start-ms :title value.title })
              )
            )
          "report"
            (do
              (local notification (?. notifications client-id token))
              (when notification
                (local { :id old-notification-id :title title } notification)
                (local
                  new-notification-id
                  (notify.notify
                    (..
                      "        | "
                      client.name
                      ":"
                      (if title (.. " " title) "")
                      (if value.message (.. " " value.message) "")
                    )
                    vim.log.levels.INFO
                    { :replace old-notification-id })
                )
                (tset notifications client-id token :id new-notification-id)
              )
            )
          "end"
            (do
              (local notification (?. notifications client-id token))
              (when notification
                (local { :id notification-id :start-ms start-ms :title title } notification)
                (local stop-ms (vim.loop.now))
                (notify.notify
                  (..
                    (string.format "%6.2fs" (/ (- stop-ms start-ms) 1000))
                    " | "
                    client.name
                    ":"
                    (if title (.. " " title) "")
                    (if value.message (.. " " value.message) "")
                  )
                  vim.log.levels.INFO
                  { :replace notification-id
                    :timeout (if (< (- stop-ms start-ms) 100) 0 3000)
                  }
                )
                (tset notifications client-id token nil)
              )
            )
        )
      )
      ; TODO
      (print "client died")
    )

    (default-progress-handler err result context config)
  )
  (set (. vim.lsp.handlers "$/progress") my-progress-handler)
)

; default "textDocument/documentHighlight" handler, but also save where each highlight starts in a buffer-local
; variable, as a list of (1,0)-indexed positions like `get-cursor` returns, for n/N to jump between
(set
  (. vim.lsp.handlers "textDocument/documentHighlight")
  (fn [ _ references context _ ]
    (when references
      (local client-id context.client_id)
      (local client (vim.lsp.get_client_by_id client-id))
      (when client
        (local lsp-util (require "vim.lsp.util"))
        ; the buffer the request was about, which isn't necessarily the current buffer anymore
        (local buf context.bufnr)
        (tset
          vim.b
          buf
          :document-highlights
          (icollect [ _ { :range { :start { : line : character } } } (ipairs references) ]
            (do
              ; lsp columns count in the client's offset encoding (utf-16 code units, usually), not bytes
              (local [ text ] (vim.api.nvim_buf_get_lines buf line (+ line 1) false))
              { :row (+ line 1) :col (vim.str_byteindex (or text "") client.offset_encoding character false) }
            )
          )
        )
        (lsp-util.buf_highlight_references buf references client.offset_encoding)
      )
    )
  )
)

; lsp capabilities: defaults plus whatever cmp_nvim_lsp wants to say it can do
; (local lsp-capabilities
;   (do
;     (local cmp-nvim-lsp (require "cmp_nvim_lsp"))
;     (vim.tbl_deep_extend "force" (vim.lsp.protocol.make_client_capabilities) (cmp-nvim-lsp.default_capabilities))
;   )
; )
(local lsp-capabilities (vim.lsp.protocol.make_client_capabilities))

(macro make-on-init [start-ms notification-id name]
  `(fn [_client# _result#]
    (local stop-ms# (vim.loop.now))
    ((. (require "notify") "notify")
      (.. (string.format "%6.2fs" (/ (- stop-ms# ,start-ms) 1000)) " | " ,name ": Initialized")
      vim.log.levels.INFO
      { :replace ,notification-id
        :timeout 3000
      }
    )
  )
)

(macro make-before-init [start-ms notification-id name]
  `(fn [_params# _config#]
    (set ,start-ms (vim.loop.now))
    (set
      ,notification-id
      ((. (require "notify") "notify")
        (.. "        | " ,name ": Initializing")
        vim.log.levels.WARN
        { :render "minimal"
          :timeout false
        }
      )
    )
  )
)

(create-autocmd
  "FileType"
  { :pattern "clojure" }
  (fn []
    ; (vim.lsp.set_log_level "TRACE")
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "clojure")
        :capabilities lsp-capabilities
        :cmd ["clojure-lsp"]
        :name "clojure"
        :on_init (make-on-init start-ms initialize-notification-id "clojure")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "cpp" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "clangd")
        :capabilities lsp-capabilities
        :cmd ["clangd"]
        :name "clangd"
        :on_init (make-on-init start-ms initialize-notification-id "clangd")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "elm" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "elm")
        :capabilities lsp-capabilities
        :cmd ["elm-language-server"]
        :init_options { :elmAnalyseTrigger "change" }
        :name "elm"
        ; https://github.com/elm-tooling/elm-language-server/issues/503
        :on_attach
          (fn [client _buf]
            (when client.config.flags (set client.config.flags.allow_incremental_sync true))
          )
        :on_init (make-on-init start-ms initialize-notification-id "elm")
        :root_dir (vim.loop.cwd)
        :settings {}
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "fennel" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    ; using commit f4298b02be9d3af8d27bba67dc129b9a1014fc55 of https://git.sr.ht/~xerool/fennel-ls
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "fennel")
        :capabilities lsp-capabilities
        :cmd ["fennel-ls"]
        :name "fennel"
        :on_init (make-on-init start-ms initialize-notification-id "fennel")
        :root_dir (vim.loop.cwd)
        :settings {}
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "go" }
  (fn []
    ; (vim.lsp.set_log_level "TRACE")
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "go")
        :capabilities lsp-capabilities
        :cmd ["gopls"]
        :name "go"
        :on_init (make-on-init start-ms initialize-notification-id "go")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

; haskell-project-root walks up from the buffer's directory to the git root, looking for
; "hie.yaml", "cabal.project", "stack.yaml", or "*.cabal", and returns the directory of the
; first match (or nil). we hand this to HLS as its workspace root; without a hie.yaml, HLS's
; implicit project discovery only looks at the root we give it, not upward from the file,
; so rooting at nvim's cwd breaks when the cabal project lives in a subdirectory.
(fn haskell-project-root []
  (let [buf-dir (vim.fn.expand "%:p:h")
        git-root (vim.fs.root buf-dir ".git")
        stop (when git-root (vim.fn.fnamemodify git-root ":h"))
        found (vim.fs.find
                (fn [name _]
                  (or (= name "hie.yaml")
                      (= name "cabal.project")
                      (= name "stack.yaml")
                      (not= nil (string.match name "%.cabal$"))))
                {:upward true :path buf-dir :limit 1 :stop stop})]
    (when (> (# found) 0) (vim.fs.dirname (. found 1)))))

(create-autocmd
  "FileType"
  { :pattern "haskell" }
  (fn []
    (local root (haskell-project-root))
    (when root
      ; (vim.lsp.set_log_level "TRACE")
      (var initialize-notification-id nil)
      (var start-ms nil)
      (vim.lsp.start
        { :before_init (make-before-init start-ms initialize-notification-id "haskell")
          :capabilities lsp-capabilities
          :cmd ["haskell-language-server-wrapper" "--lsp"]
          ; :cmd ["haskell-language-server-wrapper" "--lsp" "--debug" "--logfile" "/home/mitchell/hls.txt"]
          :cmd_cwd root
          :name "haskell"
          :on_init (make-on-init start-ms initialize-notification-id "haskell")
          :root_dir root
          :settings
            { :haskell
                { :checkProject false ; Don't typecheck the whole project on initial load
                  :formattingProvider (if (= (vim.fn.filereadable (.. root "/fourmolu.yaml")) 1) "fourmolu" "ormolu")
                  :plugin
                    { :hlint { :globalOn false }
                      :retrie { :globalOn false }
                      :stan { :globalOn false } ; FUCK stan. all my homies HATE stan
                    }
                }
            }
        }
      )
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "javascript" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "javascript")
        :capabilities lsp-capabilities
        :cmd ["vtsls" "--stdio"]
        :name "javascript"
        :on_init (make-on-init start-ms initialize-notification-id "javascript")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "python" }
  (fn []
    (when (= (vim.fn.executable "pyls") 1)
      (var initialize-notification-id nil)
      (var start-ms nil)
      (vim.lsp.start
        { :before_init (make-before-init start-ms initialize-notification-id "python")
          :capabilities lsp-capabilities
          :cmd [ "pyls" ]
          :name "python"
          :on_init (make-on-init start-ms initialize-notification-id "python")
          :root_dir (vim.loop.cwd)
          :settings {}
        }
      )
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "rust" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "rust")
        :capabilities lsp-capabilities
        :cmd ["rust-analyzer"]
        :name "rust"
        :on_init (make-on-init start-ms initialize-notification-id "rust")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "smol" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "smolang")
        :capabilities lsp-capabilities
        :cmd ["smolang" "lsp"]
        :name "smolang"
        :on_init (make-on-init start-ms initialize-notification-id "smolang")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

(create-autocmd
  "FileType"
  { :pattern "typescript" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "typescript")
        :capabilities lsp-capabilities
        :cmd ["vtsls" "--stdio"]
        :name "typescript"
        :on_init (make-on-init start-ms initialize-notification-id "typescript")
        :root_dir (vim.loop.cwd)
      }
    )
    nil
  )
)

; (create-autocmd
;   "FileType"
;   { :pattern "unison" }
;   (fn []
;     (var initialize-notification-id nil)
;     (var start-ms nil)
;     (vim.lsp.start
;       { :before_init (make-before-init start-ms initialize-notification-id "unison")
;         :capabilities lsp-capabilities
;         :cmd ["nc" "localhost" "5757"]
;         :name "unison"
;         :on_init (make-on-init start-ms initialize-notification-id "unison")
;         :root_dir (vim.loop.cwd)
;       }
;     )
;     nil
;   )
; )

(create-autocmd
  "FileType"
  { :pattern "zig" }
  (fn []
    (var initialize-notification-id nil)
    (var start-ms nil)
    (vim.lsp.start
      { :before_init (make-before-init start-ms initialize-notification-id "zig")
        :capabilities lsp-capabilities
        :cmd [ "zls" ]
        :name "zig"
        :on_init (make-on-init start-ms initialize-notification-id "zig")
        :root_dir (vim.loop.cwd)
        :settings {}
      }
    )
    nil
  )
)

(create-autocmd
  "TermOpen"
  {}
  (fn []
    ; Esc to get into normal mode from a terminal
    (vim.keymap.set "t" "<Esc>" "<C-\\><C-n>" { :buffer true })
    ; Even in normal mode, send Ctrl+c to the terminal
    (nmap "<C-c>" "i<C-c>" { :buffer true })

    ; Start in insert mode
    (vim.cmd.startinsert)

    nil
  )
)

; restore Session.vim it it exists and and no args were provided to vim
; resources to look at later and make this better:
;   https://vim.fandom.com/wiki/Go_away_and_come_back
;   https://stackoverflow.com/questions/9281438/syntax-highlighting-doesnt-work-after-restore-a-previous-vim-session
;   https://github.com/Shatur/neovim-session-manager/blob/master/lua/session_manager/utils.lua
(create-autocmd
  "VimEnter"
  { :nested true ; fire more autocomands triggered by loading the session, like BufEnter etc
  }
  (fn []
    (when
      (and
        (= (vim.fn.argc) 0)
        (file-exists "Session.vim")
      )
      (vim.cmd { :cmd "source" :args [ "Session.vim" ] :mods { :silent true } })
    )
    nil
  )
)
