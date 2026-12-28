;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?]
%iftoken ?
one token
%endif
%ifid ?
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?
v

;;;; -E -w+all
%assign v ?
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[??]
%iftoken ??
one token
%endif
%ifid ??
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ??
v

;;;; -E -w+all
%assign v ??
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?a]
%iftoken ?a
one token
%endif
%ifid ?a
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?a
v

;;;; -E -w+all
%assign v ?a
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[a?]
%iftoken a?
one token
%endif
%ifid a?
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v a?
v

;;;; -E -w+all
%assign v a?
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[a?b]
%iftoken a?b
one token
%endif
%ifid a?b
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v a?b
v

;;;; -E -w+all
%assign v a?b
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?1]
%iftoken ?1
one token
%endif
%ifid ?1
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?1
v

;;;; -E -w+all
%assign v ?1
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[1?]
%iftoken 1?
one token
%endif
%ifid 1?
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v 1?
v

;;;; -E -w+all
%assign v 1?
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[1?2:3]
%iftoken 1?2:3
one token
%endif
%ifid 1?2:3
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v 1?2:3
v

;;;; -E -w+all
%assign v 1?2:3
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[? a]
%iftoken ? a
one token
%endif
%ifid ? a
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ? a
v

;;;; -E -w+all
%assign v ? a
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[a ?]
%iftoken a ?
one token
%endif
%ifid a ?
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v a ?
v

;;;; -E -w+all
%assign v a ?
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?.a]
%iftoken ?.a
one token
%endif
%ifid ?.a
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?.a
v

;;;; -E -w+all
%assign v ?.a
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?$a]
%iftoken ?$a
one token
%endif
%ifid ?$a
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?$a
v

;;;; -E -w+all
%assign v ?$a
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?_]
%iftoken ?_
one token
%endif
%ifid ?_
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?_
v

;;;; -E -w+all
%assign v ?_
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?@]
%iftoken ?@
one token
%endif
%ifid ?@
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?@
v

;;;; -E -w+all
%assign v ?@
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[a?:b]
%iftoken a?:b
one token
%endif
%ifid a?:b
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v a?:b
v

;;;; -E -w+all
%assign v a?:b
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[(1)?(2):(3)]
%iftoken (1)?(2):(3)
one token
%endif
%ifid (1)?(2):(3)
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v (1)?(2):(3)
v

;;;; -E -w+all
%assign v (1)?(2):(3)
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[1 ? 2 : 3]
%iftoken 1 ? 2 : 3
one token
%endif
%ifid 1 ? 2 : 3
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v 1 ? 2 : 3
v

;;;; -E -w+all
%assign v 1 ? 2 : 3
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[0?2:3]
%iftoken 0?2:3
one token
%endif
%ifid 0?2:3
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v 0?2:3
v

;;;; -E -w+all
%assign v 0?2:3
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[0?a:b]
%iftoken 0?a:b
one token
%endif
%ifid 0?a:b
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v 0?a:b
v

;;;; -E -w+all
%assign v 0?a:b
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[1?a:b]
%iftoken 1?a:b
one token
%endif
%ifid 1?a:b
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v 1?a:b
v

;;;; -E -w+all
%assign v 1?a:b
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[?:]
%iftoken ?:
one token
%endif
%ifid ?:
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v ?:
v

;;;; -E -w+all
%assign v ?:
v

;;;; -E -w+all
%define a 5
%define b 6
%define ?a 7
%define ? 8
%define a? 9
[a ?b:c]
%iftoken a ?b:c
one token
%endif
%ifid a ?b:c
an id
%endif

;;;; -E -w+all
%define a 5
%define b 6
%assign v a ?b:c
v

;;;; -E -w+all
%assign v a ?b:c
v

;;;; -E -w+all
%assign v 'a'
v

;;;; -E -w+all
%if 'a'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a')
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a'
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a',2
s

;;;; -E -w+all
%assign v "a"
v

;;;; -E -w+all
%if "a"
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval("a")
q

