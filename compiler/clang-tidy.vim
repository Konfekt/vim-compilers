if exists('current_compiler')
	finish
endif
let current_compiler = 'clang-tidy'

let s:cpo_save = &cpo
set cpo-=C

CompilerSet makeprg=clang-tidy\ -quiet
CompilerSet errorformat=%f:%l:%c:\ fatal\ %trror:\ %m,%f:%l:%c:\ %trror:\ %m,%f:%l:%c:\ %tarning:\ %m,%f:%l:%c:\ %tote:\ %m,%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
