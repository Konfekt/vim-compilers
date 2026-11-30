" Vim compiler plugin for hadolint.
" https://github.com/hadolint/hadolint
" Compiler:	hadolint
" Maintainer:	Peter Benjamin
" Last Change: 2023-08-14T14:51:13-07:00

if exists('current_compiler')
  finish
endif
let current_compiler = 'hadolint'

let s:save_cpo = &cpo
set cpo-=C

let &l:makeprg = 'hadolint --no-color %'

setlocal errorformat=%f:%l\ %*[A-Z]%n\ %t%*[a-z]:\ %m

silent CompilerSet makeprg
silent CompilerSet errorformat

let &cpo = s:save_cpo
unlet s:save_cpo

" vim: sw=2 sts=2 et
