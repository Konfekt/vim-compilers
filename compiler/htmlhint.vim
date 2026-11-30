" Vim compiler file
" Compiler:     HTMLHint (HTML linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "htmlhint"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'htmlhint_makeprg', get(g:, 'htmlhint_makeprg', 'htmlhint')) .. ' --format=unix --nocolor',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
