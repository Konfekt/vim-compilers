" Maintainer: Enno Nagel
" Email:      enno.nagel+vim@gmail.com
"
" This is free and unencumbered software released into the public domain.
"
" Anyone is free to copy, modify, publish, use, compile, sell, or
" distribute this software, either in source code form or as a compiled
" binary, for any purpose, commercial or non-commercial, and by any
" means.

if exists("current_compiler") | finish | endif
let current_compiler = "hlint"

let s:cpo_save = &cpo
set cpo&vim

CompilerSet makeprg=hlint
CompilerSet errorformat=
      \%f:%l:%c-%*\\d:\ %t%*\\a:\ %m,
      \%f:%l:%c:\ %t%*\\a:\ %m,
      \%f:(%l\\,%c)-(%*\\d\\,%*\\d):\ %t%*\\a:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
