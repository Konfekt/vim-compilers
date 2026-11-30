" Vim compiler file
" Compiler:     golangci-lint (Go linters runner)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "golangci-lint"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'golangci_lint_makeprg', get(g:, 'golangci_lint_makeprg', 'golangci-lint')) .. ' run --output.text.path=stdout --output.text.colors=false --output.text.print-issued-lines=false --show-stats=false',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:\ %m,
      \%f:%l:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
