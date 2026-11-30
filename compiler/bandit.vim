" Vim compiler plugin for bandit.
" Compiler: bandit
" See https://github.com/PyCQA/bandit

if exists('current_compiler')
  finish
endif
let current_compiler = 'bandit'

let s:save_cpo = &cpo
set cpo-=C

let &l:makeprg = 'bandit --quiet --format custom --msg-template "{relpath}:{line}: [{test_id}:{severity}] {msg}" -r .'
let &l:errorformat = '%f:%l: %m,%-G%.%#'

silent CompilerSet makeprg
silent CompilerSet errorformat

let &cpo = s:save_cpo
unlet s:save_cpo

" vim: sw=2 sts=2 et