;;;; -E -w+all
%substr s 'abcdefgh' "a"
s

;;;; -E -w+all
%substr s 'abcdefgh' "a",2
s

;;;; -E -w+all
%assign v `a`
v

;;;; -E -w+all
%if `a`
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(`a`)
q

;;;; -E -w+all
%substr s 'abcdefgh' `a`
s

;;;; -E -w+all
%substr s 'abcdefgh' `a`,2
s

;;;; -E -w+all
%assign v 'ab'
v

;;;; -E -w+all
%if 'ab'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('ab')
q

;;;; -E -w+all
%substr s 'abcdefgh' 'ab'
s

;;;; -E -w+all
%substr s 'abcdefgh' 'ab',2
s

;;;; -E -w+all
%assign v `\n`
v

;;;; -E -w+all
%if `\n`
yes
%else
no
%endif

;;;; -E -w+all
%rep `\n`
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' `\n`
s

;;;; -E -w+all
%substr s 'abcdefgh' `\n`,2
s

;;;; -E -w+all
%assign v `\x41`
v

;;;; -E -w+all
%if `\x41`
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(`\x41`)
q

;;;; -E -w+all
%substr s 'abcdefgh' `\x41`
s

;;;; -E -w+all
%substr s 'abcdefgh' `\x41`,2
s

;;;; -E -w+all
%assign v '\n'
v

;;;; -E -w+all
%if '\n'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('\n')
q

;;;; -E -w+all
%substr s 'abcdefgh' '\n'
s

;;;; -E -w+all
%substr s 'abcdefgh' '\n',2
s

;;;; -E -w+all
%assign v ''
v

;;;; -E -w+all
%if ''
yes
%else
no
%endif

;;;; -E -w+all
%rep ''
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' ''
s

;;;; -E -w+all
%substr s 'abcdefgh' '',2
s

;;;; -E -w+all
%assign v ""
v

;;;; -E -w+all
%if ""
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval("")
q

;;;; -E -w+all
%substr s 'abcdefgh' ""
s

;;;; -E -w+all
%substr s 'abcdefgh' "",2
s

;;;; -E -w+all
%assign v ``
v

;;;; -E -w+all
%if ``
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(``)
q

;;;; -E -w+all
%substr s 'abcdefgh' ``
s

;;;; -E -w+all
%substr s 'abcdefgh' ``,2
s

;;;; -E -w+all
%assign v 'a'+1
v

;;;; -E -w+all
%if 'a'+1
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a'+1)
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a'+1
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a'+1,2
s

;;;; -E -w+all
%assign v -'a'
v

;;;; -E -w+all
%if -'a'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(-'a')
q

;;;; -E -w+all
%substr s 'abcdefgh' -'a'
s

;;;; -E -w+all
%substr s 'abcdefgh' -'a',2
s

;;;; -E -w+all
%assign v 'a'=='a'
v

;;;; -E -w+all
%if 'a'=='a'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a'=='a')
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a'=='a'
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a'=='a',2
s

;;;; -E -w+all
%assign v 'a'=="a"
v

;;;; -E -w+all
%if 'a'=="a"
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a'=="a")
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a'=="a"
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a'=="a",2
s

;;;; -E -w+all
%assign v 'a'==`a`
v

;;;; -E -w+all
%if 'a'==`a`
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a'==`a`)
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a'==`a`
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a'==`a`,2
s

;;;; -E -w+all
%assign v 'a'==97
v

;;;; -E -w+all
%if 'a'==97
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a'==97)
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a'==97
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a'==97,2
s

;;;; -E -w+all
%assign v 'abcdefgh'
v

;;;; -E -w+all
%if 'abcdefgh'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('abcdefgh')
q

;;;; -E -w+all
%substr s 'abcdefgh' 'abcdefgh'
s

;;;; -E -w+all
%substr s 'abcdefgh' 'abcdefgh',2
s

;;;; -E -w+all
%assign v 'abcdefghi'
v

;;;; -E -w+all
%if 'abcdefghi'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('abcdefghi')
q

