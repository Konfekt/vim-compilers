" Vim compiler file
" Compiler:     selene (Lua linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "selene"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'selene_makeprg', get(g:, 'selene_makeprg', 'selene')) .. ' --display-style=quiet --no-summary',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:\ %t%*[a-z]%m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
