;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear 
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear all
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear define
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear def
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear smacro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear defalias
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear alias
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear salias
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear alldef
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear alldefine
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear mmacro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ctx
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context all
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context define
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ctx macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ctx defalias
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context alldefine
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear global
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context global all
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ctx global define
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ctx nothing global macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear nothing
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear none
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ignore
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear nothing all
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear none define
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear x
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear ALL
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear Define, Macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear define,,macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context, define, global, macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear all 5
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear 5
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear define x
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%idefine B 2
%defalias c a
%macro m 0
mm
%endmacro
%push k
%define $x 7
%defalias $y a
%macro $n 0
nn
%endmacro
%clear context define global defalias macro
a b c %$x %$y
m
%$n
%ifdef a
d1
%endif
%ifdefalias c
d2
%endif
%ifmacro m 0
d3
%endif
%ifctx k
d4
%endif
;;;; -E -w+all
%define a 1
%defalias b a
%aliases no
b
%define b 2
a b
;;;; -f bin -w+all
%aliases no
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases false
b
%define b 2
a b
;;;; -f bin -w+all
%aliases false
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases off
b
%define b 2
a b
;;;; -f bin -w+all
%aliases off
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases NO
b
%define b 2
a b
;;;; -f bin -w+all
%aliases NO
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases yes
b
%define b 2
a b
;;;; -f bin -w+all
%aliases yes
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases true
b
%define b 2
a b
;;;; -f bin -w+all
%aliases true
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases on
b
%define b 2
a b
;;;; -f bin -w+all
%aliases on
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases ON
b
%define b 2
a b
;;;; -f bin -w+all
%aliases ON
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 0
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 0
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 1
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 1
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 5-5
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 5-5
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 5 5
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 5 5
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases x
b
%define b 2
a b
;;;; -f bin -w+all
%aliases x
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases $
b
%define b 2
a b
;;;; -f bin -w+all
%aliases $
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases a
b
%define b 2
a b
;;;; -f bin -w+all
%aliases a
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 1/0
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 1/0
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases (2
b
%define b 2
a b
;;;; -f bin -w+all
%aliases (2
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases 0 x
b
%define b 2
a b
;;;; -f bin -w+all
%aliases 0 x
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases "a"
b
%define b 2
a b
;;;; -f bin -w+all
%aliases "a"
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases __?LINE?__
b
%define b 2
a b
;;;; -f bin -w+all
%aliases __?LINE?__
x: nop
;;;; -E -w+all
%define a 1
%defalias b a
%aliases -1
b
%define b 2
a b
;;;; -f bin -w+all
%aliases -1
x: nop
;;;; -E -w+all
%line 5
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5
foo bar baz
;;;; -f bin -w+all
# 5
foo bar baz
;;;; -E -w+all
%line 5+1
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+1
foo bar baz
;;;; -f bin -w+all
# 5+1
foo bar baz
;;;; -E -w+all
%line 5+0 x.asm
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+0 x.asm
foo bar baz
;;;; -f bin -w+all
# 5+0 x.asm
foo bar baz
;;;; -E -w+all
%line 5+2 'x y.asm'
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+2 'x y.asm'
foo bar baz
;;;; -f bin -w+all
# 5+2 'x y.asm'
foo bar baz
;;;; -E -w+all
%line 5 "x.asm"
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5 "x.asm"
foo bar baz
;;;; -f bin -w+all
# 5 "x.asm"
foo bar baz
;;;; -E -w+all
%line 5+1 `x\n.asm`
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+1 `x\n.asm`
foo bar baz
;;;; -f bin -w+all
# 5+1 `x\n.asm`
foo bar baz
;;;; -E -w+all
%line 5-1
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5-1
foo bar baz
;;;; -f bin -w+all
# 5-1
foo bar baz
;;;; -E -w+all
%line x
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line x
foo bar baz
;;;; -f bin -w+all
# x
foo bar baz
;;;; -E -w+all
%line 5+
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+
foo bar baz
;;;; -f bin -w+all
# 5+
foo bar baz
;;;; -E -w+all
%line 5 5
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5 5
foo bar baz
;;;; -f bin -w+all
# 5 5
foo bar baz
;;;; -E -w+all
%line 5+1+1
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+1+1
foo bar baz
;;;; -f bin -w+all
# 5+1+1
foo bar baz
;;;; -E -w+all
%line 
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 
foo bar baz
;;;; -f bin -w+all
# 
foo bar baz
;;;; -E -w+all
%line -5
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line -5
foo bar baz
;;;; -f bin -w+all
# -5
foo bar baz
;;;; -E -w+all
%line 0
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 0
foo bar baz
;;;; -f bin -w+all
# 0
foo bar baz
;;;; -E -w+all
%line 5+3 x.asm trailing
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+3 x.asm trailing
foo bar baz
;;;; -f bin -w+all
# 5+3 x.asm trailing
foo bar baz
;;;; -E -w+all
%line 5+1   
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5+1   
foo bar baz
;;;; -f bin -w+all
# 5+1   
foo bar baz
;;;; -E -w+all
%line 5 `a\0b`
%error a
nop
%warning b
__?LINE?__ __?FILE?__
;;;; -f bin -w+all
#line 5 `a\0b`
foo bar baz
;;;; -f bin -w+all
# 5 `a\0b`
foo bar baz
;;;; -f bin -w+all
%define q "from macro"
%error a
nop
;;;; -f bin -w+all
%define q "from macro"
%error "a"
nop
;;;; -f bin -w+all
%define q "from macro"
%error 'a b' c
nop
;;;; -f bin -w+all
%define q "from macro"
%error "a" "b"
nop
;;;; -f bin -w+all
%define q "from macro"
%error `a\n`
nop
;;;; -f bin -w+all
%define q "from macro"
%error 
nop
;;;; -f bin -w+all
%define q "from macro"
%error   "x"  
nop
;;;; -f bin -w+all
%define q "from macro"
%error q
nop
;;;; -f bin -w+all
%define q "from macro"
%error "q" ;c
nop
;;;; -f bin -w+all
%define q "from macro"
%error %[q]
nop
;;;; -f bin -w+all
%define q "from macro"
%warning a
nop
;;;; -f bin -w+all
%define q "from macro"
%warning "a"
nop
;;;; -f bin -w+all
%define q "from macro"
%warning 'a b' c
nop
;;;; -f bin -w+all
%define q "from macro"
%warning "a" "b"
nop
;;;; -f bin -w+all
%define q "from macro"
%warning `a\n`
nop
;;;; -f bin -w+all
%define q "from macro"
%warning 
nop
;;;; -f bin -w+all
%define q "from macro"
%warning   "x"  
nop
;;;; -f bin -w+all
%define q "from macro"
%warning q
nop
;;;; -f bin -w+all
%define q "from macro"
%warning "q" ;c
nop
;;;; -f bin -w+all
%define q "from macro"
%warning %[q]
nop
;;;; -f bin -w+all
%define q "from macro"
%note a
nop
;;;; -f bin -w+all
%define q "from macro"
%note "a"
nop
;;;; -f bin -w+all
%define q "from macro"
%note 'a b' c
nop
;;;; -f bin -w+all
%define q "from macro"
%note "a" "b"
nop
;;;; -f bin -w+all
%define q "from macro"
%note `a\n`
nop
;;;; -f bin -w+all
%define q "from macro"
%note 
nop
;;;; -f bin -w+all
%define q "from macro"
%note   "x"  
nop
;;;; -f bin -w+all
%define q "from macro"
%note q
nop
;;;; -f bin -w+all
%define q "from macro"
%note "q" ;c
nop
;;;; -f bin -w+all
%define q "from macro"
%note %[q]
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal a
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal "a"
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal 'a b' c
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal "a" "b"
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal `a\n`
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal 
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal   "x"  
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal q
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal "q" ;c
nop
;;;; -f bin -w+all
%define q "from macro"
%fatal %[q]
nop
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 1-3
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 1-3
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 2+
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 2+
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 2
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 2
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 0
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 0
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 1-2
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 1-2
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 0-3
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 0-3
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 3
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 3
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro M 1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro M 1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro n 0-*
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro n 0-*
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro N 0-*
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro N 0-*
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro N 0
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro N 0
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 1+
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 1+
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 2-*
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 2-*
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 1 x
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 1 x
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro 
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro 
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro 5
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro 5
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m x
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m x
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 1-
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 1-
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro m 3-1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro m 3-1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unmacro none 1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -E -w+all
%macro m 1
one %1
%endmacro
%macro m 1-3
range
%endmacro
%macro m 2+
plus
%endmacro
%imacro m 1
any
%endmacro
%macro m 0
zero
%endmacro
%imacro N 0-*
star
%endmacro
%unimacro none 1
m
m 1
m 1,2
m 1,2,3
M 1
n 1
N
;;;; -f bin -w+all
%rep 3
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 3
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 0
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 0
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep -1
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep -1
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 1+1
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 1+1
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep x
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep x
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep .nolist 2
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep .nolist 2
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep .nolist
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep .nolist
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep .NOLIST 2
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep .NOLIST 2
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep .nolist x
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep .nolist x
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 5 5
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 5 5
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 65535*0+2
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 65535*0+2
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 100000000
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 100000000
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep 3 ; c
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep 3 ; c
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep __?BITS?__/8
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep __?BITS?__/8
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -f bin -w+all
%rep .nolist 0
db __?LINE?__
%endrep
nop
;;;; -E -w+all
%assign i 0
%rep .nolist 0
x i
%assign i i+1
%if i>3
%exitrep
%endif
%endrep
end
;;;; -E -w+all
%substr r 'abcdef' 2
[r]
;;;; -E -w+all
x %substr('abcdef',2) y
;;;; -E -w+all
%substr r 'abcdef' 2,3
[r]
;;;; -E -w+all
x %substr('abcdef',2,3) y
;;;; -E -w+all
%substr r 'abcdef' 2,-1
[r]
;;;; -E -w+all
x %substr('abcdef',2,-1) y
;;;; -E -w+all
%substr r 'abcdef' 2,-2
[r]
;;;; -E -w+all
x %substr('abcdef',2,-2) y
;;;; -E -w+all
%substr r 'abcdef' -2,1
[r]
;;;; -E -w+all
x %substr('abcdef',-2,1) y
;;;; -E -w+all
%substr r 'abcdef' 0,2
[r]
;;;; -E -w+all
x %substr('abcdef',0,2) y
;;;; -E -w+all
%substr r 'abcdef' 7,1
[r]
;;;; -E -w+all
x %substr('abcdef',7,1) y
;;;; -E -w+all
%substr r 'abcdef' 2,0
[r]
;;;; -E -w+all
x %substr('abcdef',2,0) y
;;;; -E -w+all
%substr r 'abcdef' 2 3
[r]
;;;; -E -w+all
x %substr('abcdef',2 3) y
;;;; -E -w+all
%substr r 'abcdef' x
[r]
;;;; -E -w+all
x %substr('abcdef',x) y
;;;; -E -w+all
%substr r 'abcdef' $,1
[r]
;;;; -E -w+all
x %substr('abcdef',$,1) y
;;;; -E -w+all
%substr r 'abcdef' 1,$
[r]
;;;; -E -w+all
x %substr('abcdef',1,$) y
;;;; -E -w+all
%substr r 'abcdef'
[r]
;;;; -E -w+all
x %substr('abcdef') y
;;;; -E -w+all
%substr r abc 1
[r]
;;;; -E -w+all
x %substr(abc,1) y
;;;; -E -w+all
%substr r 'abcdef' 1+1,1+1
[r]
;;;; -E -w+all
x %substr('abcdef',1+1,1+1) y
;;;; -E -w+all
%substr r 'abcdef' ,2
[r]
;;;; -E -w+all
x %substr('abcdef',,2) y
;;;; -E -w+all
%substr r 'abcdef' 2,
[r]
;;;; -E -w+all
x %substr('abcdef',2,) y
;;;; -E -w+all
%substr r 'abcdef' (2
[r]
;;;; -E -w+all
x %substr('abcdef',(2) y
;;;; -E -w+all
%substr r 'abcdef' 1/0,1
[r]
;;;; -E -w+all
x %substr('abcdef',1/0,1) y
;;;; -E -w+all
%substr r 'abcdef' 2, 1/0
[r]
;;;; -E -w+all
x %substr('abcdef',2, 1/0) y
;;;; -E -w+all
%substr r 'abcdef' -1
[r]
;;;; -E -w+all
x %substr('abcdef',-1) y
;;;; -E -w+all
%substr r 'abcdef' 3,100
[r]
;;;; -E -w+all
x %substr('abcdef',3,100) y
;;;; -E -w+all
%substr r 'abcdef' 2,3 x
[r]
;;;; -E -w+all
x %substr('abcdef',2,3 x) y
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,a
yes
%elifidn a,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,a
yes
%elifnidn a,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,A
yes
%elifidn a,A
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,A
yes
%elifnidn a,A
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidni a,A
yes
%elifidni a,A
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidni a,A
yes
%elifnidni a,A
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a b,a b
yes
%elifidn a b,a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a b,a b
yes
%elifnidn a b,a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a b,a  b
yes
%elifidn a b,a  b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a b,a  b
yes
%elifnidn a b,a  b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,b
yes
%elifidn a,b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,b
yes
%elifnidn a,b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,
yes
%elifidn a,
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,
yes
%elifnidn a,
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn ,a
yes
%elifidn ,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn ,a
yes
%elifnidn ,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn ,
yes
%elifidn ,
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn ,
yes
%elifnidn ,
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a
yes
%elifidn a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a
yes
%elifnidn a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn 
yes
%elifidn 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn 
yes
%elifnidn 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,b,c
yes
%elifidn a,b,c
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,b,c
yes
%elifnidn a,b,c
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,a,a
yes
%elifidn a,a,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,a,a
yes
%elifnidn a,a,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn "a",'a'
yes
%elifidn "a",'a'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn "a",'a'
yes
%elifnidn "a",'a'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,"a"
yes
%elifidn a,"a"
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,"a"
yes
%elifnidn a,"a"
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidni "a",`A`
yes
%elifidni "a",`A`
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidni "a",`A`
yes
%elifnidni "a",`A`
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a ,a
yes
%elifidn a ,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a ,a
yes
%elifnidn a ,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a, a
yes
%elifidn a, a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a, a
yes
%elifnidn a, a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn  a,a 
yes
%elifidn  a,a 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn  a,a 
yes
%elifnidn  a,a 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a b,a
yes
%elifidn a b,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a b,a
yes
%elifnidn a b,a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn a,a b
yes
%elifidn a,a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn a,a b
yes
%elifnidn a,a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn 1,1
yes
%elifidn 1,1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn 1,1
yes
%elifnidn 1,1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidni x+Y,X+y
yes
%elifidni x+Y,X+y
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidni x+Y,X+y
yes
%elifnidni x+Y,X+y
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifidn {a,b},{a,b}
yes
%elifidn {a,b},{a,b}
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnidn {a,b},{a,b}
yes
%elifnidn {a,b},{a,b}
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifid a
yes
%elifid a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnid a
yes
%elifnid a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifid 5
yes
%elifid 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnid 5
yes
%elifnid 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifid a b
yes
%elifid a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnid a b
yes
%elifnid a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifid "a"
yes
%elifid "a"
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnid "a"
yes
%elifnid "a"
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifid 
yes
%elifid 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnid 
yes
%elifnid 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnum 5
yes
%elifnum 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnnum 5
yes
%elifnnum 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnum a
yes
%elifnum a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnnum a
yes
%elifnnum a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnum 5 5
yes
%elifnum 5 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnnum 5 5
yes
%elifnnum 5 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnum -5
yes
%elifnum -5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnnum -5
yes
%elifnnum -5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnum 1.5
yes
%elifnum 1.5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnnum 1.5
yes
%elifnnum 1.5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifstr "a"
yes
%elifstr "a"
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnstr "a"
yes
%elifnstr "a"
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifstr a
yes
%elifstr a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnstr a
yes
%elifnstr a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifstr 'a' 'b'
yes
%elifstr 'a' 'b'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnstr 'a' 'b'
yes
%elifnstr 'a' 'b'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifstr q
yes
%elifstr q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnstr q
yes
%elifnstr q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iftoken a
yes
%eliftoken a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifntoken a
yes
%elifntoken a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iftoken a b
yes
%eliftoken a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifntoken a b
yes
%elifntoken a b
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iftoken 
yes
%eliftoken 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifntoken 
yes
%elifntoken 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iftoken -5
yes
%eliftoken -5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifntoken -5
yes
%elifntoken -5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifempty 
yes
%elifempty 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnempty 
yes
%elifnempty 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifempty a
yes
%elifempty a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnempty a
yes
%elifnempty a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifempty q
yes
%elifempty q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnempty q
yes
%elifnempty q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifempty z
yes
%elifempty z
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnempty z
yes
%elifnempty z
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iffile 'none.inc'
yes
%eliffile 'none.inc'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnfile 'none.inc'
yes
%elifnfile 'none.inc'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iffile case.asm
yes
%eliffile case.asm
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnfile case.asm
yes
%elifnfile case.asm
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iffile 'case.asm'
yes
%eliffile 'case.asm'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnfile 'case.asm'
yes
%elifnfile 'case.asm'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%iffile 
yes
%eliffile 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnfile 
yes
%elifnfile 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusable altreg
yes
%elifusable altreg
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusable altreg
yes
%elifnusable altreg
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusable none
yes
%elifusable none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusable none
yes
%elifnusable none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusable 'altreg'
yes
%elifusable 'altreg'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusable 'altreg'
yes
%elifnusable 'altreg'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusable 
yes
%elifusable 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusable 
yes
%elifnusable 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusing altreg
yes
%elifusing altreg
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusing altreg
yes
%elifnusing altreg
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusing smartalign
yes
%elifusing smartalign
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusing smartalign
yes
%elifnusing smartalign
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusing none
yes
%elifusing none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusing none
yes
%elifnusing none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifusing fp
yes
%elifusing fp
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnusing fp
yes
%elifnusing fp
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective %if
yes
%elifdirective %if
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective %if
yes
%elifndirective %if
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective %none
yes
%elifdirective %none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective %none
yes
%elifndirective %none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective section
yes
%elifdirective section
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective section
yes
%elifndirective section
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective [section
yes
%elifdirective [section
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective [section
yes
%elifndirective [section
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective [section]
yes
%elifdirective [section]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective [section]
yes
%elifndirective [section]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective SECTION
yes
%elifdirective SECTION
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective SECTION
yes
%elifndirective SECTION
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective [ bits 32]
yes
%elifdirective [ bits 32]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective [ bits 32]
yes
%elifndirective [ bits 32]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective none
yes
%elifdirective none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective none
yes
%elifndirective none
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective [none]
yes
%elifdirective [none]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective [none]
yes
%elifndirective [none]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective [%if]
yes
%elifdirective [%if]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective [%if]
yes
%elifndirective [%if]
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective db
yes
%elifdirective db
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective db
yes
%elifndirective db
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective 
yes
%elifdirective 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective 
yes
%elifndirective 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective %
yes
%elifdirective %
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective %
yes
%elifndirective %
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective %ifdef
yes
%elifdirective %ifdef
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective %ifdef
yes
%elifndirective %ifdef
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective %nif
yes
%elifdirective %nif
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective %nif
yes
%elifndirective %nif
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective % if
yes
%elifdirective % if
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective % if
yes
%elifndirective % if
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective section x
yes
%elifdirective section x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective section x
yes
%elifndirective section x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdirective []
yes
%elifdirective []
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndirective []
yes
%elifndirective []
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifenv PATHNONE
yes
%elifenv PATHNONE
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnenv PATHNONE
yes
%elifnenv PATHNONE
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifenv %!'NONE'
yes
%elifenv %!'NONE'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnenv %!'NONE'
yes
%elifnenv %!'NONE'
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifenv 
yes
%elifenv 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnenv 
yes
%elifnenv 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifenv 5
yes
%elifenv 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnenv 5
yes
%elifnenv 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 1
yes
%elifmacro m 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 1
yes
%elifnmacro m 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 0
yes
%elifmacro m 0
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 0
yes
%elifnmacro m 0
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m
yes
%elifmacro m
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m
yes
%elifnmacro m
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 1-2
yes
%elifmacro m 1-2
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 1-2
yes
%elifnmacro m 1-2
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 0-*
yes
%elifmacro m 0-*
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 0-*
yes
%elifnmacro m 0-*
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 2+
yes
%elifmacro m 2+
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 2+
yes
%elifnmacro m 2+
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro M 1
yes
%elifmacro M 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro M 1
yes
%elifnmacro M 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro 
yes
%elifmacro 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro 
yes
%elifnmacro 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m x
yes
%elifmacro m x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m x
yes
%elifnmacro m x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 2-1
yes
%elifmacro m 2-1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 2-1
yes
%elifnmacro m 2-1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro m 1 x
yes
%elifmacro m 1 x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro m 1 x
yes
%elifnmacro m 1 x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifmacro 5
yes
%elifmacro 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnmacro 5
yes
%elifnmacro 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if 
yes
%elif 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn 
yes
%elifn 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if 1
yes
%elif 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn 1
yes
%elifn 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if 0
yes
%elif 0
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn 0
yes
%elifn 0
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if x
yes
%elif x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn x
yes
%elifn x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if 1 1
yes
%elif 1 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn 1 1
yes
%elifn 1 1
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if $
yes
%elif $
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn $
yes
%elifn $
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if 1/0
yes
%elif 1/0
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn 1/0
yes
%elifn 1/0
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%if q
yes
%elif q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifn q
yes
%elifn q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef a
yes
%elifdef a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef a
yes
%elifndef a
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef q
yes
%elifdef q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef q
yes
%elifndef q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef q z
yes
%elifdef q z
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef q z
yes
%elifndef q z
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef a z
yes
%elifdef a z
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef a z
yes
%elifndef a z
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef 
yes
%elifdef 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef 
yes
%elifndef 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef 5
yes
%elifdef 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef 5
yes
%elifndef 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef $x
yes
%elifdef $x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef $x
yes
%elifndef $x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef %$x
yes
%elifdef %$x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef %$x
yes
%elifndef %$x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdef __?LINE?__
yes
%elifdef __?LINE?__
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndef __?LINE?__
yes
%elifndef __?LINE?__
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdefalias al
yes
%elifdefalias al
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndefalias al
yes
%elifndefalias al
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdefalias q
yes
%elifdefalias q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndefalias q
yes
%elifndefalias q
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifctx k
yes
%elifctx k
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnctx k
yes
%elifnctx k
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifctx j
yes
%elifctx j
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnctx j
yes
%elifnctx j
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifctx 
yes
%elifctx 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnctx 
yes
%elifnctx 
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifctx j k
yes
%elifctx j k
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnctx j k
yes
%elifnctx j k
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifctx 5
yes
%elifctx 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifnctx 5
yes
%elifnctx 5
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifdiropt x
yes
%elifdiropt x
elif
%else
no
%endif
;;;; -E -w+all
%use altreg
%define q 'str'
%define z
%defalias al q
%push k
%define $x 1
%macro m 1
%endmacro
%ifndiropt x
yes
%elifndiropt x
elif
%else
no
%endif
;;;; -E -t
%ifdirective ifdef
yes
%endif
%ifdirective %ifdef
yes2
%endif
%ifdirective arg
yes3
%endif
%ifdirective [arg]
yes4
%endif
%ifdirective none
yes5
%endif
;;;; -E -w+all
%else x
after
;;;; -E -w+all
%endif x
after
;;;; -E -w+all
%if 1
%else x
%endif
after
;;;; -E -w+all
%if 1
%endif x
after
;;;; -E -w+all
%if 0
%else x
a
%endif y
after
;;;; -E -w+all
%if 1
%else
%else
b
%endif
after
;;;; -E -w+all
%if 0
%else
%elif 1
b
%endif
after
;;;; -E -w+all
%if 0
%if 1
%else x
%endif y
%endif
after
;;;; -E -w+all
%elif 1
after
;;;; -E -w+all
%if 1
after
;;;; -E -w+all
%if 1
%elif x y
%else
%endif
after
;;;; -E -w+all
%if 0
%elif 1
c
%elif 1
d
%else
e
%endif
after
;;;; -E -w+all
%macro m
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-*
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-*
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1+
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1+
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1+.nolist
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1+.nolist
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1.nolist
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1.nolist
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1 .nolist
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1 .nolist
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2 .nolist a
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2 .nolist a
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2 a
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2 a
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2 a,b
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2 a,b
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2 a,b,c
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2 a,b,c
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 0-1 a,
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 0-1 a,
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 0-1
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 0-1
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1 a
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1 a
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 2-1
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 2-1
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m x
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m x
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-x
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-x
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m -1
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m -1
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1000000000
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1000000000
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 0-3 a,b,
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 0-3 a,b,
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-1
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-1
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 0
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 0
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2.NOLIST x
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2.NOLIST x
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1 x y
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1 x y
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro 5 1
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro 5 1
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro 
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro 
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 1-2+ {a,b}
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 1-2+ {a,b}
db %0+1
%endmacro
m
m 1
m 1,2
;;;; -E -w+all
%macro m 0-2 .nolistx
body [%0] [%1] [%2] [%{1:-1}]
%rotate 1
[%1] [%2]
%rotate -2
[%1]
%endmacro
m
m p
m p,q
m p,q,r
;;;; -f bin -w+all -l case.lst
%macro m 0-2 .nolistx
db %0+1
%endmacro
m
m 1
m 1,2
