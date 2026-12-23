;;;;
%define a 1
%define a(x) x+1
%define b(x,y) x*y
 db a, b(2,3)
 db b(2)
 db b (4,5), b((1+1),{3,4})
%undef a
 dw a
;;;;
%define f(=x,&y,&&z,+w) x y z w
%define show(+x) %note x
 db f(1+1,2+3,ab,5), 0
 db f(1+1,"q",'r"s',5,6,7)
;;;;
%xdefine n 5
%assign n n+1
%assign n n*n
 dd n
%assign q 1/0
%assign s "abc"
 dd s
;;;;
%macro m 0
 db 0
%endmacro
%macro m 1
 db %1
%endmacro
%macro m 2+
 db %1, %2
%endmacro
 m
 m 1
 m 1,2,3
 m {1,2},3
;;;;
%macro m 1-3 7,8
 db %0,%1,%2,%3
%endmacro
 m 1
 m 1,2
 m 1,2,3
 m 1,2,3,4
 m
;;;;
%macro m 1-*
%rep %0
 db %1
%rotate 1
%endrep
%rotate -2
 db %1
%rotate %0
 db %{1:-1}
 db %{-1:1}
%endmacro
 m 1,2,3,4
 m 9
;;;;
%macro lab 1
%%a: jmp %%a
%1: db $-%%a
%endmacro
 lab x
 lab y
 dw ..@1.a
;;;;
%macro lab 0
%00: db 1
%endmacro
foo: lab
bar lab
 dw foo, bar
;;;;
%macro cc 1
 j%+1 near $
 j%-1 near $
 mov ax,%-1
%endmacro
 cc ne
 cc cxz
 cc q
;;;;
%rep 3
 db 1
%endrep
%assign i 0
%rep 10
 db i
%assign i i+1
%if i==4
%exitrep
%endif
%endrep
%rep 0
 db 9
%endrep
%rep -1
 db 9
%endrep
;;;;
%macro e 1
 db 1
%if %1
%exitmacro
%endif
 db 2
%endmacro
 e 0
 e 1
%exitmacro
%exitrep
;;;;
%macro r 1
 db %1
 r %1
%endmacro
 r 1
%rmacro rr 1
 db %1
%if %1
%assign %%n %1-1
 rr %%n
%endif
%endmacro
 rr 3
;;;;
%push ctx
%define %$a 5
 db %$a
%push inner
 db %$$a
%$l: db 1
 dw %$l
 db %$a
%repl other
%pop inner
%pop other
%pop
%pop
%pop
;;;;
%push a
%push b
%$$x equ 3
 db %$$x
%ifctx b
 db 1
%elifctx a
 db 2
%endif
%ifctx c
 db 3
%else
 db 4
%endif
;;;;
%ifdef a
 db 1
%elifndef a
 db 2
%else
 db 3
%endif
%define a
%ifdef a
 db 4
%endif
%ifdef a b
 db 5
%endif
%if 0
%if bogus
%else
%endif
 db 6
%elif 1
 db 7
%elif 1/0
 db 8
%endif
;;;;
%else
%endif
%elif 1
%if 1
%else
%else
%elif 1
%endif
%if 1
;;;;
%ifidn abc , abc
 db 1
%endif
%ifidn ABC,abc
 db 2
%endif
%ifidni ABC,abc
 db 3
%endif
%ifidn "a",'a'
 db 4
%endif
%ifnidn a b,a  b
 db 5
%endif
%ifidn a
%endif
;;;;
%macro m 2-3
%endmacro
%ifmacro m
 db 1
%endif
%ifmacro m 1
 db 2
%endif
%ifmacro m 2
 db 3
%endif
%ifmacro m 3-*
 db 4
%endif
%ifmacro M 2
 db 5
%endif
%imacro k 1
%endmacro
%ifmacro K 1
 db 6
%endif
%ifmacro 1
%endif
;;;;
%macro t 1
%ifid %1
 db 1
%elifnum %1
 db 2
%elifstr %1
 db 3
%else
 db 4
%endif
%iftoken %1
 db 5
%endif
%ifempty %1
 db 6
%endif
%endmacro
 t abc
 t 12
 t -12
 t "abc"
 t `x`
 t a b
 t
 t {}
 t $
 t 1.5
;;;;
%strlen n 'hello', "ab"
 dw n
%substr s 'hello' 2
 db s
%substr s 'hello' 2,3
 db s
%substr s 'hello' 2,-1
 db s
%substr s 'hello' -3,2
 db s
%substr s 'hello' 0,2
 db s, 1
%substr s 'hello' 9
 db s, 1
%strcat s "a",'b',`\n`
 db s
%defstr d a b  c "q"
 db d
%deftok e 'db 7'
 e
%strlen n
%strcat s a
%substr s 5 1
;;;;
%define %a 1
%define
%define 1 2
%undef
%assign
%strlen
%macro
%macro m
%endmacro
%macro x 1-
%endmacro
%macro y 5-2
%endmacro
%macro z 1 1,2
%endmacro
%rep
%endrep
%rotate 1
%endmacro
%endrep
%bogus
%iffy 1
%endif
%pop 5
%push 5
;;;;
%error hello world
%warning "quoted text"
%note a b c
%define x 5
%error x is x
%fatal stop
 db 1
;;;;
%line 100+1 other.asm
 db x
%line 5
 db y
%line 7 "a b.asm"
 db z
%line 10+0 q
 db w
 db v
# 20 "c.c" 1 2
 db u
%line
%line a
;;;;
%define c(x) %[x]c
%define %[ab]cd 6
 db abcd
%define t(x) x %+ 1
 dw t(0x)
%define j a%+b
 db j
 db 1 %+ 2
%+
 db %+ 1
 db 1 %+
;;;;
%defalias old new
%define new 5
 db old
%define old 6
 db new
%ifdefalias old
 db 1
%endif
%undefalias old
 db new
%ifdef old
 db 2
%endif
;;;;
%clear
 db __?BITS?__
%define a 1
%macro m 0
%endmacro
%clear smacro
 db a
%clear bogus
%unmacro m 0
 m
%unmacro
%unmacro m
