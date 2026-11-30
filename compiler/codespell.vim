" Vim compiler file
" Compiler:     codespell (spell checker for source code)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "codespell"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'codespell_makeprg', get(g:, 'codespell_makeprg', 'codespell')),
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
