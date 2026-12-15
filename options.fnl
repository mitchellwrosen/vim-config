(set vim.o.autowriteall true)
; this would be nice, but unsuccessful search prompts to press enter
; https://github.com/neovim/neovim/issues/20380
; (set vim.o.cmdheight 0) ; don't waste a line on command
(set vim.o.expandtab true) ; convert tabs to spaces
(set vim.o.grepprg "rg --vimgrep") ; use rg to grep
(set vim.o.hidden true) ; don't abandon out-of-sight buffers
(set vim.o.ignorecase true) ; case-insensitive searching
(set vim.o.inccommand "split") ; show live command substitutions
(set vim.o.joinspaces false) ; insert one space after ., ?, ! chars when joining
(set vim.o.lazyredraw true) ; don't draw during e.g. applying a macro
(set vim.o.modeline false) ; disable modelines
(set vim.o.mouse "") ; disable mouse
(set vim.o.report 0) ; always repeat the number of lines changed
(set vim.o.scrolloff 15) ; start scrolling before the cursor reaches the edge
(set vim.o.shiftround true) ; shift to multiple of shiftwidth
(set vim.o.shiftwidth 2)
(set vim.o.shortmess "filnxtToOFIc")
; this is enabled by default, but:
;   - I don't really want to see the character preview (e.g. 'cw' does not need to briefly show 'c')
;   - I have the visual selection size duplicated in lualine
(set vim.o.showcmd false)
(set vim.o.showmode false) ; don't show mode, since statusline handles that
(set vim.o.showtabline 2) ; always show the tabline
(set vim.o.sidescrolloff 16) ; start scrolling before the cursor reaches the edge
(set vim.o.smartcase true) ; don't ignore case if search contains uppercase char
(set vim.o.smartindent true) ; smart autoindenting when starting a new line
(set vim.o.softtabstop 2)
(set vim.o.startofline false) ; don't jump cursor to start of line when moving
(set vim.o.synmaxcol 300) ; dont bother syntax-highlighting past this column
(set vim.o.termguicolors true)
(set vim.o.textwidth 0) ; don't automatically insert newlines into comments
(set vim.o.timeoutlen 1000) ; only wait this many ms for key sequence to complete
(set vim.o.title true) ; put filename in window title
(set vim.o.undofile true) ; persist undo history across buffer exits
(set vim.o.updatetime 300) ; fire CursorHold after this many ms (default 4000ms)
(set vim.o.wildmenu true) ; complete commands with a little menu
(set vim.o.wildmode "full") ; first tab completes the first match, later tabs cycle
(set vim.o.wrap false) ; don't wrap long lines
; Use OSC 52 over SSH, and also whenever there's no display server for a native
; clipboard tool to talk to (e.g. a remote shell that doesn't set SSH_*).
(when (or vim.env.SSH_CONNECTION
          vim.env.SSH_TTY
          (and (not vim.env.DISPLAY)
               (not vim.env.WAYLAND_DISPLAY)
               (= 0 (vim.fn.executable "pbcopy"))))
  (local osc52 (require "vim.ui.clipboard.osc52"))
  (local copied {"+" [] "*" []})
  (fn copy [register]
    (local osc52-copy (osc52.copy register))
    (fn [lines regtype]
      (tset copied register [lines regtype])
      (osc52-copy lines regtype)))
  (fn paste [register]
    (fn [] (. copied register)))
  (set vim.g.clipboard
       {:name "OSC 52"
        :copy {"+" (copy "+")
               "*" (copy "*")}
        ; OSC 52 clipboard reads are not widely supported. Return our last
        ; copy so unnamed-register pastes still work without querying the terminal.
        :paste {"+" (paste "+")
                "*" (paste "*")}}))
(set vim.opt.clipboard [ "unnamed" "unnamedplus" ]) ; yank also copies to both clipboards
(set vim.opt.completeopt [ "menuone" "noinsert" "noselect" ]) ; sane completion behavior...
(set vim.opt.listchars { :nbsp "+" :tab "> " :trail "·"}) ; trailing whitespace markers
(set vim.wo.colorcolumn "121")
(set vim.wo.cursorline true) ; higlight the current line
(set vim.wo.foldenable false) ; never fold
(set vim.wo.list true) ; show trailing whitespace, tabs, etc.
(set vim.wo.number true) ; show line number gutter
(set vim.wo.signcolumn "yes") ; always draw signcolumn because it's jarring when it appears otherwise

; don't persist macros across file close/open
(vim.opt.shada:remove "!")
