" Settings for smolang buffers that belong to this configuration. `ftplugin/smol.vim` is a copy of the smolang
" repository's file and is overwritten whole when it is copied again, so nothing of mine can live there.

" `smartindent` moves a line that starts with `#` to the first column, as for a C preprocessor directive, and `#` starts
" a smolang exit's name. Typing a throwaway character first keeps the rest of `smartindent`, such as the dedent at `}`.
inoremap <buffer> # X<C-H>#
let b:undo_ftplugin = (exists("b:undo_ftplugin") ? b:undo_ftplugin . " | " : "") . "silent! iunmap <buffer> #"
