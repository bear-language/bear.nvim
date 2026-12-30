if exists("b:current_syntax")
  finish
endif

syntax case match

" ------------------------
" identifiers
" ------------------------
"
" regular, only matches if it starts with lowercase or underscore
syntax match bearIdentifier /\<[a-z_][A-Za-z0-9_]*\>/

" ------------------------
" keywords (from token map)
" ------------------------
syntax keyword bearInclude
      \ import

syntax keyword bearStorageClass
      \ static extern compt hid pub mut export implicit

syntax keyword bearStructure
      \ variant struct union deftype contract

syntax keyword bearStatement
      \ return yield break continue

syntax keyword bearConditional
      \ if else match try or_return

syntax keyword bearRepeat
      \ while for in

syntax keyword bearMacro
      \  alignas maybe_zero_sized

syntax keyword bearKeyword
      \ mod use fn mt dt
      \ requires
      \ has is move as
      \ self Self typeof struct_at
      \ struct_apply_generic params_type_of return_type_of

syntax keyword bearSpecial var 

" ------------------------
" types (primitive)
" ------------------------
syntax keyword bearType
      \ i8 u8 i16 u16 i32 u32 i64 u64 usize isize
      \ char f32 f64 str bool void

" ------------------------
" literals
" ------------------------
"
" boolean + null
syntax keyword bearBoolean true false null

" integer (dec + hex)
syntax match bearNumber /\<0x[0-9A-Fa-f]\+\>/
syntax match bearNumber /\<[0-9]\+\>/

" float
syntax match bearFloat /\<[0-9]\+\.[0-9]\+\([eE][+-]\?[0-9]\+\)\?\>/

" escapes (errors first: later defs win)
syntax match bearEscapeError /\\./ contained
syntax match bearEscapeError /\\0\o\+/ contained
syntax match bearEscapeError /\\x\x*/ contained
syntax match bearEscape /\\[nrtabfv"'\\]/ contained
syntax match bearEscape /\\0\%(0*\%([0-3]\o\o\|\o\{1,2}\)\)\=\o\@!/ contained
syntax match bearEscape /\\x0*\x\{1,2}\x\@!/ contained

" char literal
syntax match bearCharError /'\\[^']\+'/ contains=bearCharEscape
syntax match bearChar /'[^'\\]'/
syntax match bearChar /'\\[0nrtabfv"'\\]'/ contains=bearCharEscape
syntax match bearCharEscape /\\./ contained

" string literal
syntax region bearString start=/"/ skip=/\\\\\|\\"/ end=/"/ end=/$/ contains=bearEscape,bearEscapeError

" ------------------------
" operators
" ------------------------
" 3-char
syntax match bearOperator /<<=\|>>=\|\.\.\.=/

" 2-char
syntax match bearOperator /\.\.\|<<\|>>\|>=\|<=\|==\|!=\|+=\|-=\|*=\|\/=\|%=\|&=\|\^=\|||\|&&/

" 1-char
syntax match bearOperator /\v[+\-*/%=&|!<>^~]/

" inc / dec / ellipsis
syntax match bearOperator /\v\+\+|--|\.\.\./

" highlight => operators since they're more syntactically significant
syntax match bearSpecial /=>/

" highlight builtins as special
syntax match bearSpecial /@same_type\|@type_to_str\|@has_contract\|@static_assert\|@defined\|@all_members_have_contract\|@inferable_as\|@is_struct\|@is_union\|@is_variant\|@is_fn_ptr\|@err\|@warn\|@note\|@help\|@alignof\|@sizeof\|@id\|@type_id\|@members_of\|@statics_of\|@scoped_id\|@todo\|@in_compt\|@ptr_write\|@ptr_read\|@panic\|@debug\|@assert\|@forget\|@forward\|@void\|@is_arr/

" ------------------------
" delims / punc
" ------------------------
syntax match bearDelimiter /[(){}\[\],;:#.]/
syntax match bearDelimiter /->\|::\|\~>/

" ------------------------
" function / type names
" ------------------------

" foo(...
syntax match bearFunction /\<[a-z_][A-Za-z0-9_]*\ze\s*(/

" turbofish: foo::<...> / foo::T
syntax match bearFunction /\<[a-z_][A-Za-z0-9_]*\ze::/

" fn foo / mt foo
syntax match bearFunction /\%(\<\%(fn\|mt\)\s\+\)\@<=[a-z_][A-Za-z0-9_]*/

" highlight as keyword, like typeof
syntax match bearKeyword /decay/

" ------------------------
" special id styles
" ------------------------

" PascalCase: starts with A-Z, followed by any alphanumeric/underscore
syntax match bearPascalType /\<[A-Z][A-Za-z0-9_]*\>/

" CONSTANT_CASE: matches if the whole word is Uppercase/Numbers/Underscore
syntax match bearConstant /\<[A-Z][A-Z0-9_]*\>/


" ------------------------
" todo & fixme 
" ------------------------
syntax keyword bearTodo contained TODO FIXME XXX NOTE

" ------------------------
" comments (ONLY //)
" ------------------------
syntax match bearComment /\/\/.*/ contains=bearTodo,@Spell

" ------------------------
" highlight links
" ------------------------
highlight default link bearInclude     Include
highlight default link bearStorageClass StorageClass
highlight default link bearStructure   Structure
highlight default link bearStatement   Statement
highlight default link bearConditional Conditional
highlight default link bearRepeat      Repeat
highlight default link bearMacro       Macro
highlight default link bearSpecial     Special
highlight default link bearKeyword     Keyword
highlight default link bearType        Type
highlight default link bearTypeDef     Type
highlight default link bearBoolean     Boolean
highlight default link bearConstant    Constant
highlight default link bearPascalType  Type
highlight default link bearScopedIdentifier Identifier
highlight default link bearFunction    Function
highlight default link bearOperator    Operator
highlight default link bearDelimiter   Delimiter
highlight default link bearNumber      Number
highlight default link bearFloat       Float
highlight default link bearString      String
highlight default link bearChar        Character
highlight default link bearCharError   Error
highlight default link bearEscape      SpecialChar
highlight default link bearCharEscape  SpecialChar
highlight default link bearEscapeError Error
highlight default link bearTodo        Todo
highlight default link bearComment     Comment
let b:current_syntax = "bear"
