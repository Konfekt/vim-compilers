" Vim compiler file
" Compiler:     Vulture (dead Python code finder)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "vulture"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'vulture_makeprg', get(g:, 'vulture_makeprg', 'vulture')),
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
