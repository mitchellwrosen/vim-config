" Settings for smolang buffers: comments are `//` lines, so commenting a line out (`gc` in vim-commentary or neovim)
" writes `// `, and formatting a comment (`gq`) keeps the `//` on each line.
if exists("b:did_ftplugin")
  finish
endif
let b:did_ftplugin = 1

setlocal commentstring=//\ %s
setlocal comments=://
" `smartindent` moves a line that starts with `#` to the first column, as for a C preprocessor directive, and `#` starts
" a smolang exit's name. Typing a throwaway character first keeps the rest of `smartindent`, such as the dedent at `}`.
inoremap <buffer> # X<C-H>#
let b:undo_ftplugin = "setlocal commentstring< comments< | iunmap <buffer> #"