;;;; -E -w+all
%substr s 'abcdefgh' 'abcdefghi'
s

;;;; -E -w+all
%substr s 'abcdefgh' 'abcdefghi',2
s

;;;; -E -w+all
%assign v ('a')
v

;;;; -E -w+all
%if ('a')
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(('a'))
q

;;;; -E -w+all
%substr s 'abcdefgh' ('a')
s

;;;; -E -w+all
%substr s 'abcdefgh' ('a'),2
s

;;;; -E -w+all
%assign v !'a'
v

;;;; -E -w+all
%if !'a'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(!'a')
q

;;;; -E -w+all
%substr s 'abcdefgh' !'a'
s

;;;; -E -w+all
%substr s 'abcdefgh' !'a',2
s

;;;; -E -w+all
%assign v 'a' 'b'
v

;;;; -E -w+all
%if 'a' 'b'
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval('a' 'b')
q

;;;; -E -w+all
%substr s 'abcdefgh' 'a' 'b'
s

;;;; -E -w+all
%substr s 'abcdefgh' 'a' 'b',2
s

;;;; -E -w+all
%assign v %str(a)
v

;;;; -E -w+all
%if %str(a)
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%str(a))
q

;;;; -E -w+all
%substr s 'abcdefgh' %str(a)
s

;;;; -E -w+all
%substr s 'abcdefgh' %str(a),2
s

;;;; -E -w+all
%assign v %str(ab)
v

;;;; -E -w+all
%if %str(ab)
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%str(ab))
q

;;;; -E -w+all
%substr s 'abcdefgh' %str(ab)
s

;;;; -E -w+all
%substr s 'abcdefgh' %str(ab),2
s

;;;; -E -w+all
%assign v %cat('a','b')
v

;;;; -E -w+all
%if %cat('a','b')
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%cat('a','b'))
q

;;;; -E -w+all
%substr s 'abcdefgh' %cat('a','b')
s

;;;; -E -w+all
%substr s 'abcdefgh' %cat('a','b'),2
s

;;;; -E -w+all
%assign v %strcat('a','b')
v

;;;; -E -w+all
%if %strcat('a','b')
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%strcat('a','b'))
q

;;;; -E -w+all
%substr s 'abcdefgh' %strcat('a','b')
s

;;;; -E -w+all
%substr s 'abcdefgh' %strcat('a','b'),2
s

;;;; -E -w+all
%assign v %tok('5')
v

;;;; -E -w+all
%if %tok('5')
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%tok('5'))
q

;;;; -E -w+all
%substr s 'abcdefgh' %tok('5')
s

;;;; -E -w+all
%substr s 'abcdefgh' %tok('5'),2
s

;;;; -E -w+all
%assign v %tok("'a'")
v

;;;; -E -w+all
%if %tok("'a'")
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%tok("'a'"))
q

;;;; -E -w+all
%substr s 'abcdefgh' %tok("'a'")
s

;;;; -E -w+all
%substr s 'abcdefgh' %tok("'a'"),2
s

;;;; -E -w+all
%assign v %strlen('abc')
v

;;;; -E -w+all
%if %strlen('abc')
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%strlen('abc'))
q

;;;; -E -w+all
%substr s 'abcdefgh' %strlen('abc')
s

;;;; -E -w+all
%substr s 'abcdefgh' %strlen('abc'),2
s

;;;; -E -w+all
%assign v %substr('abc',2)
v

;;;; -E -w+all
%if %substr('abc',2)
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%substr('abc',2))
q

;;;; -E -w+all
%substr s 'abcdefgh' %substr('abc',2)
s

;;;; -E -w+all
%substr s 'abcdefgh' %substr('abc',2),2
s

;;;; -E -w+all
%assign v %substr('abc',2)==98
v

;;;; -E -w+all
%if %substr('abc',2)==98
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%substr('abc',2)==98)
q

;;;; -E -w+all
%substr s 'abcdefgh' %substr('abc',2)==98
s

