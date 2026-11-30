" Vim compiler file
" Compiler:     typos (spell checker for source code)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "typos"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'typos_makeprg', get(g:, 'typos_makeprg', 'typos')) .. ' --format=brief --color=never',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:\ %t%*[a-z]:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
