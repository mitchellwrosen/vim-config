" Vim syntax file for smolang. It follows REFERENCE.md's lexical structure: text is cut into words at whitespace and at
" the characters that are tokens of their own, `( ) { } [ ] , ; : . @ ~ \ " #`, and a word is never split. In the
" patterns below, `[] \t(){}[,;:.@~\\"#]` is a character that ends a word, `[^] \t(){}[,;:.@~\\"#]` one of a word, and
" `([A-Za-z_]|[^\x00-\x7f])` the first of a name (Unicode's XID_Start or `_`, here every character beyond ASCII).
if exists("b:current_syntax")
  finish
endif

" A reserved word is one only as a whole word, and a word can have operator characters in it (`set-x`, `empty?`,
" `u8/to-i64`), so to the keywords below those are word characters too: `set` in `set-x` is not the keyword.
syntax iskeyword @,48-57,_,192-255,33,36-38,42,43,45,47,60-63,94,124

syntax keyword smolKeyword set mut if else switch for along loop when where type comptype data context known fn provider with in
syntax keyword smolBoolean true false
syntax keyword smolType i64 i8 i16 i32 i128 f32 f64 u8 u16 u32 u64 u128 str bool unit

" A word that starts with an operator character is an operator (`+`, `<=`, `+wrap`, `->`, `|>`); one that starts like a
" name is a name, whatever operator characters are in it. It is defined before the numbers, because -5 is a number and
" the later definition wins where both match.
syntax match smolOperator /\v(^|[] \t(){}[,;:.@~\\"#])@<=[-+*/%<>=!&|^?$][^] \t(){}[,;:.@~\\"#]*/

" `:` is a token of its own (in `(:` and `:)` around a tuple too), and so is `=` when it is a whole word: `==` and `<=`
" are operators.
syntax match smolPunct /:/
syntax match smolPunct /\v(^|[] \t(){}[,;:.@~\\"#])@<=\=([] \t(){}[,;:.@~\\"#]|$)@=/

" `~` names what a pattern matches (`s ~ Busy _`), `\` starts a lambda (`\i = ...`), and `..<` and `..=` go between the
" bounds of a range (`0 ..< n`, `0 ..= n`), `..` after the start of one with no end (`0 ..`). Each is a token wherever
" it is, so `0..<n` is three.
syntax match smolOperator /\v\~|\\|\.\.[=<]?/

" `@` is a token of its own, before the types supplied to a generic name (`id @{T = i64}`).
syntax match smolAt /@/

" An exit's name: a `#` and the name right after it, in its declaration, at every jump and in an `along`'s head
" (`#found`).
syntax match smolExit /\v#[^] \t(){}[,;:.@~\\"#]+/

" A `.` that does not directly follow a value (a word, `)`, `]` or a string literal), with a name right after it, is a
" case of a variant, one token (`.Empty`, `f .Empty`); after a value it takes an element or a field (`p.x`). A `/` inside
" a name separates namespaces: each part before one is a namespace (`Shape/Circle`, `Log/write`), and the last part is
" what is in it. That part is defined before the namespaces, which win where both match, in a name with two `/`.
syntax match smolCase /\v(^|[ \t({}[,;:@~\\])@<=\.([A-Za-z_]|[^\x00-\x7f])[^] \t(){}[,;:.@~\\"#]*/
syntax match smolCase /\v(\/)@<=([A-Za-z_]|[^\x00-\x7f])[^] \t(){}[,;:.@~\\"#/]*/
syntax match smolQualifier /\v(^|[] \t(){}[,;:.@~\\"#/])@<=([A-Za-z_]|[^\x00-\x7f])[^] \t(){}[,;:.@~\\"#/]*\ze\/([A-Za-z_]|[^\x00-\x7f])/
syntax match smolPath /\v([^] \t(){}[,;:.@~\\"#/])@<=\/\ze([A-Za-z_]|[^\x00-\x7f])/

" A name declared on a line of its own (`name : ...`): a signature, a case that writes its signature, after the `|`
" that starts its line (`| Width : Key i64`), a context's operation. It is defined after the namespaces, so a name
" declared in one (`Option/map : ...`) shows whole. An exit's signature (`#go : ...`) is left to the exit.
syntax match smolDeclaration /\v(^\s*(\|\s+)?)@<=[^] \t(){}[,;:.@~\\"#]+\ze\s+:(\s|$)/

" `_` ignores a parameter, a value, or a part of a pattern.
syntax match smolWildcard /\v(^|[] \t(){}[,;:.@~\\"#])@<=_([] \t(){}[,;:.@~\\"#]|$)@=/

" Integers, with an optional minus that belongs to the literal and an optional type after the digits (`5u8`, `-1i64`),
" and tuple indexes (`p.0`). And floating-point literals
" (`1.5`, `2e-3`, `1.0e9`), where digits after a `.` that takes an element are an index and never a fraction, but after
" `..<` or `..=` they are a bound of a range, which can be one (`0..<1.5`). An `_` may stand between two digits (`1_000`).
" An integer's digits may be hexadecimal after `0x` and binary after `0b` (`0xFF`, `-0x80i8`, `0b1010_0101`). A
" floating-point literal may have its type after it (`1.5f32`).
syntax match smolNumber /\v(^|[] \t(){}[,;:.@~\\"#]|\.\.[=<])@<=-?\d+(_\d+)*(i64|i8|i16|i32|i128|u8|u16|u32|u64|u128)?([] \t(){}[,;:.@~\\"#]|$)@=/
syntax match smolNumber /\v(^|[] \t(){}[,;:.@~\\"#]|\.\.[=<])@<=-?(0x\x+(_\x+)*|0b[01]+(_[01]+)*)(i64|i8|i16|i32|i128|u8|u16|u32|u64|u128)?([] \t(){}[,;:.@~\\"#]|$)@=/
syntax match smolNumber /\v(^|[] \t(){}[,;:@~\\"#]|\.\.|\.\.[=<])@<=-?\d+(_\d+)*(\.\d+(_\d+)*([eE][-+]?\d+(_\d+)*)?|[eE][-+]?\d+(_\d+)*)(f32|f64)?([] \t(){}[,;:.@~\\"#]|$)@=/

" A comment is a line of its own, `//` and the rest of the line. `//` after code on its line is an error in the language, so
" it shows as one. Both are defined after the operators, which would otherwise take `//` as one.
syntax keyword smolTodo contained TODO FIXME XXX
syntax match smolComment /\v^\s*\/\/.*$/ contains=smolTodo
syntax match smolCommentError /\v(\S.*)@<=\/\/.*$/

" A string literal, on one line: from a `"` to the next one that is not escaped. What is inside is not code, so a `//`
" in it is not a comment, as it is not in the language. Its escapes are `\n`, `\t`, `\r`, `\\`, `\"` and `\u{...}` with
" one to six hexadecimal digits, and a backslash before anything else is an error, and shows as one (the escapes are
" defined after it, so they win). A literal that its line ends in is an error too; it is defined before the literal,
" which wins where both match.
syntax match smolStringError /\v"([^"\\]|\\.)*\\?$/
syntax region smolString start=/"/ skip=/\\./ end=/"/ oneline contains=smolEscapeError,smolEscape
syntax match smolEscapeError /\\./ contained
syntax match smolEscape /\v\\[ntr\\"]/ contained
syntax match smolEscape /\v\\u\{\x{1,6}\}/ contained

" A character literal, on one line: a `'`, one character or one escape, and a `'`, then an integer type's word or
" nothing. Its escapes are a string literal's, with `\'` in place of `\"`. Anything else between two `'`s is not marked.
syntax match smolCharacter /\v'([^'\\]|\\[ntr\\']|\\u\{\x{1,6}\})'(i64|i8|i16|i32|i128|u8|u16|u32|u64|u128)?/ contains=smolCharacterEscape
syntax match smolCharacterEscape /\v\\[ntr\\']/ contained
syntax match smolCharacterEscape /\v\\u\{\x{1,6}\}/ contained

highlight default link smolKeyword Keyword
highlight default link smolBoolean Boolean
highlight default link smolType Type
highlight default link smolOperator Operator
highlight default link smolPunct Delimiter
highlight default link smolExit Label
highlight default link smolAt Special
highlight default link smolDeclaration Function
highlight default link smolQualifier Type
highlight default link smolPath Operator
highlight default link smolCase Constant
highlight default link smolWildcard Special
highlight default link smolNumber Number
highlight default link smolString String
highlight default link smolEscape SpecialChar
highlight default link smolCharacter Character
highlight default link smolCharacterEscape SpecialChar
highlight default link smolEscapeError Error
highlight default link smolStringError Error
highlight default link smolComment Comment
highlight default link smolTodo Todo
highlight default link smolCommentError Error

let b:current_syntax = "smol"