;;;; -E -w+all
%substr s 'abcdefgh' %substr('abc',2)==98,2
s

;;;; -E -w+all
%assign v %chr(97)
v

;;;; -E -w+all
%if %chr(97)
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%chr(97))
q

;;;; -E -w+all
%substr s 'abcdefgh' %chr(97)
s

;;;; -E -w+all
%substr s 'abcdefgh' %chr(97),2
s

;;;; -E -w+all
%assign v %hex(17)
v

;;;; -E -w+all
%if %hex(17)
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%hex(17))
q

;;;; -E -w+all
%substr s 'abcdefgh' %hex(17)
s

;;;; -E -w+all
%substr s 'abcdefgh' %hex(17),2
s

;;;; -E -w+all
%assign v %!Q
v

;;;; -E -w+all
%if %!Q
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(%!Q)
q

;;;; -E -w+all
%substr s 'abcdefgh' %!Q
s

;;;; -E -w+all
%substr s 'abcdefgh' %!Q,2
s

;;;; -E -w+all
%assign v eax
v

;;;; -E -w+all
%if eax
yes
%else
no
%endif

;;;; -E -w+all
%rep eax
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' eax
s

;;;; -E -w+all
%substr s 'abcdefgh' eax,2
s

;;;; -E -w+all
%assign v $eax
v

;;;; -E -w+all
%if $eax
yes
%else
no
%endif

;;;; -E -w+all
%rep $eax
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' $eax
s

;;;; -E -w+all
%substr s 'abcdefgh' $eax,2
s

;;;; -E -w+all
%assign v $eax==eax
v

;;;; -E -w+all
%if $eax==eax
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($eax==eax)
q

;;;; -E -w+all
%substr s 'abcdefgh' $eax==eax
s

;;;; -E -w+all
%substr s 'abcdefgh' $eax==eax,2
s

;;;; -E -w+all
%assign v rax+1
v

;;;; -E -w+all
%if rax+1
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(rax+1)
q

;;;; -E -w+all
%substr s 'abcdefgh' rax+1
s

;;;; -E -w+all
%substr s 'abcdefgh' rax+1,2
s

;;;; -E -w+all
%assign v $foo
v

;;;; -E -w+all
%if $foo
yes
%else
no
%endif

;;;; -E -w+all
%rep $foo
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' $foo
s

;;;; -E -w+all
%substr s 'abcdefgh' $foo,2
s

;;;; -E -w+all
%assign v foo
v

;;;; -E -w+all
%if foo
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(foo)
q

;;;; -E -w+all
%substr s 'abcdefgh' foo
s

;;;; -E -w+all
%substr s 'abcdefgh' foo,2
s

;;;; -E -w+all
%assign v $foo==foo
v

;;;; -E -w+all
%if $foo==foo
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($foo==foo)
q

;;;; -E -w+all
%substr s 'abcdefgh' $foo==foo
s

;;;; -E -w+all
%substr s 'abcdefgh' $foo==foo,2
s

;;;; -E -w+all
%assign v $
v

;;;; -E -w+all
%if $
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($)
q

;;;; -E -w+all
%substr s 'abcdefgh' $
s

;;;; -E -w+all
%substr s 'abcdefgh' $,2
s

;;;; -E -w+all
%assign v $$
v

;;;; -E -w+all
%if $$
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($$)
q

;;;; -E -w+all
%substr s 'abcdefgh' $$
s

;;;; -E -w+all
%substr s 'abcdefgh' $$,2
s

;;;; -E -w+all
%assign v $-$$
v

;;;; -E -w+all
%if $-$$
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($-$$)
q

;;;; -E -w+all
%substr s 'abcdefgh' $-$$
s

;;;; -E -w+all
%substr s 'abcdefgh' $-$$,2
s

;;;; -E -w+all
%assign v $.foo
v

;;;; -E -w+all
%if $.foo
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($.foo)
q

;;;; -E -w+all
%substr s 'abcdefgh' $.foo
s

;;;; -E -w+all
%substr s 'abcdefgh' $.foo,2
s

