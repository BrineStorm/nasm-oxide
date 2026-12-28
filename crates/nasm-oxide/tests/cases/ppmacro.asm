;;;; -E -w+all
%define plain 1
%define one(a) <a>
%define two(a,b) <a|b>
%define two(a,b,c) <a|b|c>
%define opt(a,b+) <a|b>
%define all(a+) <a>
%define str(&a) a
%define cstr(&&a) a
%define raw(!a) <a>
%define rawstr(&!a) a
%define num(=a) a
%define hex(=a/x) a
%define hexu(=a/ux) a
%define hexc(=a/X) a
%define hexs(=a/usx) a
%define octq(=a/q) a
%define octo(=a/uo) a
%define biny(=a/y) a
%define bin(=a/ub) a
%define dect(=a/t) a
%define dec(=a/ud) a
%define hexh(=a/H) a
%define strnum(=&a/ux) a
plain plain(1) one(1) one( 1 ) one({1,2}) one({1}2) one({1}{2}) one((1,2)) one({(}) one({)})
two(1,2) two(1,2,3) two({1,2},3) two(,) two(,,) two( 1 2 , 3 4 ) two((1,2),3)
opt(1) opt(1,2) opt(1,2,3) opt(1, 2 , 3 ) opt(1,{2,3}) opt(1,(2,3),4)
all(1) all(1,2) all( 1 , 2 ) all({1,2},3) all()
str(a b) str( a  b ) str("a") str({a,b}) str() cstr("a") cstr(a) cstr("a" b) cstr() cstr('a')
raw( a ) raw({a}) raw( {a,b} ) raw(a  b) rawstr( a ) rawstr({a}) rawstr( {a,b} )
num(1+2) num(-1) num( 5 ) num(0x10) num(-0x8000000000000000)
hex(255) hexu(255) hexc(255) hexs(-255) hexu(-1) hex(-1) hexh(171) hexc(171)
octq(8) octo(-8) biny(5) bin(5) dect(12) dec(-1)
strnum(255) strnum(-1) strnum(1+1)
;;;; -E -w+all
%define num(=a) a
num(x)
num(1 2)
num(1+)
num()
num($)
;;;; -f bin -w+all
%define num(=a) a
here:
db num(here)
db num(1 2)
db num(eax)
db num(1), num(2)
;;;; -E -w+all
%define a1(a,a) <a>
%define a2(a+,b) <a|b>
%define a3(a/x) a
%define a4(=a/z) a
%define a5(=a/xz) a
%define a6(a 5 6) a
%define a7(a b) a
;;;; -E -w+all
%define a8(,) <x>
%define a9(,a) <a>
%define b1() <x>
%define b2( a , b ) <a|b>
%define b3 (a) <a>
%define b4(+) <x>
%define b5(a,+) <a>
%define b6(a,b+) <a|b>
a8(1,2) a9(1,2)
b1() b1 b2(1,2) b3(1) b4(1) b4(1,2) b5(1) b5(1,2) b5(1,2,3) b6(1)
;;;; -E
%define a1(a
;;;; -E
%define a2(
;;;; -E
%define a3(=
;;;; -E
%define a4(a,
;;;; -E
%define one(a) <a>
one(1
one(1, (2)
one({1)
one (1) one	(2)
one
one 1
;;;; -E -w+all
%define same(a,b) <a|b>
%define same(c,d) <c|d>
%define same(a,b) <b|a>
%define same(a) <a>
%define same 1
%define other 1
%define other(a) <a>
%define third(a,b) 1
%define third(a+) 2
%define fourth(a+) 1
%define fourth(a,b) 2
%define fourth(a) 3
same same(1) same(1,2) other other(1) third(1) third(1,2) third(1,2,3) fourth(1) fourth(1,2) fourth(1,2,3)
%undef same
same same(1) same(1,2)
%undef fourth
fourth(1) fourth(1,2)
;;;; -E -w-pp-macro-def-param-single
%define same(a,b) <a|b>
%define same(c,d) <c|d>
%define same(a,b) <b|a>
%define same(a) <a>
%define same 1
%define other 1
%define other(a) <a>
%define third(a,b) 1
%define third(a+) 2
%define fourth(a+) 1
%define fourth(a,b) 2
%define fourth(a) 3
same same(1) same(1,2) other other(1) third(1) third(1,2) third(1,2,3) fourth(1) fourth(1,2) fourth(1,2,3)
%undef same
same same(1) same(1,2)
%undef fourth
fourth(1) fourth(1,2)
;;;; -E -w+all
%idefine Low(a) <a>
%idefine Name 1
%define Exact 2
%define exact 3
LOW(1) low(2) NAME name Exact exact EXACT
%undef NAME
%undef EXACT
%undef exact
name NAME Exact exact
%undef low
low(1) LOW(2)
%ifdef low
yes
%else
no
%endif
%ifdef Exact
yes
%else
no
%endif
;;;; -E -w+all
%define target 5
%defalias al1 target
%defalias al2 al1
%idefalias AL3 al2
al1 al2 al3 AL3
%define target 6
al1 al2 al3
%define al1 7
target al1 al2
%undef al2
target al1 al2 al3
%undefalias al1
al1 al2 al3
%ifdefalias al2
yes
%else
no
%endif
%ifdefalias al1
yes
%else
no
%endif
%ifdef al2
yes
%else
no
%endif
%define target 8
%aliases off
al1 al2 al3 target
%undef al2
%define al2 9
al2
%aliases on
al1 al2 al3 target
;;;; -E -w+all
%defalias x y
%defalias y x
x y
%define x 1
%undef x
x y
;;;; -E -w+all
%define target(a) <a>
%defalias short target
short(1) short target(2)
%ifdef short
yes
%endif
%undef short
target(1) short(1)
;;;; -E -w+all
%define d1 1
%define d2(a) <a>
%defalias a1 d1
%macro m1 0
in m1
%endmacro
%push ctx
%define %$l1 3
%defalias %$l2 d1
d1 d2(1) a1 %$l1 %$l2
m1
%clear defalias
d1 d2(1) a1 %$l1 %$l2
m1
%clear context defalias
d1 d2(1) a1 %$l1
m1
%clear define
d1 d2(1) a1 %$l1
m1
%clear macro
m1
%pop
;;;; -E -w+all
%define d1 1
%define d2(a) <a>
%defalias a1 d1
%macro m1 0
in m1
%endmacro
%push ctx
%define %$l1 3
%clear context define
%ifdef %$l1
yes
%endif
d1 d2(1) a1
m1
%clear
d1 d2(1) a1
%pop
;;;; -E -w+all
%define d1 1
%clear all
d1
;;;; -E -w+all
%define d1 1
%defalias d1x d1
%push ctx
%define %$l1 3
%clear context all
%ifdef %$l1
yes
%endif
d1 d1x
%clear global defalias
d1 d1x
%clear ctx
%clear define, defalias
%clear nothing
%pop
;;;; -f bin -Lds
%define d1 1
%define d2(a,b) a b
%define d3(=a/ux,&b,&&c,!d,e+) a b c d e
%define d4(=a/x,=b/u,=c/b,=d) a b c d
%idefine d5(a) a
%defalias d6 d1
%idefalias d7 d2
%push ctx
%define %$d8 1
%push inner
%define %$$d9(a) a
%define %$d9 2
%undef %$d9
%undef %$$d9
%undefalias d6
%undef d2
%undefalias d7
%xdefine e1 d1 + 1
%assign e2 1+1
%strlen e3 "abc"
%pop
%pop
db d1, e1, e2, e3
%undef d1
;;;; -f bin -Lds
%define d1 1
%define d2(a) a + 1
%macro m 1
%define d3 %1
db d2(d3)
%endmacro
m 5
db d1
;;;; -E
%define a 1
%define b 2
%define ab 12
%define cat(x,y) x %+ y
%define catb(x,y) x%+y
%define cat3(x,y,z) x %+ y %+ z
%define left(x) %+ x
%define right(x) x %+
%define twice(x) x %+ %+ x
cat(a,b) cat(c,d) catb(c,d) cat(1,2) cat(c,1) cat(1,c) cat(,c) cat(c,) cat(,)
cat3(c,d,e) cat3(1,2,3) cat3(c,,e) cat3(,,e) cat3(c,d,) left(c) right(c) twice(c)
cat("a","b") cat(+,=) cat(<,<) cat(<,=) cat(&,&) cat(%,define) cat($,$) cat($$,x) cat(c d,e f)
cat(%,%) cat(%%,x) cat(0x,1f) cat(1.,5) cat(1,.5) cat(.,x) cat(..@,x) cat(?,x) cat(x,?)
%xdefine res cat(a,b) %+ c
res
%define seq a %+ b a%+b c %+ d %+ e %+ 5
seq
;;;; -E
%macro m 3
%1%2 %1%3 x%1 %1x x%1%2 1%1 %1.1 %1$ $%1 ?%1 %1? %1:%2
%1 %2 %3
%{1}%{2} %{1}x %{1}5 %{1}%+%{2} %[%1]%[%2] %[%1]5
%$x%1 %%lab%1 %!NAME%1 %[a]b
%1+%2 -%1 %1%1%1
%endmacro
%push c
m a, 5, b
m 1, 2, 3
m 1.5, x, "s"
m +, -, *
m eax, 0x, 1f
m $, .y, ?
%pop
;;;; -E
%define f(a,b) <a%,b>
%define g(a) <a%,x>
%define h(a,b+) call a %, b
%define i(a) %,a%,
%define j %, x
%define k(a) a %+ 1 %, 2
f(1,2) f(,2) f(1,) f(,) g(1) g() g( ) h(1) h(1,2) h(1,2,3) h(,2) i(1) i() j k(1) k()
;;;; -E
%define f(a,b) %? %?? a
%idefine Mixed(a) %? %?? a
%define s(a) %*? %*?? a
%idefine MixedS %*? %*?? 1
f(1,2) MIXED(1) mixed(2) s(1) MIXEDs mixeds
%push c
%define %$loc %? %??
%define %$locp(a) %? %?? a
%$loc %$locp(1)
%push d
%$$loc %$$locp(2)
%pop
%pop
;;;; -E
%define rec rec + 1
%define a1 b1
%define b1 a1
%define recf(a) a + recf(a)
%define out(a) in(a)
%define in(a) <a>
%define name out
rec a1 b1 recf(1) recf(recf(2)) out(out(1)) name(1) name (2) in in(in(in(3)))
;;;; -E
%define cnt 3
%xdefine rr(a) a cnt rr(1)
%xdefine rx cnt rx
%ixdefine Rz(a) a cnt
%define cnt 4
rr(3) rr(0) rr(rr(2)) rx rz(1) RZ(cnt)
;;;; -E
%define rr(a) %cond(a, rr(%eval(a-1)) a, end)
rr(3) rr(0)
;;;; -E -w+all
%substr("abcdef",2) %substr("abcdef",2,3) %substr("abcdef",0,2) %substr("abcdef",6) %substr("abcdef",7) %substr("abcdef",6,1)
%substr("abcdef",6,2) %substr("abcdef",3,-2) %substr("abcdef",3,-1) %substr("abcdef",3,-4) %substr("abcdef",3,-5) %substr("abcdef",3,-6)
%substr("abcdef",3,0) %substr("abcdef",-1,2) %substr("",1) %substr("",1,1) %substr("a",1,1) %substr("a",2,1) %substr(abc,2)
%ord("abc") %ord("abc",2) %ord("abc",2,2) %ord("abc",1,-1) %ord("",1) %ord("abc",4) %ord("abc",3,5) %ord("abc",1,0)
%chr(65) %chr(65,66) %chr() %chr(65,,66) %chr(321) %chr(0) %chr(-1) %chr(10)
%b2hs("abc") %b2hs("abc",":") %b2hs("") %b2hs("",":") %b2hs(`\x00\x0f\xf0\xff`) %b2hs(`\x9a\xa9`,", ") %b2hs("a",":") %b2hs(12)
%hs2b("616263") %hs2b("61 62") %hs2b("6 1") %hs2b("61","62") %hs2b("6","1") %hs2b("") %hs2b("4A4b") %hs2b("4") %hs2b("4x41")
%strlen("") %strlen("abc") %strlen(abc) %strlen(`\0\n`) %strcat("a","b",'c') %strcat() %strcat(a,b) %strcat("a") %strcat("'",'"')
%str(a b) %str("a") %str(a,b) %str() %tok("a b + 1") %tok("") %tok('"a"') %tok(abc) %tok("%strlen('ab')")
%count() %count(1) %count(1,2) %count({1,2},3) %count(,) %count((1,2))
%abs(5) %abs(-5) %abs(0) %abs(-0x8000000000000000) %abs(3-7)
%eval(1+2) %eval(1+2,3*4) %eval(-1) %hex(255) %hex(255,-1) %hex(0)
%null(1,2) %null() x
%selbits(1,2,3) %selbits(1,2) %selbits(1)
[bits 32]
%selbits(1,2,3) %selbits(1,2) %selbits(1) __?PTR?__ __?BITS?__
[bits 64]
%selbits(1,2,3) %selbits(1,2) %selbits(1) __?PTR?__ __?BITS?__
[bits 16]
%selbits(1,2,3) %selbits(1,2) %selbits(1) __?PTR?__ __?BITS?__
;;;; -f bin -w+all
[bits 32]
db __?BITS?__, %selbits(1,2,3), %selbits(1,2), %selbits(1)
inc __?PTR?__ [eax]
[bits 64]
db __?BITS?__, %selbits(1,2,3), %selbits(1,2), %selbits(1)
inc __?PTR?__ [rax]
[bits 16]
db __?BITS?__, %selbits(1,2,3), %selbits(1,2), %selbits(1)
inc __?PTR?__ [bx]
;;;; -E -w+all
%sel(1,a,b) %sel(2,a,b) %sel(3,a,b) %sel(0,a,b) %sel(-1,a,b) %sel(1) %sel(1,a) %sel(1,%strlen("ab"),b)
%cond(1,a,b) %cond(0,a,b) %cond(0,a) %cond(1,a) %cond(-5,a,b) %cond(1,%strlen("ab"),b) %cond(2-2,a,b)
%find("b","a","b","c") %find("B","a","b") %find("x","a") %find("a") %findi("B","a","b") %findi("x","a","b") %find(b,a,b) %find("b","a","b","b")
%findi("a","A","a") %find("a","A","a") %find("") %find("","a","")
;;;; -E -w+all
%num(5) %num(-1) %num(5,3) %num(5,3,2) %num(5,3,16) %num(255,-1,16) %num(255,1,16) %num(255,-3,16) %num(255,4,16)
%num(255,-1,-16) %num(255,4,-16) %num(5,-1,-2) %num(5,-1,-8) %num(5,-1,-10) %num(5,6,-10) %num(9,4,-8) %num(9,6,-2)
%num(0) %num(0,0) %num(0,0,-16) %num(1,0,-16) %num(0,0,16) %num(0,-1,-16) %num(1,0) %num(0,3,-2) %num(0,1,-8)
%num(100,-1,36) %num(100,-1,37) %num(100,-1,64) %num(63,-1,64) %num(5,-1,3) %num(5,-1,-10)
%num(5,256) %num(5,-256)
%num(5,,2) %num(5,,)
;;;; -E -w+all
%num(5,257)
%num(5,-257)
%num(5,-1,65)
%num(5,-1,1)
%num(5,-1,0)
%num(5,-1,-1)
%num(5,-1,-3)
%num(5,-1,-64)
;;;; -E -w+all
%limit("passes") %limit("passes","current") %limit("passes","default") %limit("passes","max") %limit("passes","maximum") %limit("passes","unlimited")
%limit("passes","*") %limit("passes","reset") %limit("passes","init") %limit("PASSES","DEFAULT") %limit(passes) %limit("none") %limit("") %limit("unlimited") %limit("unlimited","default")
%limit("rep") %limit("rep","default") %limit("lines") %limit("stalled-passes","default") %limit("macro-levels") %limit("macro-tokens") %limit("mmacros") %limit("eval")
[pragma limit rep 77]
%pragma limit rep 78
%limit("rep") %limit("rep","*") %limit("rep","default")
%pragma limit rep default
%limit("rep")
%pragma limit rep reset
%limit("rep")
%pragma limit rep unlimited
%limit("rep")
;;;; -E
%limit("rep","other")
;;;; -E
%limit("none","other")
;;;; -E -w+all --limit-rep 500 --limit-lines=900
%limit("rep") %limit("rep","*") %limit("rep","default") %limit("lines") %limit("lines","init")
%pragma limit rep 78
%limit("rep") %limit("rep","*") %limit("rep","reset") %limit("rep","default")
;;;; -E -w+all
__?DEFAULT?__
;;;; -f bin -w+all
%define show %str(__?DEFAULT?__)
db show
default rel
db show
default abs
db show
default rel, fs:rel
db show
default gs:rel, fs:abs
db show
default bnd
db show
default nobnd, abs
db show
default fs:rel, gs:rel, abs
db show
default __?DEFAULT?__
db show
;;;; -E -w+all
%define one(a) <a>
%define two(a,b) <a|b>
%define two(a,b,c) <a|b|c>
%define gre(a,b+) <a|b>
%define all(a+) <a>
%define var 5
%define cnt 2
%define nm one
%map(one,1) %map(one,1,2) %map(one,1,2,3) %map( one , 1 , 2 ) %map(one)
%map(one,{1,2},3) %map(one,%strlen("ab"))
%map(two:(5),1,2) %map(two:(5,6),1,2) %map(two::2,1,2,3,4) %map(two::cnt,1,2) %map(two::1+1,1,2,3,4) %map(two:(5):2,1,2,3,4)
%map(two:(5):1,1,2) %map(two::3,1,2,3) %map(two : (5) : 1 , 1 , 2)
%map(gre:(1),2,3) %map(gre:(1,2),3,4) %map(gre::2,1,2,3,4) %map(gre::3,1,2,3,4,5,6) %map(gre:(1):2,2,3,4,5) %map(gre:(1,2,3):2,4,5,6,7)
%map(all,1,2) %map(all:(1),2,3) %map(all::2,1,2,3,4) %map(all:(1,2):2,3,4)
%push c
%define %$loc(a) [a]
%define %$loc(a,b) [a:b]
%map(%$loc,1,2) %map(%$loc::2,1,2) %map(%$loc:(1),1,2)
%push d
%map(%$$loc,1,2)
%pop
%pop
;;;; -E
%define one(a) <a>
%define nm one
%map(nm,1,2)
;;;; -E
%map(%strlen,"a","bcd")
;;;; -E
%eval()
;;;; -E
%hex()
;;;; -E -w+all
%define one(a) <a>
%define two(a,b) <a|b>
%define var 5
%map(two,1)
%map(two::2,1,2,3)
%map(one::2,1,2)
%map(one:(1),1)
%map(none,1)
%map(none::2,1,2)
%map(var,1)
%map(one::0,1)
%map(one::-1,1)
%map(one::x,1)
%map(one::1 2,1)
%map(one::1+,1)
%map(one::,1)
%map(5,1)
%map(,1)
%map()
%map(two::2,1)
%map(two:(1)
%map(two:5,1,2)
%map(one x,1)
;;;; -E -w+all
%define self(a) %map(self,a) a
self(1)
;;;; -E -w+all
%define in(a) <a>
%define out(a) %map(in,a,%strcat(a,"x")) a
out("1") %map(out,"1","2")
;;;; -E -w+all
%isnum(5) %isnum(a) %isid(a) %isid(5) %isstr("a") %isstr(a) %istoken(a) %istoken(a b) %isempty() %isempty(a) %isidn(a,A) %isidni(a,A)
%isnidn(a,a) %isnnum(5) %isnempty() %isdef(x) %isndef(x) %is(1) %is(0) %isn(1) %isn(0) %is(1+1>2) %isenv(NOT_SET_HERE) %isnenv(NOT_SET_HERE)
%isdifi(a,A) %isdifi(a,b) %isdef(%strlen) %ismacro(m) %isctx(c) %isdirective(%define) %isdirective(%nothing) %isusable(fp) %isusing(fp) %isfile("none") %isnfile("none")
;;;; -E -w+all
%env("NOT_SET_HERE") %env("NOT_SET_HERE",a) %env("NOT_SET_HERE",a,b) %env("NOT_SET_HERE",) %env(NOT_SET_HERE,%strlen("ab"))
%realpath("none.inc") %pathsearch("none.inc") %depend("none.inc")
;;;; -E
%pathsearch(none.inc)
;;;; -E
%depend(<none.inc>)
;;;; -f bin -w+all --limit-rep 500
dd %limit("rep"), %limit("rep","*"), %limit("rep","default")
%pragma limit rep 78
dd %limit("rep"), %limit("rep","reset"), %limit("rep","default")
%pragma limit rep default
dd %limit("rep"), %limit("rep","init"), %limit("rep","default")
%pragma limit rep reset
dd %limit("rep")
%pragma limit rep unlimited
dd %limit("rep"), %limit("rep","max")
%pragma limit rep maximum
dd %limit("rep")
