" From https://github.com/AndrewRadev/Vimfiles/blob/053f1cd90f74df1ad875e7622734444bdcde3d65/compiler/markdownlint.vim

if exists("current_compiler") | finish | endif
let current_compiler = "markdownlint"

let s:cpo_save = &cpo
set cpo&vim

let s:config = (empty($XDG_CONFIG_HOME) ? $HOME . '/.config' : $XDG_CONFIG_HOME) . '/markdownlint'
exe 'CompilerSet makeprg=' .. escape('markdownlint' ..
      \ (filereadable(s:config) ? ' --config ' .. shellescape(s:config) : ''), ' \|"')
CompilerSet errorformat=
      \%f:%l:%c\ %t%*[a-z]\ MD%n/%m,%f:%l\ %t%*[a-z]\ MD%n/%m,
      \%f:%l:%c\ MD%n/%m,%f:%l\ MD%n/%m,
      \%-G%.%#

let &cpo = s:cpo_save
unlet s:cpo_save
