" Run with: nvim --headless -u NONE -S test/key-syntax.vim
syntax on
source syntax/toml.vim
call setline(1, [
      \ 'physical.color = "orange"',
      \ 'site."google.com" = true',
      \ '"a.b".c = 1',
      \ "'dog'.'tater.man' = 1",
      \ 'fruit = { "a.b".c = 1 }',
      \ '"a\"b".c = "value"',
      \ '  "quoted key"  .  bare = false # comment',
      \ '"single" = "a.b = value"',
      \ 'a.b.c = 1',
      \ '[table."a.b"]',
      \ "[[array.'a.b']]",
      \ ])
function! Check(line, col, group) abort
  call assert_equal(a:group, synIDattr(synID(a:line, a:col, 1), 'name'))
endfunction
call Check(1, 1, 'tomlKey')
call Check(1, 9, 'tomlDotInKey')
call Check(1, 18, 'tomlString')
call Check(2, 1, 'tomlKey')
call Check(2, 5, 'tomlDotInKey')
call Check(2, 6, 'tomlKeyDq')
call Check(2, 13, 'tomlKeyDq')
call Check(3, 1, 'tomlKeyDq')
call Check(3, 6, 'tomlDotInKey')
call Check(3, 7, 'tomlKey')
call Check(4, 6, 'tomlDotInKey')
call Check(4, 7, 'tomlKeySq')
call Check(5, 11, 'tomlKeyDq')
call Check(5, 16, 'tomlDotInKey')
call Check(6, 3, 'tomlEscape')
call Check(6, 7, 'tomlDotInKey')
call Check(6, 12, 'tomlString')
call Check(7, 3, 'tomlKeyDq')
call Check(7, 17, 'tomlDotInKey')
call Check(7, 20, 'tomlKey')
call Check(7, 27, 'tomlBoolean')
call Check(7, 33, 'tomlComment')
call Check(8, 1, 'tomlKeyDq')
call Check(8, 12, 'tomlString')
call Check(9, 2, 'tomlDotInKey')
call Check(9, 4, 'tomlDotInKey')
call Check(10, 1, 'tomlTable')
call Check(10, 7, 'tomlDotInKey')
call Check(10, 10, 'tomlKeyDq')
call Check(11, 1, 'tomlTableArray')
call Check(11, 8, 'tomlDotInKey')
call Check(11, 11, 'tomlKeySq')
if !empty(v:errors)
  for e in v:errors | echomsg e | endfor
  cquit 1
endif
qa!
