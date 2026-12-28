;;;; -E -w+all
%push one
%define %$a 1
%push two
%define %$a 2
%push three
%define %$a 3
%$a %$$a %$$$a
%define %$$a 4
%define %$$$b 5
%$a %$$a %$$$a %$b %$$b %$$$b
%pop three
%$a %$$a %$b %$$b
%pop
%$a %$b
%pop one
;;;; -E -w+all
%push one
%push two
%$$$a
%$$$$a
%define %$$$b 1
%ifdef %$$$b
%endif
;;;; -E -w+all
%push one
%$$a
%$a
%pop
%$a
%define %$b
;;;; -E -w+all
%push one
%push two
%pop one
%pop two
%pop
%pop
;;;; -E -w+all
%push
%push
%ifctx
%endif
%repl name
%ifctx name
yes
%else
no
%endif
%ifctx NAME
yes
%else
no
%endif
%pop
%ifctx name
yes
%else
no
%endif
%ifnctx name
yes
%endif
;;;; -E -w+all
%repl name
;;;; -E -w+all
%push one
%$label: nop
jmp %$label
%push two
%$label: nop
jmp %$$label
%$$other: nop
%pop
%$label %$other
;;;; -E -w+all
%define a 1
%define b(x) 2
%define b(x,y) 3
%macro m 0
M
%endmacro
%macro m 1
M%1
%endmacro
%push one
%define %$c 4
a b(1) b(1,2)
m
m 1
%$c
%clear
a b(1) b(1,2)
m
m 1
%$c
%ifdef a
yes
%endif
%ifmacro m
yes
%endif
;;;; -E -w+all
%define a 1
%macro m 0
M
%endmacro
%defalias c a
%push one
%define %$c 4
%clear define
a c
m
%$c
%define a 5
a c
%clear macro
a
m
%$c
%clear defalias
c
%clear global define
a %$c
%define a 6
%clear context define
a %$c
%clear all
a
;;;; -E -w+all
%clear nothing
%clear global, context
;;;; -E -w+all
%define a 1
%define A 2
%idefine b 3
a A b B
%undef a
a A b B
%undef B
a A b B
%undef A
%undef A
%undef never
a A b B
%define a 4
%idefine a 5
a A
%undef a
a A
;;;; -E -w+all
%idefine a 5
%define a 4
a A
%undef a
a A
%define f(x) x
f(1) a A
%xdefine a a
a
%assign n 1
%rep 5
%assign n n*2
%define t %+ n n
%undef t
%endrep
n t
;;;; -E -w+all
%if 0
%error hidden
%foo
%{
%else
%warning shown
%elif 1
%endif
%if 1
%elif 1/0
%error hidden
%endif
%if 0
%if 1/0
%elif 2/0
%else
%else
%endif
%endif
;;;; -f bin -w+all
%macro inner 1
%warning in
db %1
%endmacro
%macro outer 1
inner %1
%warning out
db %1
%endmacro
outer nothing
inner nothing
%macro hidden 1.nolist
inner %1
%warning hid
db %1
%endmacro
hidden nothing
%rep 2
outer nothing
%endrep
