;;;; -E
%define Foo(x,y) [%?] x y
%macro bar 0-1
in %? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %? end
%pop
;;;; -E
%idefine Foo [%?]
%imacro bar 1+
in %? end %?
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%??] x y
%macro bar 0-1
in %?? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %?? end
%pop
;;;; -E
%idefine Foo [%??]
%imacro bar 1+
in %?? end %??
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%*?] x y
%macro bar 0-1
in %*? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %*? end
%pop
;;;; -E
%idefine Foo [%*?]
%imacro bar 1+
in %*? end %*?
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%*??] x y
%macro bar 0-1
in %*?? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %*?? end
%pop
;;;; -E
%idefine Foo [%*??]
%imacro bar 1+
in %*?? end %*??
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%???] x y
%macro bar 0-1
in %??? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %??? end
%pop
;;;; -E
%idefine Foo [%???]
%imacro bar 1+
in %??? end %???
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%*???] x y
%macro bar 0-1
in %*??? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %*??? end
%pop
;;;; -E
%idefine Foo [%*???]
%imacro bar 1+
in %*??? end %*???
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%*] x y
%macro bar 0-1
in %* end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %* end
%pop
;;;; -E
%idefine Foo [%*]
%imacro bar 1+
in %* end %*
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%*x] x y
%macro bar 0-1
in %*x end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %*x end
%pop
;;;; -E
%idefine Foo [%*x]
%imacro bar 1+
in %*x end %*x
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%!] x y
%macro bar 0-1
in %! end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %! end
%pop
;;;; -E
%idefine Foo [%!]
%imacro bar 1+
in %! end %!
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%$] x y
%macro bar 0-1
in %$ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %$ end
%pop
;;;; -E
%idefine Foo [%$]
%imacro bar 1+
in %$ end %$
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%$$] x y
%macro bar 0-1
in %$$ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %$$ end
%pop
;;;; -E
%idefine Foo [%$$]
%imacro bar 1+
in %$$ end %$$
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%$x] x y
%macro bar 0-1
in %$x end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %$x end
%pop
;;;; -E
%idefine Foo [%$x]
%imacro bar 1+
in %$x end %$x
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%$$x] x y
%macro bar 0-1
in %$$x end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %$$x end
%pop
;;;; -E
%idefine Foo [%$$x]
%imacro bar 1+
in %$$x end %$$x
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%!PATHNONE] x y
%macro bar 0-1
in %!PATHNONE end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %!PATHNONE end
%pop
;;;; -E
%idefine Foo [%!PATHNONE]
%imacro bar 1+
in %!PATHNONE end %!PATHNONE
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%!'NONE X'] x y
%macro bar 0-1
in %!'NONE X' end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %!'NONE X' end
%pop
;;;; -E
%idefine Foo [%!'NONE X']
%imacro bar 1+
in %!'NONE X' end %!'NONE X'
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%!"NONE"] x y
%macro bar 0-1
in %!"NONE" end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %!"NONE" end
%pop
;;;; -E
%idefine Foo [%!"NONE"]
%imacro bar 1+
in %!"NONE" end %!"NONE"
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%!NONE?] x y
%macro bar 0-1
in %!NONE? end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %!NONE? end
%pop
;;;; -E
%idefine Foo [%!NONE?]
%imacro bar 1+
in %!NONE? end %!NONE?
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%,] x y
%macro bar 0-1
in %, end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %, end
%pop
;;;; -E
%idefine Foo [%,]
%imacro bar 1+
in %, end %,
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%,,] x y
%macro bar 0-1
in %,, end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %,, end
%pop
;;;; -E
%idefine Foo [%,,]
%imacro bar 1+
in %,, end %,,
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%%] x y
%macro bar 0-1
in %% end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %% end
%pop
;;;; -E
%idefine Foo [%%]
%imacro bar 1+
in %% end %%
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%%x] x y
%macro bar 0-1
in %%x end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %%x end
%pop
;;;; -E
%idefine Foo [%%x]
%imacro bar 1+
in %%x end %%x
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%%%] x y
%macro bar 0-1
in %%% end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %%% end
%pop
;;;; -E
%idefine Foo [%%%]
%imacro bar 1+
in %%% end %%%
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%+] x y
%macro bar 0-1
in %+ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %+ end
%pop
;;;; -E
%idefine Foo [%+]
%imacro bar 1+
in %+ end %+
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%++] x y
%macro bar 0-1
in %++ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %++ end
%pop
;;;; -E
%idefine Foo [%++]
%imacro bar 1+
in %++ end %++
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%-] x y
%macro bar 0-1
in %- end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %- end
%pop
;;;; -E
%idefine Foo [%-]
%imacro bar 1+
in %- end %-
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%-1] x y
%macro bar 0-1
in %-1 end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %-1 end
%pop
;;;; -E
%idefine Foo [%-1]
%imacro bar 1+
in %-1 end %-1
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%:] x y
%macro bar 0-1
in %: end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %: end
%pop
;;;; -E
%idefine Foo [%:]
%imacro bar 1+
in %: end %:
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%1] x y
%macro bar 0-1
in %1 end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %1 end
%pop
;;;; -E
%idefine Foo [%1]
%imacro bar 1+
in %1 end %1
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{?}] x y
%macro bar 0-1
in %{?} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{?} end
%pop
;;;; -E
%idefine Foo [%{?}]
%imacro bar 1+
in %{?} end %{?}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{??}] x y
%macro bar 0-1
in %{??} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{??} end
%pop
;;;; -E
%idefine Foo [%{??}]
%imacro bar 1+
in %{??} end %{??}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{*?}] x y
%macro bar 0-1
in %{*?} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{*?} end
%pop
;;;; -E
%idefine Foo [%{*?}]
%imacro bar 1+
in %{*?} end %{*?}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{*??}] x y
%macro bar 0-1
in %{*??} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{*??} end
%pop
;;;; -E
%idefine Foo [%{*??}]
%imacro bar 1+
in %{*??} end %{*??}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{???}] x y
%macro bar 0-1
in %{???} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{???} end
%pop
;;;; -E
%idefine Foo [%{???}]
%imacro bar 1+
in %{???} end %{???}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{*???}] x y
%macro bar 0-1
in %{*???} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{*???} end
%pop
;;;; -E
%idefine Foo [%{*???}]
%imacro bar 1+
in %{*???} end %{*???}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{*}] x y
%macro bar 0-1
in %{*} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{*} end
%pop
;;;; -E
%idefine Foo [%{*}]
%imacro bar 1+
in %{*} end %{*}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{!}] x y
%macro bar 0-1
in %{!} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{!} end
%pop
;;;; -E
%idefine Foo [%{!}]
%imacro bar 1+
in %{!} end %{!}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{$}] x y
%macro bar 0-1
in %{$} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{$} end
%pop
;;;; -E
%idefine Foo [%{$}]
%imacro bar 1+
in %{$} end %{$}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{$x}] x y
%macro bar 0-1
in %{$x} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{$x} end
%pop
;;;; -E
%idefine Foo [%{$x}]
%imacro bar 1+
in %{$x} end %{$x}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{%}] x y
%macro bar 0-1
in %{%} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{%} end
%pop
;;;; -E
%idefine Foo [%{%}]
%imacro bar 1+
in %{%} end %{%}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{%x}] x y
%macro bar 0-1
in %{%x} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{%x} end
%pop
;;;; -E
%idefine Foo [%{%x}]
%imacro bar 1+
in %{%x} end %{%x}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{,}] x y
%macro bar 0-1
in %{,} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{,} end
%pop
;;;; -E
%idefine Foo [%{,}]
%imacro bar 1+
in %{,} end %{,}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{+}] x y
%macro bar 0-1
in %{+} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{+} end
%pop
;;;; -E
%idefine Foo [%{+}]
%imacro bar 1+
in %{+} end %{+}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{ }] x y
%macro bar 0-1
in %{ } end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{ } end
%pop
;;;; -E
%idefine Foo [%{ }]
%imacro bar 1+
in %{ } end %{ }
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{}] x y
%macro bar 0-1
in %{} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{} end
%pop
;;;; -E
%idefine Foo [%{}]
%imacro bar 1+
in %{} end %{}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{(}] x y
%macro bar 0-1
in %{(} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{(} end
%pop
;;;; -E
%idefine Foo [%{(}]
%imacro bar 1+
in %{(} end %{(}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{)}] x y
%macro bar 0-1
in %{)} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{)} end
%pop
;;;; -E
%idefine Foo [%{)}]
%imacro bar 1+
in %{)} end %{)}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{#}] x y
%macro bar 0-1
in %{#} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{#} end
%pop
;;;; -E
%idefine Foo [%{#}]
%imacro bar 1+
in %{#} end %{#}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{x y}] x y
%macro bar 0-1
in %{x y} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{x y} end
%pop
;;;; -E
%idefine Foo [%{x y}]
%imacro bar 1+
in %{x y} end %{x y}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{'a'}] x y
%macro bar 0-1
in %{'a'} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{'a'} end
%pop
;;;; -E
%idefine Foo [%{'a'}]
%imacro bar 1+
in %{'a'} end %{'a'}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{"a"}] x y
%macro bar 0-1
in %{"a"} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{"a"} end
%pop
;;;; -E
%idefine Foo [%{"a"}]
%imacro bar 1+
in %{"a"} end %{"a"}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{`a`}] x y
%macro bar 0-1
in %{`a`} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{`a`} end
%pop
;;;; -E
%idefine Foo [%{`a`}]
%imacro bar 1+
in %{`a`} end %{`a`}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{&}] x y
%macro bar 0-1
in %{&} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{&} end
%pop
;;;; -E
%idefine Foo [%{&}]
%imacro bar 1+
in %{&} end %{&}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%{&&}] x y
%macro bar 0-1
in %{&&} end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %{&&} end
%pop
;;;; -E
%idefine Foo [%{&&}]
%imacro bar 1+
in %{&&} end %{&&}
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%#] x y
%macro bar 0-1
in %# end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %# end
%pop
;;;; -E
%idefine Foo [%#]
%imacro bar 1+
in %# end %#
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%(] x y
%macro bar 0-1
in %( end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %( end
%pop
;;;; -E
%idefine Foo [%(]
%imacro bar 1+
in %( end %(
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%)] x y
%macro bar 0-1
in %) end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %) end
%pop
;;;; -E
%idefine Foo [%)]
%imacro bar 1+
in %) end %)
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%=] x y
%macro bar 0-1
in %= end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %= end
%pop
;;;; -E
%idefine Foo [%=]
%imacro bar 1+
in %= end %=
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%&] x y
%macro bar 0-1
in %& end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %& end
%pop
;;;; -E
%idefine Foo [%&]
%imacro bar 1+
in %& end %&
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%~] x y
%macro bar 0-1
in %~ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %~ end
%pop
;;;; -E
%idefine Foo [%~]
%imacro bar 1+
in %~ end %~
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%@] x y
%macro bar 0-1
in %@ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %@ end
%pop
;;;; -E
%idefine Foo [%@]
%imacro bar 1+
in %@ end %@
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%.] x y
%macro bar 0-1
in %. end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %. end
%pop
;;;; -E
%idefine Foo [%.]
%imacro bar 1+
in %. end %.
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%_] x y
%macro bar 0-1
in %_ end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %_ end
%pop
;;;; -E
%idefine Foo [%_]
%imacro bar 1+
in %_ end %_
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%é] x y
%macro bar 0-1
in %é end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %é end
%pop
;;;; -E
%idefine Foo [%é]
%imacro bar 1+
in %é end %é
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%;] x y
%macro bar 0-1
in %; end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %; end
%pop
;;;; -E
%idefine Foo [%;]
%imacro bar 1+
in %; end %;
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%<] x y
%macro bar 0-1
in %< end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %< end
%pop
;;;; -E
%idefine Foo [%<]
%imacro bar 1+
in %< end %<
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%'a'] x y
%macro bar 0-1
in %'a' end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %'a' end
%pop
;;;; -E
%idefine Foo [%'a']
%imacro bar 1+
in %'a' end %'a'
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%"a"] x y
%macro bar 0-1
in %"a" end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %"a" end
%pop
;;;; -E
%idefine Foo [%"a"]
%imacro bar 1+
in %"a" end %"a"
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define Foo(x,y) [%`a`] x y
%macro bar 0-1
in %`a` end
%endmacro
%push c
%define $x 5
foo
Foo(1,2)
Bar
bar
BAR 7
out %`a` end
%pop
;;;; -E
%idefine Foo [%`a`]
%imacro bar 1+
in %`a` end %`a`
%endmacro
foo FOO Foo
Bar 1,2
BAR 7
;;;; -E
%define One 5
%defstr a one two
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%idefstr Aa one two
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%deftok a 'one+two'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%ideftok Aa 'one+two'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%strcat a 'x','y'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%istrcat Aa 'x','y'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%strlen a 'xyz'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%istrlen Aa 'xyz'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%substr a 'xyz' 2,1
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%isubstr Aa 'xyz' 2,1
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%pathsearch a 'none.inc'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%ipathsearch Aa 'none.inc'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%xdefine a One
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%ixdefine Aa One
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%iassign Aa One+1
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%assign a One+1
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%idefine Aa(x) x+One
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%defalias a One
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%idefalias Aa One
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%strcat (a) 'x'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%define One 5
%strlen(a) 'x'
%define One 6
a A aa Aa AA
a(1) aa(1) Aa(1)
;;;; -E
%rmacro m 1
%if %1
d%1
m %1-1
%endif
%endmacro
m 3
M 2
%irmacro Mm 1
%if %1
e%1
mm %1-1
%endif
%endmacro
MM 3
;;;; -E
%define a 1
%defalias b a
%aliases off
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%define a 1
%defalias b a
%aliases on
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%define a 1
%defalias b a
%aliases
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%define a 1
%defalias b a
%aliases x
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%define a 1
%defalias b a
%aliases 0
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%define a 1
%defalias b a
%aliases 1
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%define a 1
%defalias b a
%aliases off
%aliases on
b
%define b 2
a b
%undefalias b
b
%ifdef b
yes
%endif
%ifdefalias b
alias
%endif
;;;; -E
%require 'none.inc'
after
;;;; -f bin
%require 'none.inc'
nop
;;;; -E
%require none.inc
after
;;;; -f bin
%require none.inc
nop
;;;; -E
%require
after
;;;; -f bin
%require
nop
;;;; -E
%include 'none.inc'
after
;;;; -f bin
%include 'none.inc'
nop
;;;; -E
%include
after
;;;; -f bin
%include
nop
;;;; -E
%depend 'x'
after
;;;; -f bin
%depend 'x'
nop
;;;; -E
%depend(x)
after
;;;; -f bin
%depend(x)
nop
;;;; -E
%null x
after
;;;; -f bin
%null x
nop
;;;; -E
%null(x)
after
;;;; -f bin
%null(x)
nop
;;;; -E
%strlen('abc')
after
;;;; -f bin
%strlen('abc')
nop
;;;; -E
%strcat('a','b')
after
;;;; -f bin
%strcat('a','b')
nop
;;;; -E
%substr('abc',2)
after
;;;; -f bin
%substr('abc',2)
nop
;;;; -E
%pathsearch('x')
after
;;;; -f bin
%pathsearch('x')
nop
;;;; -E
x %strlen('abc') y
after
;;;; -f bin
x %strlen('abc') y
nop
;;;; -E
x %strcat('a','b') y
after
;;;; -f bin
x %strcat('a','b') y
nop
;;;; -E
x %null(5) y
after
;;;; -f bin
x %null(5) y
nop
;;;; -E
x %strlen 'a' y
after
;;;; -f bin
x %strlen 'a' y
nop
;;;; -E
%defstr(x)
after
;;;; -f bin
%defstr(x)
nop
;;;; -E
x %defstr(a) y
after
;;;; -f bin
x %defstr(a) y
nop
;;;; -E
%unknown(x)
after
;;;; -f bin
%unknown(x)
nop
;;;; -E
%unknown x
after
;;;; -f bin
%unknown x
nop
;;;; -E
x %unknown(x) y
after
;;;; -f bin
x %unknown(x) y
nop
;;;; -E
x %unknown y
after
;;;; -f bin
x %unknown y
nop