;;;; -E -w+all
%assign v ..@foo
v

;;;; -E -w+all
%if ..@foo
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(..@foo)
q

;;;; -E -w+all
%substr s 'abcdefgh' ..@foo
s

;;;; -E -w+all
%substr s 'abcdefgh' ..@foo,2
s

;;;; -E -w+all
%assign v $..@foo
v

;;;; -E -w+all
%if $..@foo
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($..@foo)
q

;;;; -E -w+all
%substr s 'abcdefgh' $..@foo
s

;;;; -E -w+all
%substr s 'abcdefgh' $..@foo,2
s

;;;; -E -w+all
%assign v byte
v

;;;; -E -w+all
%if byte
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(byte)
q

;;;; -E -w+all
%substr s 'abcdefgh' byte
s

;;;; -E -w+all
%substr s 'abcdefgh' byte,2
s

;;;; -E -w+all
%assign v $byte
v

;;;; -E -w+all
%if $byte
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($byte)
q

;;;; -E -w+all
%substr s 'abcdefgh' $byte
s

;;;; -E -w+all
%substr s 'abcdefgh' $byte,2
s

;;;; -E -w+all
%assign v byte 5
v

;;;; -E -w+all
%if byte 5
yes
%else
no
%endif

;;;; -E -w+all
%rep byte 5
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' byte 5
s

;;;; -E -w+all
%substr s 'abcdefgh' byte 5,2
s

;;;; -E -w+all
%assign v $5
v

;;;; -E -w+all
%if $5
yes
%else
no
%endif

;;;; -E -w+all
%rep $5
x
%endrep

;;;; -E -w+all
%substr s 'abcdefgh' $5
s

;;;; -E -w+all
%substr s 'abcdefgh' $5,2
s

;;;; -E -w+all
%assign v $5a
v

;;;; -E -w+all
%if $5a
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($5a)
q

;;;; -E -w+all
%substr s 'abcdefgh' $5a
s

;;;; -E -w+all
%substr s 'abcdefgh' $5a,2
s

;;;; -E -w+all
%assign v ptr
v

;;;; -E -w+all
%if ptr
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(ptr)
q

;;;; -E -w+all
%substr s 'abcdefgh' ptr
s

;;;; -E -w+all
%substr s 'abcdefgh' ptr,2
s

;;;; -E -w+all
%assign v seg 5
v

;;;; -E -w+all
%if seg 5
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(seg 5)
q

;;;; -E -w+all
%substr s 'abcdefgh' seg 5
s

;;;; -E -w+all
%substr s 'abcdefgh' seg 5,2
s

;;;; -E -w+all
%assign v $seg 5
v

;;;; -E -w+all
%if $seg 5
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($seg 5)
q

;;;; -E -w+all
%substr s 'abcdefgh' $seg 5
s

;;;; -E -w+all
%substr s 'abcdefgh' $seg 5,2
s

;;;; -E -w+all
%assign v 5 wrt 6
v

;;;; -E -w+all
%if 5 wrt 6
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(5 wrt 6)
q

;;;; -E -w+all
%substr s 'abcdefgh' 5 wrt 6
s

;;;; -E -w+all
%substr s 'abcdefgh' 5 wrt 6,2
s

;;;; -E -w+all
%assign v __?NaN?__
v

;;;; -E -w+all
%if __?NaN?__
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(__?NaN?__)
q

;;;; -E -w+all
%substr s 'abcdefgh' __?NaN?__
s

;;;; -E -w+all
%substr s 'abcdefgh' __?NaN?__,2
s

;;;; -E -w+all
%assign v $__?NaN?__
v

;;;; -E -w+all
%if $__?NaN?__
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($__?NaN?__)
q

;;;; -E -w+all
%substr s 'abcdefgh' $__?NaN?__
s

;;;; -E -w+all
%substr s 'abcdefgh' $__?NaN?__,2
s

;;;; -E -w+all
%assign v {evex}
v

;;;; -E -w+all
%if {evex}
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval({evex})
q

