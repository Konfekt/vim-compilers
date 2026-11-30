" Vim compiler file
" Compiler:     cfn-lint (AWS CloudFormation linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "cfn-lint"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'cfn_lint_makeprg', get(g:, 'cfn_lint_makeprg', 'cfn-lint')) .. ' --format=parseable',
        \ ' \|"')
CompilerSet errorformat=
      \%f:%l:%c:%*\\d:%*\\d:%t%n:%m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
