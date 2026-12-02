" Settings for smolang buffers: comments are `//` lines, so commenting a line out (`gc` in vim-commentary or neovim)
" writes `// `, and formatting a comment (`gq`) keeps the `//` on each line.
if exists("b:did_ftplugin")
  finish
endif
let b:did_ftplugin = 1

setlocal commentstring=//\ %s
setlocal comments=://
let b:undo_ftplugin = "setlocal commentstring< comments<"