;;;; -E -w+all
%substr s 'abcdefgh' {evex}
s

;;;; -E -w+all
%substr s 'abcdefgh' {evex},2
s

;;;; -E -w+all
%assign v st0
v

;;;; -E -w+all
%if st0
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(st0)
q

;;;; -E -w+all
%substr s 'abcdefgh' st0
s

;;;; -E -w+all
%substr s 'abcdefgh' st0,2
s

;;;; -E -w+all
%assign v $st0
v

;;;; -E -w+all
%if $st0
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval($st0)
q

;;;; -E -w+all
%substr s 'abcdefgh' $st0
s

;;;; -E -w+all
%substr s 'abcdefgh' $st0,2
s

;;;; -E -w+all
%assign v strict 5
v

;;;; -E -w+all
%if strict 5
yes
%else
no
%endif

;;;; -E -w+all
%define q %eval(strict 5)
q

;;;; -E -w+all
%substr s 'abcdefgh' strict 5
s

;;;; -E -w+all
%substr s 'abcdefgh' strict 5,2
s

;;;; -E -w+all
%assign v 
x

;;;; -E -w+all
%if 
x
%endif

;;;; -E -w+all
%rep 
x
%endrep

;;;; -E -w+all
%assign v %eval()
x

;;;; -E -w+all
%line 
x

;;;; -E -w+all
%rotate 
x

;;;; -E -w+all
%arg 
x

;;;; -E -w+all
%substr s 'abc' 
x

;;;; -E -w+all
%error 
x

;;;; -E -w+all
%assign v 1
x

;;;; -E -w+all
%if 1
x
%endif

;;;; -E -w+all
%rep 1
x
%endrep

;;;; -E -w+all
%assign v %eval(1)
x

;;;; -E -w+all
%line 1
x

;;;; -E -w+all
%rotate 1
x

;;;; -E -w+all
%arg 1
x

;;;; -E -w+all
%substr s 'abc' 1
x

;;;; -E -w+all
%error 1
x

;;;; -E -w+all
%assign v 1 
x

;;;; -E -w+all
%if 1 
x
%endif

;;;; -E -w+all
%rep 1 
x
%endrep

;;;; -E -w+all
%assign v %eval(1 )
x

;;;; -E -w+all
%line 1 
x

;;;; -E -w+all
%rotate 1 
x

;;;; -E -w+all
%arg 1 
x

;;;; -E -w+all
%substr s 'abc' 1 
x

;;;; -E -w+all
%error 1 
x

;;;; -E -w+all
%assign v 1 +
x

;;;; -E -w+all
%if 1 +
x
%endif

;;;; -E -w+all
%rep 1 +
x
%endrep

;;;; -E -w+all
%assign v %eval(1 +)
x

;;;; -E -w+all
%line 1 +
x

;;;; -E -w+all
%rotate 1 +
x

;;;; -E -w+all
%arg 1 +
x

;;;; -E -w+all
%substr s 'abc' 1 +
x

;;;; -E -w+all
%error 1 +
x

;;;; -E -w+all
%assign v (1
x

;;;; -E -w+all
%if (1
x
%endif

;;;; -E -w+all
%rep (1
x
%endrep

;;;; -E -w+all
%assign v %eval((1)
x

;;;; -E -w+all
%line (1
x

;;;; -E -w+all
%rotate (1
x

;;;; -E -w+all
%arg (1
x

;;;; -E -w+all
%substr s 'abc' (1
x

;;;; -E -w+all
%error (1
x

;;;; -E -w+all
%assign v 1)
x

;;;; -E -w+all
%if 1)
x
%endif

;;;; -E -w+all
%rep 1)
x
%endrep

;;;; -E -w+all
%assign v %eval(1))
x

;;;; -E -w+all
%line 1)
x

;;;; -E -w+all
%rotate 1)
x

;;;; -E -w+all
%arg 1)
x

;;;; -E -w+all
%substr s 'abc' 1)
x

;;;; -E -w+all
%error 1)
x

