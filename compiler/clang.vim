" vim compiler file
" Compiler:     LLVM clang
" Maintainer:   Joe Nelson <joe@begriffs.com>
" Last Change:  2019 Jun 29

" allow user plugin to override, can remove this
" guard if installing to personal runtime directory
if exists("current_compiler")
	finish
endif
let current_compiler = "clang"

let s:cpo_save = &cpo
set cpo&vim

" formatting variations documented at
" https://clang.llvm.org/docs/UsersManual.html#formatting-of-diagnostics
"
" It should be possible to make this work for the combination of
" -fno-show-column and -fcaret-diagnostics as well with multiline
" and %p, but I was too lazy to figure it out.
"
" The %D and %X patterns are not clang per se. They capture the directory
" change messages from (GNU) 'make -w'. I needed this for building a project
" which used recursive Makefiles.

silent CompilerSet errorformat=
	\%f:%l:%c:\ fatal\ %trror:\ %m,
	\%f:%l:%c:{%.%#}:\ %t%*[a-z]:\ %m,
	\%f:%l:%c:\ %t%*[a-z]:\ %m,
	\%f(%l\\,%c)%\\s%#:\ %t%*[a-z]:\ %m,
	\%f\ +%l:%c:\ %t%*[a-z]:\ %m,
	\%f:%l:\ %t%*[a-z]:\ %m,
	\%D%*\\a[%*\\d]:\ Entering\ directory\ %*[`']%f',
	\%D%*\\a:\ Entering\ directory\ %*[`']%f',
	\%X%*\\a[%*\\d]:\ Leaving\ directory\ %*[`']%f',
	\%X%*\\a:\ Leaving\ directory\ %*[`']%f',
	\%DMaking\ %*\\a\ in\ %f

silent CompilerSet makeprg=make

let &cpo = s:cpo_save
unlet s:cpo_save
