" Vim compiler file
" Compiler:     ansible-lint (Ansible linter)
" Maintainer:   @konfekt

if exists("current_compiler") | finish | endif
let current_compiler = "ansible-lint"

let s:cpo_save = &cpo
set cpo&vim

exe 'CompilerSet makeprg=' .. escape(
        \ get(b:, 'ansible_lint_makeprg', get(g:, 'ansible_lint_makeprg', 'ansible-lint')) .. ' --format=pep8 --nocolor',
        \ ' \|"')
CompilerSet errorformat=
      \%-G%.%#.py:%*\\d:\ %*\\a:\ %.%#,
      \%f:%l:%c:\ %m,
      \%f:%l:\ %m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