;;;; -E -w+all
%assign v +
x

;;;; -E -w+all
%if +
x
%endif

;;;; -E -w+all
%rep +
x
%endrep

;;;; -E -w+all
%assign v %eval(+)
x

;;;; -E -w+all
%line +
x

;;;; -E -w+all
%rotate +
x

;;;; -E -w+all
%arg +
x

;;;; -E -w+all
%substr s 'abc' +
x

;;;; -E -w+all
%error +
x

;;;; -E -w+all
%assign v 1 2
x

;;;; -E -w+all
%if 1 2
x
%endif

;;;; -E -w+all
%rep 1 2
x
%endrep

;;;; -E -w+all
%assign v %eval(1 2)
x

;;;; -E -w+all
%line 1 2
x

;;;; -E -w+all
%rotate 1 2
x

;;;; -E -w+all
%arg 1 2
x

;;;; -E -w+all
%substr s 'abc' 1 2
x

;;;; -E -w+all
%error 1 2
x

;;;; -E -w+all
%assign v 1,2
x

;;;; -E -w+all
%if 1,2
x
%endif

;;;; -E -w+all
%rep 1,2
x
%endrep

;;;; -E -w+all
%assign v %eval(1,2)
x

;;;; -E -w+all
%line 1,2
x

;;;; -E -w+all
%rotate 1,2
x

;;;; -E -w+all
%arg 1,2
x

;;;; -E -w+all
%substr s 'abc' 1,2
x

;;;; -E -w+all
%error 1,2
x

;;;; -E -w+all
%assign v 1 ;x
x

;;;; -E -w+all
%if 1 ;x
x
%endif

;;;; -E -w+all
%rep 1 ;x
x
%endrep

;;;; -E -w+all
%assign v %eval(1 ;x)
x

;;;; -E -w+all
%line 1 ;x
x

;;;; -E -w+all
%rotate 1 ;x
x

;;;; -E -w+all
%arg 1 ;x
x

;;;; -E -w+all
%substr s 'abc' 1 ;x
x

;;;; -E -w+all
%error 1 ;x
x

;;;; -E -w+all
%assign v (
x

;;;; -E -w+all
%if (
x
%endif

;;;; -E -w+all
%rep (
x
%endrep

;;;; -E -w+all
%assign v %eval(()
x

;;;; -E -w+all
%line (
x

;;;; -E -w+all
%rotate (
x

;;;; -E -w+all
%arg (
x

;;;; -E -w+all
%substr s 'abc' (
x

;;;; -E -w+all
%error (
x

;;;; -E -w+all
%assign v )
x

;;;; -E -w+all
%if )
x
%endif

;;;; -E -w+all
%rep )
x
%endrep

;;;; -E -w+all
%assign v %eval())
x

;;;; -E -w+all
%line )
x

;;;; -E -w+all
%rotate )
x

;;;; -E -w+all
%arg )
x

;;;; -E -w+all
%substr s 'abc' )
x

;;;; -E -w+all
%error )
x

;;;; -E -w+all
%assign v 1+(2
x

;;;; -E -w+all
%if 1+(2
x
%endif

;;;; -E -w+all
%rep 1+(2
x
%endrep

;;;; -E -w+all
%assign v %eval(1+(2)
x

;;;; -E -w+all
%line 1+(2
x

;;;; -E -w+all
%rotate 1+(2
x

;;;; -E -w+all
%arg 1+(2
x

;;;; -E -w+all
%substr s 'abc' 1+(2
x

;;;; -E -w+all
%error 1+(2
x

;;;; -E -w+all
%assign v -
x

;;;; -E -w+all
%if -
x
%endif

;;;; -E -w+all
%rep -
x
%endrep

;;;; -E -w+all
%assign v %eval(-)
x

;;;; -E -w+all
%line -
x

;;;; -E -w+all
%rotate -
x

;;;; -E -w+all
%arg -
x

;;;; -E -w+all
%substr s 'abc' -
x

;;;; -E -w+all
%error -
x
