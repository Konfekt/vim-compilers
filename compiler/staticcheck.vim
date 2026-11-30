" Vim compiler file
" Compiler:     staticcheck (Go linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "staticcheck"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'staticcheck_makeprg', get(g:, 'staticcheck_makeprg', 'staticcheck')) .. ' -f text',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
