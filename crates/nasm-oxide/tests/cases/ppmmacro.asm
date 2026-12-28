;;;; -E -w+all
%macro none 0
<%0>
%endmacro
%macro one 1
<%0|%1>
%endmacro
%macro two 2
<%0|%1|%2>
%endmacro
%macro range 1-3
<%0|%1|%2|%3>
%endmacro
%macro defs 1-3 b, c
<%0|%1|%2|%3>
%endmacro
%macro some 1-4 b, c
<%0|%1|%2|%3|%4>
%endmacro
%macro star 1-*
<%0|%1|%2|%3|%4>
%endmacro
%macro rest 1+
<%0|%1>
%endmacro
%macro rest2 2+
<%0|%1|%2>
%endmacro
%macro restdef 1-2+ x, y
<%0|%1|%2>
%endmacro
none
one 1
one { 1 }
one {1,2}
one {{1}}
one {{1},{2}}
one { {1} , 2 }
two 1,2
two 1 , 2
two {1},{2}
two {1} , {2}
two { 1 , 2 }, 3 
range 1
range 1,2
range 1,2,3
defs 1
defs 1,2
defs 1,2,3
some 1
some 1,2
some 1,2,3
some 1,2,3,4
star 1
star 1,2,3,4,5,6
rest 1
rest 1,2,3
rest  1 , 2 , 3 
rest {1,2},3
rest2 1,2
rest2 1,2,3
rest2 1, 2 , 3
restdef 1
restdef 1,2
restdef 1,2,3
;;;; -E -w+all
%macro one 1
<%0|%1>
%endmacro
%macro two 2
<%0|%1|%2>
%endmacro
%macro zero 0-2
<%0|%1|%2>
%endmacro
%macro defs 1-3 b, c
<%0|%1|%2|%3>
%endmacro
%macro zerodef 0-2 a, b
<%0|%1|%2>
%endmacro
%macro star 0-*
<%0|%1|%2>
%endmacro
%macro rest 1+
<%0|%1>
%endmacro
%macro rest2 1-2+
<%0|%1|%2>
%endmacro
one 1,
one 1 ,
one {1},
one {1} , 
one ,
one  
two 1,
two 1,2,
two ,
two ,,
two 1,,
zero
zero 
zero ,
zero ,,
zero 1,
zero 1,2,
defs ,
defs 1,
defs 1,2,
defs 1,2,3,
defs 1,,
defs 1,,3
zerodef
zerodef 
zerodef ,
zerodef 1,
zerodef 1,2,
star
star 
star ,
star 1,
star 1,2,
rest 1,
rest 1,2,
rest ,
rest2 1,
rest2 1,2,
rest2 1,2,3,
one {}
two {},{}
two {},
;;;; -E -w+all
%pragma preproc sane_empty_expansion true
%macro one 1
<%0|%1>
%endmacro
%macro two 2
<%0|%1|%2>
%endmacro
%macro zero 0-2
<%0|%1|%2>
%endmacro
%macro defs 1-3 b, c
<%0|%1|%2|%3>
%endmacro
one 1
one 1,
two 1,
two 1,2,
two ,
zero
zero ,
zero 1,
defs 1,
defs 1,2,
defs 1,2,3,
one {}
;;;; -E -w+all
%define empty
%macro one 1
<%0|%1>
%endmacro
%macro two 2
<%0|%1|%2>
%endmacro
%macro defs 0-2 a, b
<%0|%1|%2>
%endmacro
one empty
two empty,empty
two 1,empty
defs empty
defs 1,empty
;;;; -E -w+all
%macro one 1
<%0|%1>
%endmacro
one {1
;;;; -E -w+all
%macro one 1
<%0|%1>
%endmacro
one {1}2
one {1} 2
one {1}{2}
one 1{2}
one 1}
;;;; -E -w+all
%macro name 1
<A%1>
%endmacro
%macro NAME 1
<B%1>
%endmacro
%macro Name 2
<C%1%2>
%endmacro
%imacro other 1
<D%1>
%endmacro
%macro OTHER 2
<E%1%2>
%endmacro
name 1
NAME 1
Name 1
Name 1,2
name 1,2
nAME 1
other 1
OTHER 1
Other 1
OTHER 1,2
other 1,2
;;;; -E -w+all
%macro self 1
<%1>
self %1, 2
self %1
%endmacro
%macro self 2
[%1%2]
self 3
self 4,5
%endmacro
self 1
self 1,2
;;;; -E -w+all
%macro mov 2
<%1|%2>
mov %1, %2
%endmacro
%macro add 1-2 5
add %1, %2
%endmacro
mov eax, 1
add eax
add eax, 2
add eax, 2, 3
;;;; -E -w+all
%macro one 1
%00 <%0|%1>
%endmacro
%macro lab 0
%00: nop
%endmacro
%macro nolab 0
nop
%endmacro
a: one 1
b one 2
c : one 3
d	: 	one 4
e:one 5
f: lab
g lab
h: nolab
i nolab
j: nothing
k nothing 1
l:
lab
one one 1
;;;; -E -w+all
%macro q 1
%? %?? %1
%endmacro
%imacro iq 1
%? %?? %1
%endmacro
q 1
iq 1
IQ 2
Iq 3
;;;; -E -w+all
%? %??
%1
%%a
%0
%00
%{1:2}
%+1
%-1
;;;; -E -w+all
%macro cc 1
j%1 a
j%-1 b
j%+1 c
%endmacro
cc e
cc NE
cc cxz
cc ecxz
cc rcxz
cc q
cc e 
cc { ne }
cc {e x}
cc {e,x}
cc {}
cc 1
;;;; -E -w+all
%macro r 1-*
<%{1:1}> <%{1:-1}> <%{-1:1}> <%{2:3}> <%{3:2}> <%{-2:-1}>
%endmacro
%macro rot 1-*
%rotate 1
<%{1:-1}> <%1>
%rotate -2
<%{1:-1}> <%1>
%rotate 0
%rotate 100
<%{1:-1}> <%1>
%endmacro
r 1,2,3
r {1,2}, 3 , 4 
r 1,2
r 1
rot 1,2,3
rot 1
;;;; -E -w+all
%macro d1 1-2 a, b, c
%1 %2
%endmacro
%macro d2 1-2+ a, b, c
%1 %2
%endmacro
%macro d3 2-1
%1
%endmacro
%macro d4 1-3 a,
<%1|%2|%3>
%endmacro
%macro d5 1-3 {a,b}, { c }
<%1|%2|%3>
%endmacro
%macro d6 0-1 a
<%1>
%endmacro
d1 1
d2 1
d3 1
d4 1
d5 1
d6
;;;; -E -w+all
%macro same 1
A
%endmacro
%macro same 1
B
%endmacro
%macro same 0-2
C
%endmacro
%macro same 3-*
D
%endmacro
%macro same 5
E
%endmacro
same
same 1
same 1,2
same 1,2,3
same 1,2,3,4,5
%unmacro same 1
same 1
%unmacro same 0-2
same 1
%unmacro same 7
same 1,2,3
%unmacro same 3-*
same 1,2,3
;;;; -E -w+all
%macro bad 1-*
<%{0:1}> <%{1:0}> <%{1:9}> <%{9:1}> <%{-9:1}> <%{1:-9}>
%endmacro
bad 1,2
;;;; -E -w+all
%macro cc 1
j%1 a
j%-1 b
j%+1 c
%endmacro
%macro cp 1
j%+1 c
%endmacro
cc e
cc NE
cc e 
cc  ne 
cp cxz
cp ECXZ
cp rcxz
