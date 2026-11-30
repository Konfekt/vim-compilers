" Vim compiler file
" Compiler:     markdownlint-cli2 (Markdown linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "markdownlint-cli2"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'markdownlint_cli2_makeprg', get(g:, 'markdownlint_cli2_makeprg', 'markdownlint-cli2')),
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c\ %t%*[a-z]\ MD%n/%m,
      \%f:%l\ %t%*[a-z]\ MD%n/%m,
      \%f:%l:%c\ MD%n/%m,
      \%f:%l\ MD%n/%m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
