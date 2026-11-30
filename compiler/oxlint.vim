" Vim compiler file
" Compiler:     oxlint (JavaScript/TypeScript linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "oxlint"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'oxlint_makeprg', get(g:, 'oxlint_makeprg', 'oxlint')) .. ' --format=unix',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
