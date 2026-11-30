" Vim compiler file
" Compiler: pulp (PureScript)

if exists("current_compiler") | finish | endif
let current_compiler = "pulp"

let s:cpo_save = &cpo
set cpo&vim

CompilerSet makeprg=pulp
CompilerSet errorformat=
      \%EError\ found:,%EError\ %*\\d\ of\ %*\\d:,
      \%WWarning\ found:,%WWarning\ %*\\d\ of\ %*\\d:,
      \%-Cin\ module\ %.%#,
      \%Cat\ %f:%l:%c\ -\ %.%#,
      \%-ZSee\ %.%#,
      \%-C,
      \%C%m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
