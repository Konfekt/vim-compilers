" Vim compiler file
" Compiler:     CSpell (spell checker for code and prose)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "cspell"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'cspell_makeprg', get(g:, 'cspell_makeprg', 'cspell')) .. ' lint --no-progress --no-summary --no-color',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c\ -\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
