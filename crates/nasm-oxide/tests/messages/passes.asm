; options: -w+all -w-error
; Nothing here is an error, so all passes run.
[bits 32] garbage
[pragma]
[pragma output nosuch]
[pragma asm foo]
[pragma foo bar]
[sectalign __?ilog2w?__(9) - 2]
[sectalign 'a' == 'a']
[sectalign 'abcdefghi' && 1]
[sectalign 1 << (0x1ffffffffffffffff & 1)]
[extern a]
[extern a]
[extern b]
[global g]
[static s]
[warning -directive-garbage-eol]
[bits 16] garbage
[warning push]
[warning +all]
[bits 16] garbage
[warning pop]
[bits 16] garbage
