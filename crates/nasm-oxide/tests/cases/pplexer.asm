;;;; -E -w+all
%{?}
%{?} foo
  %{?} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{?}] [%{?}%+a] [%{?}a] [a%{?}]

;;;; -E -w+all
%iftoken %{?}
one token
%else
other count
%endif
%ifid %{?}
an id
%endif
%ifnum %{?}
a number
%endif
%ifempty %{?}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{?}] [a%{?}] [%{?}a]
%endmacro
m 1

;;;; -E -w+all
%{??}
%{??} foo
  %{??} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{??}] [%{??}%+a] [%{??}a] [a%{??}]

;;;; -E -w+all
%iftoken %{??}
one token
%else
other count
%endif
%ifid %{??}
an id
%endif
%ifnum %{??}
a number
%endif
%ifempty %{??}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{??}] [a%{??}] [%{??}a]
%endmacro
m 1

;;;; -E -w+all
%{???}
%{???} foo
  %{???} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{???}] [%{???}%+a] [%{???}a] [a%{???}]

;;;; -E -w+all
%iftoken %{???}
one token
%else
other count
%endif
%ifid %{???}
an id
%endif
%ifnum %{???}
a number
%endif
%ifempty %{???}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{???}] [a%{???}] [%{???}a]
%endmacro
m 1

;;;; -E -w+all
%{?a}
%{?a} foo
  %{?a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{?a}] [%{?a}%+a] [%{?a}a] [a%{?a}]

;;;; -E -w+all
%iftoken %{?a}
one token
%else
other count
%endif
%ifid %{?a}
an id
%endif
%ifnum %{?a}
a number
%endif
%ifempty %{?a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{?a}] [a%{?a}] [%{?a}a]
%endmacro
m 1

;;;; -E -w+all
%{?1}
%{?1} foo
  %{?1} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{?1}] [%{?1}%+a] [%{?1}a] [a%{?1}]

;;;; -E -w+all
%iftoken %{?1}
one token
%else
other count
%endif
%ifid %{?1}
an id
%endif
%ifnum %{?1}
a number
%endif
%ifempty %{?1}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{?1}] [a%{?1}] [%{?1}a]
%endmacro
m 1

;;;; -E -w+all
%{*}
%{*} foo
  %{*} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{*}] [%{*}%+a] [%{*}a] [a%{*}]

;;;; -E -w+all
%iftoken %{*}
one token
%else
other count
%endif
%ifid %{*}
an id
%endif
%ifnum %{*}
a number
%endif
%ifempty %{*}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{*}] [a%{*}] [%{*}a]
%endmacro
m 1

;;;; -E -w+all
%{*a}
%{*a} foo
  %{*a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{*a}] [%{*a}%+a] [%{*a}a] [a%{*a}]

;;;; -E -w+all
%iftoken %{*a}
one token
%else
other count
%endif
%ifid %{*a}
an id
%endif
%ifnum %{*a}
a number
%endif
%ifempty %{*a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{*a}] [a%{*a}] [%{*a}a]
%endmacro
m 1

;;;; -E -w+all
%{*?}
%{*?} foo
  %{*?} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{*?}] [%{*?}%+a] [%{*?}a] [a%{*?}]

;;;; -E -w+all
%iftoken %{*?}
one token
%else
other count
%endif
%ifid %{*?}
an id
%endif
%ifnum %{*?}
a number
%endif
%ifempty %{*?}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{*?}] [a%{*?}] [%{*?}a]
%endmacro
m 1

;;;; -E -w+all
%{*??}
%{*??} foo
  %{*??} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{*??}] [%{*??}%+a] [%{*??}a] [a%{*??}]

;;;; -E -w+all
%iftoken %{*??}
one token
%else
other count
%endif
%ifid %{*??}
an id
%endif
%ifnum %{*??}
a number
%endif
%ifempty %{*??}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{*??}] [a%{*??}] [%{*??}a]
%endmacro
m 1

;;;; -E -w+all
%{*???}
%{*???} foo
  %{*???} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{*???}] [%{*???}%+a] [%{*???}a] [a%{*???}]

;;;; -E -w+all
%iftoken %{*???}
one token
%else
other count
%endif
%ifid %{*???}
an id
%endif
%ifnum %{*???}
a number
%endif
%ifempty %{*???}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{*???}] [a%{*???}] [%{*???}a]
%endmacro
m 1

;;;; -E -w+all
%{*?a}
%{*?a} foo
  %{*?a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{*?a}] [%{*?a}%+a] [%{*?a}a] [a%{*?a}]

;;;; -E -w+all
%iftoken %{*?a}
one token
%else
other count
%endif
%ifid %{*?a}
an id
%endif
%ifnum %{*?a}
a number
%endif
%ifempty %{*?a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{*?a}] [a%{*?a}] [%{*?a}a]
%endmacro
m 1

;;;; -E -w+all
%{**}
%{**} foo
  %{**} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{**}] [%{**}%+a] [%{**}a] [a%{**}]

;;;; -E -w+all
%iftoken %{**}
one token
%else
other count
%endif
%ifid %{**}
an id
%endif
%ifnum %{**}
a number
%endif
%ifempty %{**}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{**}] [a%{**}] [%{**}a]
%endmacro
m 1

;;;; -E -w+all
%{!}
%{!} foo
  %{!} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{!}] [%{!}%+a] [%{!}a] [a%{!}]

;;;; -E -w+all
%iftoken %{!}
one token
%else
other count
%endif
%ifid %{!}
an id
%endif
%ifnum %{!}
a number
%endif
%ifempty %{!}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{!}] [a%{!}] [%{!}a]
%endmacro
m 1

;;;; -E -w+all
%{!a}
%{!a} foo
  %{!a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{!a}] [%{!a}%+a] [%{!a}a] [a%{!a}]

;;;; -E -w+all
%iftoken %{!a}
one token
%else
other count
%endif
%ifid %{!a}
an id
%endif
%ifnum %{!a}
a number
%endif
%ifempty %{!a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{!a}] [a%{!a}] [%{!a}a]
%endmacro
m 1

;;;; -E -w+all
%{$}
%{$} foo
  %{$} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{$}] [%{$}%+a] [%{$}a] [a%{$}]

;;;; -E -w+all
%iftoken %{$}
one token
%else
other count
%endif
%ifid %{$}
an id
%endif
%ifnum %{$}
a number
%endif
%ifempty %{$}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{$}] [a%{$}] [%{$}a]
%endmacro
m 1

;;;; -E -w+all
%{$a}
%{$a} foo
  %{$a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{$a}] [%{$a}%+a] [%{$a}a] [a%{$a}]

;;;; -E -w+all
%iftoken %{$a}
one token
%else
other count
%endif
%ifid %{$a}
an id
%endif
%ifnum %{$a}
a number
%endif
%ifempty %{$a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{$a}] [a%{$a}] [%{$a}a]
%endmacro
m 1

;;;; -E -w+all
%{$$}
%{$$} foo
  %{$$} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{$$}] [%{$$}%+a] [%{$$}a] [a%{$$}]

;;;; -E -w+all
%iftoken %{$$}
one token
%else
other count
%endif
%ifid %{$$}
an id
%endif
%ifnum %{$$}
a number
%endif
%ifempty %{$$}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{$$}] [a%{$$}] [%{$$}a]
%endmacro
m 1

;;;; -E -w+all
%{$$a}
%{$$a} foo
  %{$$a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{$$a}] [%{$$a}%+a] [%{$$a}a] [a%{$$a}]

;;;; -E -w+all
%iftoken %{$$a}
one token
%else
other count
%endif
%ifid %{$$a}
an id
%endif
%ifnum %{$$a}
a number
%endif
%ifempty %{$$a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{$$a}] [a%{$$a}] [%{$$a}a]
%endmacro
m 1

;;;; -E -w+all
%{,}
%{,} foo
  %{,} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{,}] [%{,}%+a] [%{,}a] [a%{,}]

;;;; -E -w+all
%iftoken %{,}
one token
%else
other count
%endif
%ifid %{,}
an id
%endif
%ifnum %{,}
a number
%endif
%ifempty %{,}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{,}] [a%{,}] [%{,}a]
%endmacro
m 1

;;;; -E -w+all
%{,a}
%{,a} foo
  %{,a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{,a}] [%{,a}%+a] [%{,a}a] [a%{,a}]

;;;; -E -w+all
%iftoken %{,a}
one token
%else
other count
%endif
%ifid %{,a}
an id
%endif
%ifnum %{,a}
a number
%endif
%ifempty %{,a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{,a}] [a%{,a}] [%{,a}a]
%endmacro
m 1

;;;; -E -w+all
%{,,}
%{,,} foo
  %{,,} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{,,}] [%{,,}%+a] [%{,,}a] [a%{,,}]

;;;; -E -w+all
%iftoken %{,,}
one token
%else
other count
%endif
%ifid %{,,}
an id
%endif
%ifnum %{,,}
a number
%endif
%ifempty %{,,}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{,,}] [a%{,,}] [%{,,}a]
%endmacro
m 1

;;;; -E -w+all
%{'a'}
%{'a'} foo
  %{'a'} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{'a'}] [%{'a'}%+a] [%{'a'}a] [a%{'a'}]

;;;; -E -w+all
%iftoken %{'a'}
one token
%else
other count
%endif
%ifid %{'a'}
an id
%endif
%ifnum %{'a'}
a number
%endif
%ifempty %{'a'}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{'a'}] [a%{'a'}] [%{'a'}a]
%endmacro
m 1

;;;; -E -w+all
%{"a"}
%{"a"} foo
  %{"a"} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{"a"}] [%{"a"}%+a] [%{"a"}a] [a%{"a"}]

;;;; -E -w+all
%iftoken %{"a"}
one token
%else
other count
%endif
%ifid %{"a"}
an id
%endif
%ifnum %{"a"}
a number
%endif
%ifempty %{"a"}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{"a"}] [a%{"a"}] [%{"a"}a]
%endmacro
m 1

;;;; -E -w+all
%{`a`}
%{`a`} foo
  %{`a`} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{`a`}] [%{`a`}%+a] [%{`a`}a] [a%{`a`}]

;;;; -E -w+all
%iftoken %{`a`}
one token
%else
other count
%endif
%ifid %{`a`}
an id
%endif
%ifnum %{`a`}
a number
%endif
%ifempty %{`a`}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{`a`}] [a%{`a`}] [%{`a`}a]
%endmacro
m 1

;;;; -E -w+all
%{''}
%{''} foo
  %{''} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{''}] [%{''}%+a] [%{''}a] [a%{''}]

;;;; -E -w+all
%iftoken %{''}
one token
%else
other count
%endif
%ifid %{''}
an id
%endif
%ifnum %{''}
a number
%endif
%ifempty %{''}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{''}] [a%{''}] [%{''}a]
%endmacro
m 1

;;;; -E -w+all
%{~}
%{~} foo
  %{~} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{~}] [%{~}%+a] [%{~}a] [a%{~}]

;;;; -E -w+all
%iftoken %{~}
one token
%else
other count
%endif
%ifid %{~}
an id
%endif
%ifnum %{~}
a number
%endif
%ifempty %{~}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{~}] [a%{~}] [%{~}a]
%endmacro
m 1

;;;; -E -w+all
%{~~}
%{~~} foo
  %{~~} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{~~}] [%{~~}%+a] [%{~~}a] [a%{~~}]

;;;; -E -w+all
%iftoken %{~~}
one token
%else
other count
%endif
%ifid %{~~}
an id
%endif
%ifnum %{~~}
a number
%endif
%ifempty %{~~}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{~~}] [a%{~~}] [%{~~}a]
%endmacro
m 1

;;;; -E -w+all
%{~a}
%{~a} foo
  %{~a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{~a}] [%{~a}%+a] [%{~a}a] [a%{~a}]

;;;; -E -w+all
%iftoken %{~a}
one token
%else
other count
%endif
%ifid %{~a}
an id
%endif
%ifnum %{~a}
a number
%endif
%ifempty %{~a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{~a}] [a%{~a}] [%{~a}a]
%endmacro
m 1

;;;; -E -w+all
%{#}
%{#} foo
  %{#} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{#}] [%{#}%+a] [%{#}a] [a%{#}]

;;;; -E -w+all
%iftoken %{#}
one token
%else
other count
%endif
%ifid %{#}
an id
%endif
%ifnum %{#}
a number
%endif
%ifempty %{#}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{#}] [a%{#}] [%{#}a]
%endmacro
m 1

;;;; -E -w+all
%{#a}
%{#a} foo
  %{#a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{#a}] [%{#a}%+a] [%{#a}a] [a%{#a}]

;;;; -E -w+all
%iftoken %{#a}
one token
%else
other count
%endif
%ifid %{#a}
an id
%endif
%ifnum %{#a}
a number
%endif
%ifempty %{#a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{#a}] [a%{#a}] [%{#a}a]
%endmacro
m 1

;;;; -E -w+all
%{.}
%{.} foo
  %{.} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{.}] [%{.}%+a] [%{.}a] [a%{.}]

;;;; -E -w+all
%iftoken %{.}
one token
%else
other count
%endif
%ifid %{.}
an id
%endif
%ifnum %{.}
a number
%endif
%ifempty %{.}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{.}] [a%{.}] [%{.}a]
%endmacro
m 1

;;;; -E -w+all
%{.a}
%{.a} foo
  %{.a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{.a}] [%{.a}%+a] [%{.a}a] [a%{.a}]

;;;; -E -w+all
%iftoken %{.a}
one token
%else
other count
%endif
%ifid %{.a}
an id
%endif
%ifnum %{.a}
a number
%endif
%ifempty %{.a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{.a}] [a%{.a}] [%{.a}a]
%endmacro
m 1

;;;; -E -w+all
%{..}
%{..} foo
  %{..} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{..}] [%{..}%+a] [%{..}a] [a%{..}]

;;;; -E -w+all
%iftoken %{..}
one token
%else
other count
%endif
%ifid %{..}
an id
%endif
%ifnum %{..}
a number
%endif
%ifempty %{..}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{..}] [a%{..}] [%{..}a]
%endmacro
m 1

;;;; -E -w+all
%{..@a}
%{..@a} foo
  %{..@a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{..@a}] [%{..@a}%+a] [%{..@a}a] [a%{..@a}]

;;;; -E -w+all
%iftoken %{..@a}
one token
%else
other count
%endif
%ifid %{..@a}
an id
%endif
%ifnum %{..@a}
a number
%endif
%ifempty %{..@a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{..@a}] [a%{..@a}] [%{..@a}a]
%endmacro
m 1

;;;; -E -w+all
%{@}
%{@} foo
  %{@} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{@}] [%{@}%+a] [%{@}a] [a%{@}]

;;;; -E -w+all
%iftoken %{@}
one token
%else
other count
%endif
%ifid %{@}
an id
%endif
%ifnum %{@}
a number
%endif
%ifempty %{@}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{@}] [a%{@}] [%{@}a]
%endmacro
m 1

;;;; -E -w+all
%{@a}
%{@a} foo
  %{@a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{@a}] [%{@a}%+a] [%{@a}a] [a%{@a}]

;;;; -E -w+all
%iftoken %{@a}
one token
%else
other count
%endif
%ifid %{@a}
an id
%endif
%ifnum %{@a}
a number
%endif
%ifempty %{@a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{@a}] [a%{@a}] [%{@a}a]
%endmacro
m 1

;;;; -E -w+all
%{=}
%{=} foo
  %{=} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{=}] [%{=}%+a] [%{=}a] [a%{=}]

;;;; -E -w+all
%iftoken %{=}
one token
%else
other count
%endif
%ifid %{=}
an id
%endif
%ifnum %{=}
a number
%endif
%ifempty %{=}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{=}] [a%{=}] [%{=}a]
%endmacro
m 1

;;;; -E -w+all
%{==}
%{==} foo
  %{==} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{==}] [%{==}%+a] [%{==}a] [a%{==}]

;;;; -E -w+all
%iftoken %{==}
one token
%else
other count
%endif
%ifid %{==}
an id
%endif
%ifnum %{==}
a number
%endif
%ifempty %{==}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{==}] [a%{==}] [%{==}a]
%endmacro
m 1

;;;; -E -w+all
%{a}
%{a} foo
  %{a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{a}] [%{a}%+a] [%{a}a] [a%{a}]

;;;; -E -w+all
%iftoken %{a}
one token
%else
other count
%endif
%ifid %{a}
an id
%endif
%ifnum %{a}
a number
%endif
%ifempty %{a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{a}] [a%{a}] [%{a}a]
%endmacro
m 1

;;;; -E -w+all
%{1}
%{1} foo
  %{1} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{1}] [%{1}%+a] [%{1}a] [a%{1}]

;;;; -E -w+all
%iftoken %{1}
one token
%else
other count
%endif
%ifid %{1}
an id
%endif
%ifnum %{1}
a number
%endif
%ifempty %{1}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{1}] [a%{1}] [%{1}a]
%endmacro
m 1

;;;; -E -w+all
%{1a}
%{1a} foo
  %{1a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{1a}] [%{1a}%+a] [%{1a}a] [a%{1a}]

;;;; -E -w+all
%iftoken %{1a}
one token
%else
other count
%endif
%ifid %{1a}
an id
%endif
%ifnum %{1a}
a number
%endif
%ifempty %{1a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{1a}] [a%{1a}] [%{1a}a]
%endmacro
m 1

;;;; -E -w+all
%{+}
%{+} foo
  %{+} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{+}] [%{+}%+a] [%{+}a] [a%{+}]

;;;; -E -w+all
%iftoken %{+}
one token
%else
other count
%endif
%ifid %{+}
an id
%endif
%ifnum %{+}
a number
%endif
%ifempty %{+}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{+}] [a%{+}] [%{+}a]
%endmacro
m 1

;;;; -E -w+all
%{+1}
%{+1} foo
  %{+1} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{+1}] [%{+1}%+a] [%{+1}a] [a%{+1}]

;;;; -E -w+all
%iftoken %{+1}
one token
%else
other count
%endif
%ifid %{+1}
an id
%endif
%ifnum %{+1}
a number
%endif
%ifempty %{+1}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{+1}] [a%{+1}] [%{+1}a]
%endmacro
m 1

;;;; -E -w+all
%{+a}
%{+a} foo
  %{+a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{+a}] [%{+a}%+a] [%{+a}a] [a%{+a}]

;;;; -E -w+all
%iftoken %{+a}
one token
%else
other count
%endif
%ifid %{+a}
an id
%endif
%ifnum %{+a}
a number
%endif
%ifempty %{+a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{+a}] [a%{+a}] [%{+a}a]
%endmacro
m 1

;;;; -E -w+all
%{-}
%{-} foo
  %{-} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{-}] [%{-}%+a] [%{-}a] [a%{-}]

;;;; -E -w+all
%iftoken %{-}
one token
%else
other count
%endif
%ifid %{-}
an id
%endif
%ifnum %{-}
a number
%endif
%ifempty %{-}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{-}] [a%{-}] [%{-}a]
%endmacro
m 1

;;;; -E -w+all
%{-1}
%{-1} foo
  %{-1} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{-1}] [%{-1}%+a] [%{-1}a] [a%{-1}]

;;;; -E -w+all
%iftoken %{-1}
one token
%else
other count
%endif
%ifid %{-1}
an id
%endif
%ifnum %{-1}
a number
%endif
%ifempty %{-1}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{-1}] [a%{-1}] [%{-1}a]
%endmacro
m 1

;;;; -E -w+all
%{-a}
%{-a} foo
  %{-a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{-a}] [%{-a}%+a] [%{-a}a] [a%{-a}]

;;;; -E -w+all
%iftoken %{-a}
one token
%else
other count
%endif
%ifid %{-a}
an id
%endif
%ifnum %{-a}
a number
%endif
%ifempty %{-a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{-a}] [a%{-a}] [%{-a}a]
%endmacro
m 1

;;;; -E -w+all
%{:}
%{:} foo
  %{:} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{:}] [%{:}%+a] [%{:}a] [a%{:}]

;;;; -E -w+all
%iftoken %{:}
one token
%else
other count
%endif
%ifid %{:}
an id
%endif
%ifnum %{:}
a number
%endif
%ifempty %{:}
empty
%endif

;;;; -E -w+all
%{:a}
%{:a} foo
  %{:a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{:a}] [%{:a}%+a] [%{:a}a] [a%{:a}]

;;;; -E -w+all
%iftoken %{:a}
one token
%else
other count
%endif
%ifid %{:a}
an id
%endif
%ifnum %{:a}
a number
%endif
%ifempty %{:a}
empty
%endif

;;;; -E -w+all
%{:1}
%{:1} foo
  %{:1} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{:1}] [%{:1}%+a] [%{:1}a] [a%{:1}]

;;;; -E -w+all
%iftoken %{:1}
one token
%else
other count
%endif
%ifid %{:1}
an id
%endif
%ifnum %{:1}
a number
%endif
%ifempty %{:1}
empty
%endif

;;;; -E -w+all
%{%}
%{%} foo
  %{%} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{%}] [%{%}%+a] [%{%}a] [a%{%}]

;;;; -E -w+all
%iftoken %{%}
one token
%else
other count
%endif
%ifid %{%}
an id
%endif
%ifnum %{%}
a number
%endif
%ifempty %{%}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{%}] [a%{%}] [%{%}a]
%endmacro
m 1

;;;; -E -w+all
%{%a}
%{%a} foo
  %{%a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{%a}] [%{%a}%+a] [%{%a}a] [a%{%a}]

;;;; -E -w+all
%iftoken %{%a}
one token
%else
other count
%endif
%ifid %{%a}
an id
%endif
%ifnum %{%a}
a number
%endif
%ifempty %{%a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{%a}] [a%{%a}] [%{%a}a]
%endmacro
m 1

;;;; -E -w+all
%{%%}
%{%%} foo
  %{%%} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{%%}] [%{%%}%+a] [%{%%}a] [a%{%%}]

;;;; -E -w+all
%iftoken %{%%}
one token
%else
other count
%endif
%ifid %{%%}
an id
%endif
%ifnum %{%%}
a number
%endif
%ifempty %{%%}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{%%}] [a%{%%}] [%{%%}a]
%endmacro
m 1

;;;; -E -w+all
%{&}
%{&} foo
  %{&} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{&}] [%{&}%+a] [%{&}a] [a%{&}]

;;;; -E -w+all
%iftoken %{&}
one token
%else
other count
%endif
%ifid %{&}
an id
%endif
%ifnum %{&}
a number
%endif
%ifempty %{&}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{&}] [a%{&}] [%{&}a]
%endmacro
m 1

;;;; -E -w+all
%{&&}
%{&&} foo
  %{&&} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{&&}] [%{&&}%+a] [%{&&}a] [a%{&&}]

;;;; -E -w+all
%iftoken %{&&}
one token
%else
other count
%endif
%ifid %{&&}
an id
%endif
%ifnum %{&&}
a number
%endif
%ifempty %{&&}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{&&}] [a%{&&}] [%{&&}a]
%endmacro
m 1

;;;; -E -w+all
%{/a}
%{/a} foo
  %{/a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{/a}] [%{/a}%+a] [%{/a}a] [a%{/a}]

;;;; -E -w+all
%iftoken %{/a}
one token
%else
other count
%endif
%ifid %{/a}
an id
%endif
%ifnum %{/a}
a number
%endif
%ifempty %{/a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{/a}] [a%{/a}] [%{/a}a]
%endmacro
m 1

;;;; -E -w+all
%{_}
%{_} foo
  %{_} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{_}] [%{_}%+a] [%{_}a] [a%{_}]

;;;; -E -w+all
%iftoken %{_}
one token
%else
other count
%endif
%ifid %{_}
an id
%endif
%ifnum %{_}
a number
%endif
%ifempty %{_}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{_}] [a%{_}] [%{_}a]
%endmacro
m 1

;;;; -E -w+all
%{_a}
%{_a} foo
  %{_a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{_a}] [%{_a}%+a] [%{_a}a] [a%{_a}]

;;;; -E -w+all
%iftoken %{_a}
one token
%else
other count
%endif
%ifid %{_a}
an id
%endif
%ifnum %{_a}
a number
%endif
%ifempty %{_a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{_a}] [a%{_a}] [%{_a}a]
%endmacro
m 1

;;;; -E -w+all
%{ a}
%{ a} foo
  %{ a} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{ a}] [%{ a}%+a] [%{ a}a] [a%{ a}]

;;;; -E -w+all
%iftoken %{ a}
one token
%else
other count
%endif
%ifid %{ a}
an id
%endif
%ifnum %{ a}
a number
%endif
%ifempty %{ a}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{ a}] [a%{ a}] [%{ a}a]
%endmacro
m 1

;;;; -E -w+all
%{ }
%{ } foo
  %{ } foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{ }] [%{ }%+a] [%{ }a] [a%{ }]

;;;; -E -w+all
%iftoken %{ }
one token
%else
other count
%endif
%ifid %{ }
an id
%endif
%ifnum %{ }
a number
%endif
%ifempty %{ }
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{ }] [a%{ }] [%{ }a]
%endmacro
m 1

;;;; -E -w+all
%{a b}
%{a b} foo
  %{a b} foo

;;;; -E -w+all
%define a 5
%define foo 7
[a%+%{a b}] [%{a b}%+a] [%{a b}a] [a%{a b}]

;;;; -E -w+all
%iftoken %{a b}
one token
%else
other count
%endif
%ifid %{a b}
an id
%endif
%ifnum %{a b}
a number
%endif
%ifempty %{a b}
empty
%endif

;;;; -E -w+all
%macro m 1+
[%{a b}] [a%{a b}] [%{a b}a]
%endmacro
m 1

;;;; -E -w+all
%iftoken 1.
one token
%else
other count
%endif
%ifnum 1.
a number
%endif
%ifid 1.
an id
%endif
%ifidn 1.,1.
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.] [a1.] [1.%+5] [5%+1.] (1.)

;;;; -E -w+all
%iftoken 1..
one token
%else
other count
%endif
%ifnum 1..
a number
%endif
%ifid 1..
an id
%endif
%ifidn 1..,1..
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1..] [a1..] [1..%+5] [5%+1..] (1..)

;;;; -E -w+all
%iftoken 1.5
one token
%else
other count
%endif
%ifnum 1.5
a number
%endif
%ifid 1.5
an id
%endif
%ifidn 1.5,1.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5] [a1.5] [1.5%+5] [5%+1.5] (1.5)

;;;; -E -w+all
%iftoken 1.5.5
one token
%else
other count
%endif
%ifnum 1.5.5
a number
%endif
%ifid 1.5.5
an id
%endif
%ifidn 1.5.5,1.5.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5.5] [a1.5.5] [1.5.5%+5] [5%+1.5.5] (1.5.5)

;;;; -E -w+all
%iftoken 1.5.
one token
%else
other count
%endif
%ifnum 1.5.
a number
%endif
%ifid 1.5.
an id
%endif
%ifidn 1.5.,1.5.
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5.] [a1.5.] [1.5.%+5] [5%+1.5.] (1.5.)

;;;; -E -w+all
%iftoken 1._5
one token
%else
other count
%endif
%ifnum 1._5
a number
%endif
%ifid 1._5
an id
%endif
%ifidn 1._5,1._5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1._5] [a1._5] [1._5%+5] [5%+1._5] (1._5)

;;;; -E -w+all
%iftoken 1.__5
one token
%else
other count
%endif
%ifnum 1.__5
a number
%endif
%ifid 1.__5
an id
%endif
%ifidn 1.__5,1.__5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.__5] [a1.__5] [1.__5%+5] [5%+1.__5] (1.__5)

;;;; -E -w+all
%iftoken 1._
one token
%else
other count
%endif
%ifnum 1._
a number
%endif
%ifid 1._
an id
%endif
%ifidn 1._,1._
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1._] [a1._] [1._%+5] [5%+1._] (1._)

;;;; -E -w+all
%iftoken 1._e5
one token
%else
other count
%endif
%ifnum 1._e5
a number
%endif
%ifid 1._e5
an id
%endif
%ifidn 1._e5,1._e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1._e5] [a1._e5] [1._e5%+5] [5%+1._e5] (1._e5)

;;;; -E -w+all
%iftoken 1._p3
one token
%else
other count
%endif
%ifnum 1._p3
a number
%endif
%ifid 1._p3
an id
%endif
%ifidn 1._p3,1._p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1._p3] [a1._p3] [1._p3%+5] [5%+1._p3] (1._p3)

;;;; -E -w+all
%iftoken 1._a
one token
%else
other count
%endif
%ifnum 1._a
a number
%endif
%ifid 1._a
an id
%endif
%ifidn 1._a,1._a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1._a] [a1._a] [1._a%+5] [5%+1._a] (1._a)

;;;; -E -w+all
%iftoken 1.e5
one token
%else
other count
%endif
%ifnum 1.e5
a number
%endif
%ifid 1.e5
an id
%endif
%ifidn 1.e5,1.e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.e5] [a1.e5] [1.e5%+5] [5%+1.e5] (1.e5)

;;;; -E -w+all
%iftoken 1.e+5
one token
%else
other count
%endif
%ifnum 1.e+5
a number
%endif
%ifid 1.e+5
an id
%endif
%ifidn 1.e+5,1.e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.e+5] [a1.e+5] [1.e+5%+5] [5%+1.e+5] (1.e+5)

;;;; -E -w+all
%iftoken 1.e-5
one token
%else
other count
%endif
%ifnum 1.e-5
a number
%endif
%ifid 1.e-5
an id
%endif
%ifidn 1.e-5,1.e-5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.e-5] [a1.e-5] [1.e-5%+5] [5%+1.e-5] (1.e-5)

;;;; -E -w+all
%iftoken 1.E5
one token
%else
other count
%endif
%ifnum 1.E5
a number
%endif
%ifid 1.E5
an id
%endif
%ifidn 1.E5,1.E5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.E5] [a1.E5] [1.E5%+5] [5%+1.E5] (1.E5)

;;;; -E -w+all
%iftoken 1.E+5
one token
%else
other count
%endif
%ifnum 1.E+5
a number
%endif
%ifid 1.E+5
an id
%endif
%ifidn 1.E+5,1.E+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.E+5] [a1.E+5] [1.E+5%+5] [5%+1.E+5] (1.E+5)

;;;; -E -w+all
%iftoken 1.e
one token
%else
other count
%endif
%ifnum 1.e
a number
%endif
%ifid 1.e
an id
%endif
%ifidn 1.e,1.e
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.e] [a1.e] [1.e%+5] [5%+1.e] (1.e)

;;;; -E -w+all
%iftoken 1.p3
one token
%else
other count
%endif
%ifnum 1.p3
a number
%endif
%ifid 1.p3
an id
%endif
%ifidn 1.p3,1.p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.p3] [a1.p3] [1.p3%+5] [5%+1.p3] (1.p3)

;;;; -E -w+all
%iftoken 1.p+3
one token
%else
other count
%endif
%ifnum 1.p+3
a number
%endif
%ifid 1.p+3
an id
%endif
%ifidn 1.p+3,1.p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.p+3] [a1.p+3] [1.p+3%+5] [5%+1.p+3] (1.p+3)

;;;; -E -w+all
%iftoken 1.P3
one token
%else
other count
%endif
%ifnum 1.P3
a number
%endif
%ifid 1.P3
an id
%endif
%ifidn 1.P3,1.P3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.P3] [a1.P3] [1.P3%+5] [5%+1.P3] (1.P3)

;;;; -E -w+all
%iftoken 1.P-3
one token
%else
other count
%endif
%ifnum 1.P-3
a number
%endif
%ifid 1.P-3
an id
%endif
%ifidn 1.P-3,1.P-3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.P-3] [a1.P-3] [1.P-3%+5] [5%+1.P-3] (1.P-3)

;;;; -E -w+all
%iftoken 1.p
one token
%else
other count
%endif
%ifnum 1.p
a number
%endif
%ifid 1.p
an id
%endif
%ifidn 1.p,1.p
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.p] [a1.p] [1.p%+5] [5%+1.p] (1.p)

;;;; -E -w+all
%iftoken 1.a
one token
%else
other count
%endif
%ifnum 1.a
a number
%endif
%ifid 1.a
an id
%endif
%ifidn 1.a,1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.a] [a1.a] [1.a%+5] [5%+1.a] (1.a)

;;;; -E -w+all
%iftoken 1.f
one token
%else
other count
%endif
%ifnum 1.f
a number
%endif
%ifid 1.f
an id
%endif
%ifidn 1.f,1.f
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.f] [a1.f] [1.f%+5] [5%+1.f] (1.f)

;;;; -E -w+all
%iftoken 1.b
one token
%else
other count
%endif
%ifnum 1.b
a number
%endif
%ifid 1.b
an id
%endif
%ifidn 1.b,1.b
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.b] [a1.b] [1.b%+5] [5%+1.b] (1.b)

;;;; -E -w+all
%iftoken 1e5
one token
%else
other count
%endif
%ifnum 1e5
a number
%endif
%ifid 1e5
an id
%endif
%ifidn 1e5,1e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e5] [a1e5] [1e5%+5] [5%+1e5] (1e5)

;;;; -E -w+all
%iftoken 1e+5
one token
%else
other count
%endif
%ifnum 1e+5
a number
%endif
%ifid 1e+5
an id
%endif
%ifidn 1e+5,1e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e+5] [a1e+5] [1e+5%+5] [5%+1e+5] (1e+5)

;;;; -E -w+all
%iftoken 1e-5
one token
%else
other count
%endif
%ifnum 1e-5
a number
%endif
%ifid 1e-5
an id
%endif
%ifidn 1e-5,1e-5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e-5] [a1e-5] [1e-5%+5] [5%+1e-5] (1e-5)

;;;; -E -w+all
%iftoken 1E+5
one token
%else
other count
%endif
%ifnum 1E+5
a number
%endif
%ifid 1E+5
an id
%endif
%ifidn 1E+5,1E+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1E+5] [a1E+5] [1E+5%+5] [5%+1E+5] (1E+5)

;;;; -E -w+all
%iftoken 1e
one token
%else
other count
%endif
%ifnum 1e
a number
%endif
%ifid 1e
an id
%endif
%ifidn 1e,1e
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e] [a1e] [1e%+5] [5%+1e] (1e)

;;;; -E -w+all
%iftoken 1e+
one token
%else
other count
%endif
%ifnum 1e+
a number
%endif
%ifid 1e+
an id
%endif
%ifidn 1e+,1e+
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e+] [a1e+] [1e+%+5] [5%+1e+] (1e+)

;;;; -E -w+all
%iftoken 1e+a
one token
%else
other count
%endif
%ifnum 1e+a
a number
%endif
%ifid 1e+a
an id
%endif
%ifidn 1e+a,1e+a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e+a] [a1e+a] [1e+a%+5] [5%+1e+a] (1e+a)

;;;; -E -w+all
%iftoken 1e5e5
one token
%else
other count
%endif
%ifnum 1e5e5
a number
%endif
%ifid 1e5e5
an id
%endif
%ifidn 1e5e5,1e5e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e5e5] [a1e5e5] [1e5e5%+5] [5%+1e5e5] (1e5e5)

;;;; -E -w+all
%iftoken 1e5e+5
one token
%else
other count
%endif
%ifnum 1e5e+5
a number
%endif
%ifid 1e5e+5
an id
%endif
%ifidn 1e5e+5,1e5e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e5e+5] [a1e5e+5] [1e5e+5%+5] [5%+1e5e+5] (1e5e+5)

;;;; -E -w+all
%iftoken 1e5.5
one token
%else
other count
%endif
%ifnum 1e5.5
a number
%endif
%ifid 1e5.5
an id
%endif
%ifidn 1e5.5,1e5.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e5.5] [a1e5.5] [1e5.5%+5] [5%+1e5.5] (1e5.5)

;;;; -E -w+all
%iftoken 1p3
one token
%else
other count
%endif
%ifnum 1p3
a number
%endif
%ifid 1p3
an id
%endif
%ifidn 1p3,1p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p3] [a1p3] [1p3%+5] [5%+1p3] (1p3)

;;;; -E -w+all
%iftoken 1p+3
one token
%else
other count
%endif
%ifnum 1p+3
a number
%endif
%ifid 1p+3
an id
%endif
%ifidn 1p+3,1p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p+3] [a1p+3] [1p+3%+5] [5%+1p+3] (1p+3)

;;;; -E -w+all
%iftoken 1P3
one token
%else
other count
%endif
%ifnum 1P3
a number
%endif
%ifid 1P3
an id
%endif
%ifidn 1P3,1P3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1P3] [a1P3] [1P3%+5] [5%+1P3] (1P3)

;;;; -E -w+all
%iftoken 1P-3
one token
%else
other count
%endif
%ifnum 1P-3
a number
%endif
%ifid 1P-3
an id
%endif
%ifidn 1P-3,1P-3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1P-3] [a1P-3] [1P-3%+5] [5%+1P-3] (1P-3)

;;;; -E -w+all
%iftoken 1p
one token
%else
other count
%endif
%ifnum 1p
a number
%endif
%ifid 1p
an id
%endif
%ifidn 1p,1p
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p] [a1p] [1p%+5] [5%+1p] (1p)

;;;; -E -w+all
%iftoken 1p+
one token
%else
other count
%endif
%ifnum 1p+
a number
%endif
%ifid 1p+
an id
%endif
%ifidn 1p+,1p+
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p+] [a1p+] [1p+%+5] [5%+1p+] (1p+)

;;;; -E -w+all
%iftoken 1p3p+3
one token
%else
other count
%endif
%ifnum 1p3p+3
a number
%endif
%ifid 1p3p+3
an id
%endif
%ifidn 1p3p+3,1p3p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p3p+3] [a1p3p+3] [1p3p+3%+5] [5%+1p3p+3] (1p3p+3)

;;;; -E -w+all
%iftoken 1p3e+5
one token
%else
other count
%endif
%ifnum 1p3e+5
a number
%endif
%ifid 1p3e+5
an id
%endif
%ifidn 1p3e+5,1p3e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p3e+5] [a1p3e+5] [1p3e+5%+5] [5%+1p3e+5] (1p3e+5)

;;;; -E -w+all
%iftoken 1e5p+3
one token
%else
other count
%endif
%ifnum 1e5p+3
a number
%endif
%ifid 1e5p+3
an id
%endif
%ifidn 1e5p+3,1e5p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e5p+3] [a1e5p+3] [1e5p+3%+5] [5%+1e5p+3] (1e5p+3)

;;;; -E -w+all
%iftoken 1_e+5
one token
%else
other count
%endif
%ifnum 1_e+5
a number
%endif
%ifid 1_e+5
an id
%endif
%ifidn 1_e+5,1_e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1_e+5] [a1_e+5] [1_e+5%+5] [5%+1_e+5] (1_e+5)

;;;; -E -w+all
%iftoken 1_p+3
one token
%else
other count
%endif
%ifnum 1_p+3
a number
%endif
%ifid 1_p+3
an id
%endif
%ifidn 1_p+3,1_p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1_p+3] [a1_p+3] [1_p+3%+5] [5%+1_p+3] (1_p+3)

;;;; -E -w+all
%iftoken 0x1
one token
%else
other count
%endif
%ifnum 0x1
a number
%endif
%ifid 0x1
an id
%endif
%ifidn 0x1,0x1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1] [a0x1] [0x1%+5] [5%+0x1] (0x1)

;;;; -E -w+all
%iftoken 0x1.8
one token
%else
other count
%endif
%ifnum 0x1.8
a number
%endif
%ifid 0x1.8
an id
%endif
%ifidn 0x1.8,0x1.8
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.8] [a0x1.8] [0x1.8%+5] [5%+0x1.8] (0x1.8)

;;;; -E -w+all
%iftoken 0x1.a
one token
%else
other count
%endif
%ifnum 0x1.a
a number
%endif
%ifid 0x1.a
an id
%endif
%ifidn 0x1.a,0x1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.a] [a0x1.a] [0x1.a%+5] [5%+0x1.a] (0x1.a)

;;;; -E -w+all
%iftoken 0x1.f
one token
%else
other count
%endif
%ifnum 0x1.f
a number
%endif
%ifid 0x1.f
an id
%endif
%ifidn 0x1.f,0x1.f
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.f] [a0x1.f] [0x1.f%+5] [5%+0x1.f] (0x1.f)

;;;; -E -w+all
%iftoken 0x1.g
one token
%else
other count
%endif
%ifnum 0x1.g
a number
%endif
%ifid 0x1.g
an id
%endif
%ifidn 0x1.g,0x1.g
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.g] [a0x1.g] [0x1.g%+5] [5%+0x1.g] (0x1.g)

;;;; -E -w+all
%iftoken 0x1.
one token
%else
other count
%endif
%ifnum 0x1.
a number
%endif
%ifid 0x1.
an id
%endif
%ifidn 0x1.,0x1.
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.] [a0x1.] [0x1.%+5] [5%+0x1.] (0x1.)

;;;; -E -w+all
%iftoken 0x1.e5
one token
%else
other count
%endif
%ifnum 0x1.e5
a number
%endif
%ifid 0x1.e5
an id
%endif
%ifidn 0x1.e5,0x1.e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.e5] [a0x1.e5] [0x1.e5%+5] [5%+0x1.e5] (0x1.e5)

;;;; -E -w+all
%iftoken 0x1.e+5
one token
%else
other count
%endif
%ifnum 0x1.e+5
a number
%endif
%ifid 0x1.e+5
an id
%endif
%ifidn 0x1.e+5,0x1.e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.e+5] [a0x1.e+5] [0x1.e+5%+5] [5%+0x1.e+5] (0x1.e+5)

;;;; -E -w+all
%iftoken 0x1.p3
one token
%else
other count
%endif
%ifnum 0x1.p3
a number
%endif
%ifid 0x1.p3
an id
%endif
%ifidn 0x1.p3,0x1.p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.p3] [a0x1.p3] [0x1.p3%+5] [5%+0x1.p3] (0x1.p3)

;;;; -E -w+all
%iftoken 0x1.p+3
one token
%else
other count
%endif
%ifnum 0x1.p+3
a number
%endif
%ifid 0x1.p+3
an id
%endif
%ifidn 0x1.p+3,0x1.p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1.p+3] [a0x1.p+3] [0x1.p+3%+5] [5%+0x1.p+3] (0x1.p+3)

;;;; -E -w+all
%iftoken 0x1p3
one token
%else
other count
%endif
%ifnum 0x1p3
a number
%endif
%ifid 0x1p3
an id
%endif
%ifidn 0x1p3,0x1p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1p3] [a0x1p3] [0x1p3%+5] [5%+0x1p3] (0x1p3)

;;;; -E -w+all
%iftoken 0x1p+3
one token
%else
other count
%endif
%ifnum 0x1p+3
a number
%endif
%ifid 0x1p+3
an id
%endif
%ifidn 0x1p+3,0x1p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1p+3] [a0x1p+3] [0x1p+3%+5] [5%+0x1p+3] (0x1p+3)

;;;; -E -w+all
%iftoken 0x1P-3
one token
%else
other count
%endif
%ifnum 0x1P-3
a number
%endif
%ifid 0x1P-3
an id
%endif
%ifidn 0x1P-3,0x1P-3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1P-3] [a0x1P-3] [0x1P-3%+5] [5%+0x1P-3] (0x1P-3)

;;;; -E -w+all
%iftoken 0x1e5
one token
%else
other count
%endif
%ifnum 0x1e5
a number
%endif
%ifid 0x1e5
an id
%endif
%ifidn 0x1e5,0x1e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1e5] [a0x1e5] [0x1e5%+5] [5%+0x1e5] (0x1e5)

;;;; -E -w+all
%iftoken 0x1e+5
one token
%else
other count
%endif
%ifnum 0x1e+5
a number
%endif
%ifid 0x1e+5
an id
%endif
%ifidn 0x1e+5,0x1e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1e+5] [a0x1e+5] [0x1e+5%+5] [5%+0x1e+5] (0x1e+5)

;;;; -E -w+all
%iftoken 0x1E-5
one token
%else
other count
%endif
%ifnum 0x1E-5
a number
%endif
%ifid 0x1E-5
an id
%endif
%ifidn 0x1E-5,0x1E-5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1E-5] [a0x1E-5] [0x1E-5%+5] [5%+0x1E-5] (0x1E-5)

;;;; -E -w+all
%iftoken 0x1e
one token
%else
other count
%endif
%ifnum 0x1e
a number
%endif
%ifid 0x1e
an id
%endif
%ifidn 0x1e,0x1e
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x1e] [a0x1e] [0x1e%+5] [5%+0x1e] (0x1e)

;;;; -E -w+all
%iftoken 0x.8
one token
%else
other count
%endif
%ifnum 0x.8
a number
%endif
%ifid 0x.8
an id
%endif
%ifidn 0x.8,0x.8
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x.8] [a0x.8] [0x.8%+5] [5%+0x.8] (0x.8)

;;;; -E -w+all
%iftoken 0x.a
one token
%else
other count
%endif
%ifnum 0x.a
a number
%endif
%ifid 0x.a
an id
%endif
%ifidn 0x.a,0x.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x.a] [a0x.a] [0x.a%+5] [5%+0x.a] (0x.a)

;;;; -E -w+all
%iftoken 0x._a
one token
%else
other count
%endif
%ifnum 0x._a
a number
%endif
%ifid 0x._a
an id
%endif
%ifidn 0x._a,0x._a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x._a] [a0x._a] [0x._a%+5] [5%+0x._a] (0x._a)

;;;; -E -w+all
%iftoken 0x._e
one token
%else
other count
%endif
%ifnum 0x._e
a number
%endif
%ifid 0x._e
an id
%endif
%ifidn 0x._e,0x._e
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x._e] [a0x._e] [0x._e%+5] [5%+0x._e] (0x._e)

;;;; -E -w+all
%iftoken 0x.p3
one token
%else
other count
%endif
%ifnum 0x.p3
a number
%endif
%ifid 0x.p3
an id
%endif
%ifidn 0x.p3,0x.p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x.p3] [a0x.p3] [0x.p3%+5] [5%+0x.p3] (0x.p3)

;;;; -E -w+all
%iftoken 0x
one token
%else
other count
%endif
%ifnum 0x
a number
%endif
%ifid 0x
an id
%endif
%ifidn 0x,0x
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x] [a0x] [0x%+5] [5%+0x] (0x)

;;;; -E -w+all
%iftoken 0x+5
one token
%else
other count
%endif
%ifnum 0x+5
a number
%endif
%ifid 0x+5
an id
%endif
%ifidn 0x+5,0x+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0x+5] [a0x+5] [0x+5%+5] [5%+0x+5] (0x+5)

;;;; -E -w+all
%iftoken 0xp3
one token
%else
other count
%endif
%ifnum 0xp3
a number
%endif
%ifid 0xp3
an id
%endif
%ifidn 0xp3,0xp3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0xp3] [a0xp3] [0xp3%+5] [5%+0xp3] (0xp3)

;;;; -E -w+all
%iftoken 0xp+3
one token
%else
other count
%endif
%ifnum 0xp+3
a number
%endif
%ifid 0xp+3
an id
%endif
%ifidn 0xp+3,0xp+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0xp+3] [a0xp+3] [0xp+3%+5] [5%+0xp+3] (0xp+3)

;;;; -E -w+all
%iftoken 0h1
one token
%else
other count
%endif
%ifnum 0h1
a number
%endif
%ifid 0h1
an id
%endif
%ifidn 0h1,0h1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0h1] [a0h1] [0h1%+5] [5%+0h1] (0h1)

;;;; -E -w+all
%iftoken 0h1.8
one token
%else
other count
%endif
%ifnum 0h1.8
a number
%endif
%ifid 0h1.8
an id
%endif
%ifidn 0h1.8,0h1.8
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0h1.8] [a0h1.8] [0h1.8%+5] [5%+0h1.8] (0h1.8)

;;;; -E -w+all
%iftoken 0h1.a
one token
%else
other count
%endif
%ifnum 0h1.a
a number
%endif
%ifid 0h1.a
an id
%endif
%ifidn 0h1.a,0h1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0h1.a] [a0h1.a] [0h1.a%+5] [5%+0h1.a] (0h1.a)

;;;; -E -w+all
%iftoken 0h1e+5
one token
%else
other count
%endif
%ifnum 0h1e+5
a number
%endif
%ifid 0h1e+5
an id
%endif
%ifidn 0h1e+5,0h1e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0h1e+5] [a0h1e+5] [0h1e+5%+5] [5%+0h1e+5] (0h1e+5)

;;;; -E -w+all
%iftoken 0h1p+3
one token
%else
other count
%endif
%ifnum 0h1p+3
a number
%endif
%ifid 0h1p+3
an id
%endif
%ifidn 0h1p+3,0h1p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0h1p+3] [a0h1p+3] [0h1p+3%+5] [5%+0h1p+3] (0h1p+3)

;;;; -E -w+all
%iftoken 0h1.p3
one token
%else
other count
%endif
%ifnum 0h1.p3
a number
%endif
%ifid 0h1.p3
an id
%endif
%ifidn 0h1.p3,0h1.p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0h1.p3] [a0h1.p3] [0h1.p3%+5] [5%+0h1.p3] (0h1.p3)

;;;; -E -w+all
%iftoken 0H1.a
one token
%else
other count
%endif
%ifnum 0H1.a
a number
%endif
%ifid 0H1.a
an id
%endif
%ifidn 0H1.a,0H1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0H1.a] [a0H1.a] [0H1.a%+5] [5%+0H1.a] (0H1.a)

;;;; -E -w+all
%iftoken 0X1.a
one token
%else
other count
%endif
%ifnum 0X1.a
a number
%endif
%ifid 0X1.a
an id
%endif
%ifidn 0X1.a,0X1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0X1.a] [a0X1.a] [0X1.a%+5] [5%+0X1.a] (0X1.a)

;;;; -E -w+all
%iftoken 0X1e+5
one token
%else
other count
%endif
%ifnum 0X1e+5
a number
%endif
%ifid 0X1e+5
an id
%endif
%ifidn 0X1e+5,0X1e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0X1e+5] [a0X1e+5] [0X1e+5%+5] [5%+0X1e+5] (0X1e+5)

;;;; -E -w+all
%iftoken 0X1p+3
one token
%else
other count
%endif
%ifnum 0X1p+3
a number
%endif
%ifid 0X1p+3
an id
%endif
%ifidn 0X1p+3,0X1p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0X1p+3] [a0X1p+3] [0X1p+3%+5] [5%+0X1p+3] (0X1p+3)

;;;; -E -w+all
%iftoken 1h
one token
%else
other count
%endif
%ifnum 1h
a number
%endif
%ifid 1h
an id
%endif
%ifidn 1h,1h
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1h] [a1h] [1h%+5] [5%+1h] (1h)

;;;; -E -w+all
%iftoken 1h.5
one token
%else
other count
%endif
%ifnum 1h.5
a number
%endif
%ifid 1h.5
an id
%endif
%ifidn 1h.5,1h.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1h.5] [a1h.5] [1h.5%+5] [5%+1h.5] (1h.5)

;;;; -E -w+all
%iftoken 1h.a
one token
%else
other count
%endif
%ifnum 1h.a
a number
%endif
%ifid 1h.a
an id
%endif
%ifidn 1h.a,1h.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1h.a] [a1h.a] [1h.a%+5] [5%+1h.a] (1h.a)

;;;; -E -w+all
%iftoken 1h.e5
one token
%else
other count
%endif
%ifnum 1h.e5
a number
%endif
%ifid 1h.e5
an id
%endif
%ifidn 1h.e5,1h.e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1h.e5] [a1h.e5] [1h.e5%+5] [5%+1h.e5] (1h.e5)

;;;; -E -w+all
%iftoken 1he+5
one token
%else
other count
%endif
%ifnum 1he+5
a number
%endif
%ifid 1he+5
an id
%endif
%ifidn 1he+5,1he+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1he+5] [a1he+5] [1he+5%+5] [5%+1he+5] (1he+5)

;;;; -E -w+all
%iftoken 1he5
one token
%else
other count
%endif
%ifnum 1he5
a number
%endif
%ifid 1he5
an id
%endif
%ifidn 1he5,1he5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1he5] [a1he5] [1he5%+5] [5%+1he5] (1he5)

;;;; -E -w+all
%iftoken 1hp+3
one token
%else
other count
%endif
%ifnum 1hp+3
a number
%endif
%ifid 1hp+3
an id
%endif
%ifidn 1hp+3,1hp+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1hp+3] [a1hp+3] [1hp+3%+5] [5%+1hp+3] (1hp+3)

;;;; -E -w+all
%iftoken 1H.a
one token
%else
other count
%endif
%ifnum 1H.a
a number
%endif
%ifid 1H.a
an id
%endif
%ifidn 1H.a,1H.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1H.a] [a1H.a] [1H.a%+5] [5%+1H.a] (1H.a)

;;;; -E -w+all
%iftoken 1x.a
one token
%else
other count
%endif
%ifnum 1x.a
a number
%endif
%ifid 1x.a
an id
%endif
%ifidn 1x.a,1x.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1x.a] [a1x.a] [1x.a%+5] [5%+1x.a] (1x.a)

;;;; -E -w+all
%iftoken 1xe+5
one token
%else
other count
%endif
%ifnum 1xe+5
a number
%endif
%ifid 1xe+5
an id
%endif
%ifidn 1xe+5,1xe+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1xe+5] [a1xe+5] [1xe+5%+5] [5%+1xe+5] (1xe+5)

;;;; -E -w+all
%iftoken 1x5
one token
%else
other count
%endif
%ifnum 1x5
a number
%endif
%ifid 1x5
an id
%endif
%ifidn 1x5,1x5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1x5] [a1x5] [1x5%+5] [5%+1x5] (1x5)

;;;; -E -w+all
%iftoken $1
one token
%else
other count
%endif
%ifnum $1
a number
%endif
%ifid $1
an id
%endif
%ifidn $1,$1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1] [a$1] [$1%+5] [5%+$1] ($1)

;;;; -E -w+all
[dollarhex off]
%iftoken $1
one token
%else
other count
%endif
%ifnum $1
a number
%endif
%ifid $1
an id
%endif
%ifidn $1,$1
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1] [a$1] [$1%+5] [5%+$1] ($1)

;;;; -E -w+all
[dollarhex on]
%iftoken $1
one token
%else
other count
%endif
%ifnum $1
a number
%endif
%ifid $1
an id
%endif
%ifidn $1,$1
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1] [a$1] [$1%+5] [5%+$1] ($1)

;;;; -E -w+all
%iftoken $1.
one token
%else
other count
%endif
%ifnum $1.
a number
%endif
%ifid $1.
an id
%endif
%ifidn $1.,$1.
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.] [a$1.] [$1.%+5] [5%+$1.] ($1.)

;;;; -E -w+all
[dollarhex off]
%iftoken $1.
one token
%else
other count
%endif
%ifnum $1.
a number
%endif
%ifid $1.
an id
%endif
%ifidn $1.,$1.
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.] [a$1.] [$1.%+5] [5%+$1.] ($1.)

;;;; -E -w+all
[dollarhex on]
%iftoken $1.
one token
%else
other count
%endif
%ifnum $1.
a number
%endif
%ifid $1.
an id
%endif
%ifidn $1.,$1.
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.] [a$1.] [$1.%+5] [5%+$1.] ($1.)

;;;; -E -w+all
%iftoken $1.5
one token
%else
other count
%endif
%ifnum $1.5
a number
%endif
%ifid $1.5
an id
%endif
%ifidn $1.5,$1.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.5] [a$1.5] [$1.5%+5] [5%+$1.5] ($1.5)

;;;; -E -w+all
[dollarhex off]
%iftoken $1.5
one token
%else
other count
%endif
%ifnum $1.5
a number
%endif
%ifid $1.5
an id
%endif
%ifidn $1.5,$1.5
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.5] [a$1.5] [$1.5%+5] [5%+$1.5] ($1.5)

;;;; -E -w+all
[dollarhex on]
%iftoken $1.5
one token
%else
other count
%endif
%ifnum $1.5
a number
%endif
%ifid $1.5
an id
%endif
%ifidn $1.5,$1.5
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.5] [a$1.5] [$1.5%+5] [5%+$1.5] ($1.5)

;;;; -E -w+all
%iftoken $1.a
one token
%else
other count
%endif
%ifnum $1.a
a number
%endif
%ifid $1.a
an id
%endif
%ifidn $1.a,$1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.a] [a$1.a] [$1.a%+5] [5%+$1.a] ($1.a)

;;;; -E -w+all
[dollarhex off]
%iftoken $1.a
one token
%else
other count
%endif
%ifnum $1.a
a number
%endif
%ifid $1.a
an id
%endif
%ifidn $1.a,$1.a
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.a] [a$1.a] [$1.a%+5] [5%+$1.a] ($1.a)

;;;; -E -w+all
[dollarhex on]
%iftoken $1.a
one token
%else
other count
%endif
%ifnum $1.a
a number
%endif
%ifid $1.a
an id
%endif
%ifidn $1.a,$1.a
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.a] [a$1.a] [$1.a%+5] [5%+$1.a] ($1.a)

;;;; -E -w+all
%iftoken $1.e5
one token
%else
other count
%endif
%ifnum $1.e5
a number
%endif
%ifid $1.e5
an id
%endif
%ifidn $1.e5,$1.e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.e5] [a$1.e5] [$1.e5%+5] [5%+$1.e5] ($1.e5)

;;;; -E -w+all
[dollarhex off]
%iftoken $1.e5
one token
%else
other count
%endif
%ifnum $1.e5
a number
%endif
%ifid $1.e5
an id
%endif
%ifidn $1.e5,$1.e5
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.e5] [a$1.e5] [$1.e5%+5] [5%+$1.e5] ($1.e5)

;;;; -E -w+all
[dollarhex on]
%iftoken $1.e5
one token
%else
other count
%endif
%ifnum $1.e5
a number
%endif
%ifid $1.e5
an id
%endif
%ifidn $1.e5,$1.e5
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.e5] [a$1.e5] [$1.e5%+5] [5%+$1.e5] ($1.e5)

;;;; -E -w+all
%iftoken $1.p3
one token
%else
other count
%endif
%ifnum $1.p3
a number
%endif
%ifid $1.p3
an id
%endif
%ifidn $1.p3,$1.p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.p3] [a$1.p3] [$1.p3%+5] [5%+$1.p3] ($1.p3)

;;;; -E -w+all
[dollarhex off]
%iftoken $1.p3
one token
%else
other count
%endif
%ifnum $1.p3
a number
%endif
%ifid $1.p3
an id
%endif
%ifidn $1.p3,$1.p3
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.p3] [a$1.p3] [$1.p3%+5] [5%+$1.p3] ($1.p3)

;;;; -E -w+all
[dollarhex on]
%iftoken $1.p3
one token
%else
other count
%endif
%ifnum $1.p3
a number
%endif
%ifid $1.p3
an id
%endif
%ifidn $1.p3,$1.p3
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1.p3] [a$1.p3] [$1.p3%+5] [5%+$1.p3] ($1.p3)

;;;; -E -w+all
%iftoken $1e5
one token
%else
other count
%endif
%ifnum $1e5
a number
%endif
%ifid $1e5
an id
%endif
%ifidn $1e5,$1e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1e5] [a$1e5] [$1e5%+5] [5%+$1e5] ($1e5)

;;;; -E -w+all
[dollarhex off]
%iftoken $1e5
one token
%else
other count
%endif
%ifnum $1e5
a number
%endif
%ifid $1e5
an id
%endif
%ifidn $1e5,$1e5
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1e5] [a$1e5] [$1e5%+5] [5%+$1e5] ($1e5)

;;;; -E -w+all
[dollarhex on]
%iftoken $1e5
one token
%else
other count
%endif
%ifnum $1e5
a number
%endif
%ifid $1e5
an id
%endif
%ifidn $1e5,$1e5
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1e5] [a$1e5] [$1e5%+5] [5%+$1e5] ($1e5)

;;;; -E -w+all
%iftoken $1e+5
one token
%else
other count
%endif
%ifnum $1e+5
a number
%endif
%ifid $1e+5
an id
%endif
%ifidn $1e+5,$1e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1e+5] [a$1e+5] [$1e+5%+5] [5%+$1e+5] ($1e+5)

;;;; -E -w+all
[dollarhex off]
%iftoken $1e+5
one token
%else
other count
%endif
%ifnum $1e+5
a number
%endif
%ifid $1e+5
an id
%endif
%ifidn $1e+5,$1e+5
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1e+5] [a$1e+5] [$1e+5%+5] [5%+$1e+5] ($1e+5)

;;;; -E -w+all
[dollarhex on]
%iftoken $1e+5
one token
%else
other count
%endif
%ifnum $1e+5
a number
%endif
%ifid $1e+5
an id
%endif
%ifidn $1e+5,$1e+5
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1e+5] [a$1e+5] [$1e+5%+5] [5%+$1e+5] ($1e+5)

;;;; -E -w+all
%iftoken $1E-5
one token
%else
other count
%endif
%ifnum $1E-5
a number
%endif
%ifid $1E-5
an id
%endif
%ifidn $1E-5,$1E-5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1E-5] [a$1E-5] [$1E-5%+5] [5%+$1E-5] ($1E-5)

;;;; -E -w+all
[dollarhex off]
%iftoken $1E-5
one token
%else
other count
%endif
%ifnum $1E-5
a number
%endif
%ifid $1E-5
an id
%endif
%ifidn $1E-5,$1E-5
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1E-5] [a$1E-5] [$1E-5%+5] [5%+$1E-5] ($1E-5)

;;;; -E -w+all
[dollarhex on]
%iftoken $1E-5
one token
%else
other count
%endif
%ifnum $1E-5
a number
%endif
%ifid $1E-5
an id
%endif
%ifidn $1E-5,$1E-5
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1E-5] [a$1E-5] [$1E-5%+5] [5%+$1E-5] ($1E-5)

;;;; -E -w+all
%iftoken $1p3
one token
%else
other count
%endif
%ifnum $1p3
a number
%endif
%ifid $1p3
an id
%endif
%ifidn $1p3,$1p3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1p3] [a$1p3] [$1p3%+5] [5%+$1p3] ($1p3)

;;;; -E -w+all
[dollarhex off]
%iftoken $1p3
one token
%else
other count
%endif
%ifnum $1p3
a number
%endif
%ifid $1p3
an id
%endif
%ifidn $1p3,$1p3
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1p3] [a$1p3] [$1p3%+5] [5%+$1p3] ($1p3)

;;;; -E -w+all
[dollarhex on]
%iftoken $1p3
one token
%else
other count
%endif
%ifnum $1p3
a number
%endif
%ifid $1p3
an id
%endif
%ifidn $1p3,$1p3
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1p3] [a$1p3] [$1p3%+5] [5%+$1p3] ($1p3)

;;;; -E -w+all
%iftoken $1p+3
one token
%else
other count
%endif
%ifnum $1p+3
a number
%endif
%ifid $1p+3
an id
%endif
%ifidn $1p+3,$1p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1p+3] [a$1p+3] [$1p+3%+5] [5%+$1p+3] ($1p+3)

;;;; -E -w+all
[dollarhex off]
%iftoken $1p+3
one token
%else
other count
%endif
%ifnum $1p+3
a number
%endif
%ifid $1p+3
an id
%endif
%ifidn $1p+3,$1p+3
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1p+3] [a$1p+3] [$1p+3%+5] [5%+$1p+3] ($1p+3)

;;;; -E -w+all
[dollarhex on]
%iftoken $1p+3
one token
%else
other count
%endif
%ifnum $1p+3
a number
%endif
%ifid $1p+3
an id
%endif
%ifidn $1p+3,$1p+3
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1p+3] [a$1p+3] [$1p+3%+5] [5%+$1p+3] ($1p+3)

;;;; -E -w+all
%iftoken $1f
one token
%else
other count
%endif
%ifnum $1f
a number
%endif
%ifid $1f
an id
%endif
%ifidn $1f,$1f
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f] [a$1f] [$1f%+5] [5%+$1f] ($1f)

;;;; -E -w+all
[dollarhex off]
%iftoken $1f
one token
%else
other count
%endif
%ifnum $1f
a number
%endif
%ifid $1f
an id
%endif
%ifidn $1f,$1f
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f] [a$1f] [$1f%+5] [5%+$1f] ($1f)

;;;; -E -w+all
[dollarhex on]
%iftoken $1f
one token
%else
other count
%endif
%ifnum $1f
a number
%endif
%ifid $1f
an id
%endif
%ifidn $1f,$1f
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f] [a$1f] [$1f%+5] [5%+$1f] ($1f)

;;;; -E -w+all
%iftoken $1f.f
one token
%else
other count
%endif
%ifnum $1f.f
a number
%endif
%ifid $1f.f
an id
%endif
%ifidn $1f.f,$1f.f
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f.f] [a$1f.f] [$1f.f%+5] [5%+$1f.f] ($1f.f)

;;;; -E -w+all
[dollarhex off]
%iftoken $1f.f
one token
%else
other count
%endif
%ifnum $1f.f
a number
%endif
%ifid $1f.f
an id
%endif
%ifidn $1f.f,$1f.f
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f.f] [a$1f.f] [$1f.f%+5] [5%+$1f.f] ($1f.f)

;;;; -E -w+all
[dollarhex on]
%iftoken $1f.f
one token
%else
other count
%endif
%ifnum $1f.f
a number
%endif
%ifid $1f.f
an id
%endif
%ifidn $1f.f,$1f.f
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f.f] [a$1f.f] [$1f.f%+5] [5%+$1f.f] ($1f.f)

;;;; -E -w+all
%iftoken $1f.g
one token
%else
other count
%endif
%ifnum $1f.g
a number
%endif
%ifid $1f.g
an id
%endif
%ifidn $1f.g,$1f.g
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f.g] [a$1f.g] [$1f.g%+5] [5%+$1f.g] ($1f.g)

;;;; -E -w+all
[dollarhex off]
%iftoken $1f.g
one token
%else
other count
%endif
%ifnum $1f.g
a number
%endif
%ifid $1f.g
an id
%endif
%ifidn $1f.g,$1f.g
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f.g] [a$1f.g] [$1f.g%+5] [5%+$1f.g] ($1f.g)

;;;; -E -w+all
[dollarhex on]
%iftoken $1f.g
one token
%else
other count
%endif
%ifnum $1f.g
a number
%endif
%ifid $1f.g
an id
%endif
%ifidn $1f.g,$1f.g
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1f.g] [a$1f.g] [$1f.g%+5] [5%+$1f.g] ($1f.g)

;;;; -E -w+all
%iftoken $0x1.a
one token
%else
other count
%endif
%ifnum $0x1.a
a number
%endif
%ifid $0x1.a
an id
%endif
%ifidn $0x1.a,$0x1.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$0x1.a] [a$0x1.a] [$0x1.a%+5] [5%+$0x1.a] ($0x1.a)

;;;; -E -w+all
[dollarhex off]
%iftoken $0x1.a
one token
%else
other count
%endif
%ifnum $0x1.a
a number
%endif
%ifid $0x1.a
an id
%endif
%ifidn $0x1.a,$0x1.a
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$0x1.a] [a$0x1.a] [$0x1.a%+5] [5%+$0x1.a] ($0x1.a)

;;;; -E -w+all
[dollarhex on]
%iftoken $0x1.a
one token
%else
other count
%endif
%ifnum $0x1.a
a number
%endif
%ifid $0x1.a
an id
%endif
%ifidn $0x1.a,$0x1.a
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$0x1.a] [a$0x1.a] [$0x1.a%+5] [5%+$0x1.a] ($0x1.a)

;;;; -E -w+all
%iftoken $0x1e+5
one token
%else
other count
%endif
%ifnum $0x1e+5
a number
%endif
%ifid $0x1e+5
an id
%endif
%ifidn $0x1e+5,$0x1e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$0x1e+5] [a$0x1e+5] [$0x1e+5%+5] [5%+$0x1e+5] ($0x1e+5)

;;;; -E -w+all
[dollarhex off]
%iftoken $0x1e+5
one token
%else
other count
%endif
%ifnum $0x1e+5
a number
%endif
%ifid $0x1e+5
an id
%endif
%ifidn $0x1e+5,$0x1e+5
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$0x1e+5] [a$0x1e+5] [$0x1e+5%+5] [5%+$0x1e+5] ($0x1e+5)

;;;; -E -w+all
[dollarhex on]
%iftoken $0x1e+5
one token
%else
other count
%endif
%ifnum $0x1e+5
a number
%endif
%ifid $0x1e+5
an id
%endif
%ifidn $0x1e+5,$0x1e+5
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$0x1e+5] [a$0x1e+5] [$0x1e+5%+5] [5%+$0x1e+5] ($0x1e+5)

;;;; -E -w+all
%iftoken $a1
one token
%else
other count
%endif
%ifnum $a1
a number
%endif
%ifid $a1
an id
%endif
%ifidn $a1,$a1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$a1] [a$a1] [$a1%+5] [5%+$a1] ($a1)

;;;; -E -w+all
[dollarhex off]
%iftoken $a1
one token
%else
other count
%endif
%ifnum $a1
a number
%endif
%ifid $a1
an id
%endif
%ifidn $a1,$a1
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$a1] [a$a1] [$a1%+5] [5%+$a1] ($a1)

;;;; -E -w+all
[dollarhex on]
%iftoken $a1
one token
%else
other count
%endif
%ifnum $a1
a number
%endif
%ifid $a1
an id
%endif
%ifidn $a1,$a1
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$a1] [a$a1] [$a1%+5] [5%+$a1] ($a1)

;;;; -E -w+all
%iftoken $a.1
one token
%else
other count
%endif
%ifnum $a.1
a number
%endif
%ifid $a.1
an id
%endif
%ifidn $a.1,$a.1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$a.1] [a$a.1] [$a.1%+5] [5%+$a.1] ($a.1)

;;;; -E -w+all
[dollarhex off]
%iftoken $a.1
one token
%else
other count
%endif
%ifnum $a.1
a number
%endif
%ifid $a.1
an id
%endif
%ifidn $a.1,$a.1
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$a.1] [a$a.1] [$a.1%+5] [5%+$a.1] ($a.1)

;;;; -E -w+all
[dollarhex on]
%iftoken $a.1
one token
%else
other count
%endif
%ifnum $a.1
a number
%endif
%ifid $a.1
an id
%endif
%ifidn $a.1,$a.1
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$a.1] [a$a.1] [$a.1%+5] [5%+$a.1] ($a.1)

;;;; -E -w+all
%iftoken $_1
one token
%else
other count
%endif
%ifnum $_1
a number
%endif
%ifid $_1
an id
%endif
%ifidn $_1,$_1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$_1] [a$_1] [$_1%+5] [5%+$_1] ($_1)

;;;; -E -w+all
[dollarhex off]
%iftoken $_1
one token
%else
other count
%endif
%ifnum $_1
a number
%endif
%ifid $_1
an id
%endif
%ifidn $_1,$_1
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$_1] [a$_1] [$_1%+5] [5%+$_1] ($_1)

;;;; -E -w+all
[dollarhex on]
%iftoken $_1
one token
%else
other count
%endif
%ifnum $_1
a number
%endif
%ifid $_1
an id
%endif
%ifidn $_1,$_1
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$_1] [a$_1] [$_1%+5] [5%+$_1] ($_1)

;;;; -E -w+all
%iftoken $$1
one token
%else
other count
%endif
%ifnum $$1
a number
%endif
%ifid $$1
an id
%endif
%ifidn $$1,$$1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$1] [a$$1] [$$1%+5] [5%+$$1] ($$1)

;;;; -E -w+all
[dollarhex off]
%iftoken $$1
one token
%else
other count
%endif
%ifnum $$1
a number
%endif
%ifid $$1
an id
%endif
%ifidn $$1,$$1
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$1] [a$$1] [$$1%+5] [5%+$$1] ($$1)

;;;; -E -w+all
[dollarhex on]
%iftoken $$1
one token
%else
other count
%endif
%ifnum $$1
a number
%endif
%ifid $$1
an id
%endif
%ifidn $$1,$$1
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$1] [a$$1] [$$1%+5] [5%+$$1] ($$1)

;;;; -E -w+all
%iftoken $$a
one token
%else
other count
%endif
%ifnum $$a
a number
%endif
%ifid $$a
an id
%endif
%ifidn $$a,$$a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$a] [a$$a] [$$a%+5] [5%+$$a] ($$a)

;;;; -E -w+all
[dollarhex off]
%iftoken $$a
one token
%else
other count
%endif
%ifnum $$a
a number
%endif
%ifid $$a
an id
%endif
%ifidn $$a,$$a
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$a] [a$$a] [$$a%+5] [5%+$$a] ($$a)

;;;; -E -w+all
[dollarhex on]
%iftoken $$a
one token
%else
other count
%endif
%ifnum $$a
a number
%endif
%ifid $$a
an id
%endif
%ifidn $$a,$$a
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$a] [a$$a] [$$a%+5] [5%+$$a] ($$a)

;;;; -E -w+all
%iftoken $$_
one token
%else
other count
%endif
%ifnum $$_
a number
%endif
%ifid $$_
an id
%endif
%ifidn $$_,$$_
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$_] [a$$_] [$$_%+5] [5%+$$_] ($$_)

;;;; -E -w+all
[dollarhex off]
%iftoken $$_
one token
%else
other count
%endif
%ifnum $$_
a number
%endif
%ifid $$_
an id
%endif
%ifidn $$_,$$_
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$_] [a$$_] [$$_%+5] [5%+$$_] ($$_)

;;;; -E -w+all
[dollarhex on]
%iftoken $$_
one token
%else
other count
%endif
%ifnum $$_
a number
%endif
%ifid $$_
an id
%endif
%ifidn $$_,$$_
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$_] [a$$_] [$$_%+5] [5%+$$_] ($$_)

;;;; -E -w+all
%iftoken $$
one token
%else
other count
%endif
%ifnum $$
a number
%endif
%ifid $$
an id
%endif
%ifidn $$,$$
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$] [a$$] [$$%+5] [5%+$$] ($$)

;;;; -E -w+all
[dollarhex off]
%iftoken $$
one token
%else
other count
%endif
%ifnum $$
a number
%endif
%ifid $$
an id
%endif
%ifidn $$,$$
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$] [a$$] [$$%+5] [5%+$$] ($$)

;;;; -E -w+all
[dollarhex on]
%iftoken $$
one token
%else
other count
%endif
%ifnum $$
a number
%endif
%ifid $$
an id
%endif
%ifidn $$,$$
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$] [a$$] [$$%+5] [5%+$$] ($$)

;;;; -E -w+all
%iftoken $$.
one token
%else
other count
%endif
%ifnum $$.
a number
%endif
%ifid $$.
an id
%endif
%ifidn $$.,$$.
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$.] [a$$.] [$$.%+5] [5%+$$.] ($$.)

;;;; -E -w+all
[dollarhex off]
%iftoken $$.
one token
%else
other count
%endif
%ifnum $$.
a number
%endif
%ifid $$.
an id
%endif
%ifidn $$.,$$.
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$.] [a$$.] [$$.%+5] [5%+$$.] ($$.)

;;;; -E -w+all
[dollarhex on]
%iftoken $$.
one token
%else
other count
%endif
%ifnum $$.
a number
%endif
%ifid $$.
an id
%endif
%ifidn $$.,$$.
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$$.] [a$$.] [$$.%+5] [5%+$$.] ($$.)

;;;; -E -w+all
%iftoken $.
one token
%else
other count
%endif
%ifnum $.
a number
%endif
%ifid $.
an id
%endif
%ifidn $.,$.
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$.] [a$.] [$.%+5] [5%+$.] ($.)

;;;; -E -w+all
[dollarhex off]
%iftoken $.
one token
%else
other count
%endif
%ifnum $.
a number
%endif
%ifid $.
an id
%endif
%ifidn $.,$.
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$.] [a$.] [$.%+5] [5%+$.] ($.)

;;;; -E -w+all
[dollarhex on]
%iftoken $.
one token
%else
other count
%endif
%ifnum $.
a number
%endif
%ifid $.
an id
%endif
%ifidn $.,$.
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$.] [a$.] [$.%+5] [5%+$.] ($.)

;;;; -E -w+all
%iftoken $.a
one token
%else
other count
%endif
%ifnum $.a
a number
%endif
%ifid $.a
an id
%endif
%ifidn $.a,$.a
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$.a] [a$.a] [$.a%+5] [5%+$.a] ($.a)

;;;; -E -w+all
[dollarhex off]
%iftoken $.a
one token
%else
other count
%endif
%ifnum $.a
a number
%endif
%ifid $.a
an id
%endif
%ifidn $.a,$.a
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$.a] [a$.a] [$.a%+5] [5%+$.a] ($.a)

;;;; -E -w+all
[dollarhex on]
%iftoken $.a
one token
%else
other count
%endif
%ifnum $.a
a number
%endif
%ifid $.a
an id
%endif
%ifidn $.a,$.a
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$.a] [a$.a] [$.a%+5] [5%+$.a] ($.a)

;;;; -E -w+all
%iftoken $1_f
one token
%else
other count
%endif
%ifnum $1_f
a number
%endif
%ifid $1_f
an id
%endif
%ifidn $1_f,$1_f
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1_f] [a$1_f] [$1_f%+5] [5%+$1_f] ($1_f)

;;;; -E -w+all
[dollarhex off]
%iftoken $1_f
one token
%else
other count
%endif
%ifnum $1_f
a number
%endif
%ifid $1_f
an id
%endif
%ifidn $1_f,$1_f
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1_f] [a$1_f] [$1_f%+5] [5%+$1_f] ($1_f)

;;;; -E -w+all
[dollarhex on]
%iftoken $1_f
one token
%else
other count
%endif
%ifnum $1_f
a number
%endif
%ifid $1_f
an id
%endif
%ifidn $1_f,$1_f
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1_f] [a$1_f] [$1_f%+5] [5%+$1_f] ($1_f)

;;;; -E -w+all
%iftoken $1h
one token
%else
other count
%endif
%ifnum $1h
a number
%endif
%ifid $1h
an id
%endif
%ifidn $1h,$1h
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1h] [a$1h] [$1h%+5] [5%+$1h] ($1h)

;;;; -E -w+all
[dollarhex off]
%iftoken $1h
one token
%else
other count
%endif
%ifnum $1h
a number
%endif
%ifid $1h
an id
%endif
%ifidn $1h,$1h
same
%endif

;;;; -E -w+all
[dollarhex off]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1h] [a$1h] [$1h%+5] [5%+$1h] ($1h)

;;;; -E -w+all
[dollarhex on]
%iftoken $1h
one token
%else
other count
%endif
%ifnum $1h
a number
%endif
%ifid $1h
an id
%endif
%ifidn $1h,$1h
same
%endif

;;;; -E -w+all
[dollarhex on]
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[$1h] [a$1h] [$1h%+5] [5%+$1h] ($1h)

;;;; -E -w+all
%iftoken 0y1.1
one token
%else
other count
%endif
%ifnum 0y1.1
a number
%endif
%ifid 0y1.1
an id
%endif
%ifidn 0y1.1,0y1.1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0y1.1] [a0y1.1] [0y1.1%+5] [5%+0y1.1] (0y1.1)

;;;; -E -w+all
%iftoken 0b1.1
one token
%else
other count
%endif
%ifnum 0b1.1
a number
%endif
%ifid 0b1.1
an id
%endif
%ifidn 0b1.1,0b1.1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0b1.1] [a0b1.1] [0b1.1%+5] [5%+0b1.1] (0b1.1)

;;;; -E -w+all
%iftoken 0o1.7
one token
%else
other count
%endif
%ifnum 0o1.7
a number
%endif
%ifid 0o1.7
an id
%endif
%ifidn 0o1.7,0o1.7
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0o1.7] [a0o1.7] [0o1.7%+5] [5%+0o1.7] (0o1.7)

;;;; -E -w+all
%iftoken 0d1.5
one token
%else
other count
%endif
%ifnum 0d1.5
a number
%endif
%ifid 0d1.5
an id
%endif
%ifidn 0d1.5,0d1.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0d1.5] [a0d1.5] [0d1.5%+5] [5%+0d1.5] (0d1.5)

;;;; -E -w+all
%iftoken 0q1.7
one token
%else
other count
%endif
%ifnum 0q1.7
a number
%endif
%ifid 0q1.7
an id
%endif
%ifidn 0q1.7,0q1.7
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[0q1.7] [a0q1.7] [0q1.7%+5] [5%+0q1.7] (0q1.7)

;;;; -E -w+all
%iftoken 1b.1
one token
%else
other count
%endif
%ifnum 1b.1
a number
%endif
%ifid 1b.1
an id
%endif
%ifidn 1b.1,1b.1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1b.1] [a1b.1] [1b.1%+5] [5%+1b.1] (1b.1)

;;;; -E -w+all
%iftoken 1y.1
one token
%else
other count
%endif
%ifnum 1y.1
a number
%endif
%ifid 1y.1
an id
%endif
%ifidn 1y.1,1y.1
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1y.1] [a1y.1] [1y.1%+5] [5%+1y.1] (1y.1)

;;;; -E -w+all
%iftoken 1o.7
one token
%else
other count
%endif
%ifnum 1o.7
a number
%endif
%ifid 1o.7
an id
%endif
%ifidn 1o.7,1o.7
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1o.7] [a1o.7] [1o.7%+5] [5%+1o.7] (1o.7)

;;;; -E -w+all
%iftoken 1q.7
one token
%else
other count
%endif
%ifnum 1q.7
a number
%endif
%ifid 1q.7
an id
%endif
%ifidn 1q.7,1q.7
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1q.7] [a1q.7] [1q.7%+5] [5%+1q.7] (1q.7)

;;;; -E -w+all
%iftoken 1d.5
one token
%else
other count
%endif
%ifnum 1d.5
a number
%endif
%ifid 1d.5
an id
%endif
%ifidn 1d.5,1d.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1d.5] [a1d.5] [1d.5%+5] [5%+1d.5] (1d.5)

;;;; -E -w+all
%iftoken 1.5h
one token
%else
other count
%endif
%ifnum 1.5h
a number
%endif
%ifid 1.5h
an id
%endif
%ifidn 1.5h,1.5h
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5h] [a1.5h] [1.5h%+5] [5%+1.5h] (1.5h)

;;;; -E -w+all
%iftoken 1.5e
one token
%else
other count
%endif
%ifnum 1.5e
a number
%endif
%ifid 1.5e
an id
%endif
%ifidn 1.5e,1.5e
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5e] [a1.5e] [1.5e%+5] [5%+1.5e] (1.5e)

;;;; -E -w+all
%iftoken 1.5e+
one token
%else
other count
%endif
%ifnum 1.5e+
a number
%endif
%ifid 1.5e+
an id
%endif
%ifidn 1.5e+,1.5e+
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5e+] [a1.5e+] [1.5e+%+5] [5%+1.5e+] (1.5e+)

;;;; -E -w+all
%iftoken 1.5p
one token
%else
other count
%endif
%ifnum 1.5p
a number
%endif
%ifid 1.5p
an id
%endif
%ifidn 1.5p,1.5p
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5p] [a1.5p] [1.5p%+5] [5%+1.5p] (1.5p)

;;;; -E -w+all
%iftoken 1.5p+
one token
%else
other count
%endif
%ifnum 1.5p+
a number
%endif
%ifid 1.5p+
an id
%endif
%ifidn 1.5p+,1.5p+
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5p+] [a1.5p+] [1.5p+%+5] [5%+1.5p+] (1.5p+)

;;;; -E -w+all
%iftoken 1.5_e5
one token
%else
other count
%endif
%ifnum 1.5_e5
a number
%endif
%ifid 1.5_e5
an id
%endif
%ifidn 1.5_e5,1.5_e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5_e5] [a1.5_e5] [1.5_e5%+5] [5%+1.5_e5] (1.5_e5)

;;;; -E -w+all
%iftoken 1.5_p+3
one token
%else
other count
%endif
%ifnum 1.5_p+3
a number
%endif
%ifid 1.5_p+3
an id
%endif
%ifidn 1.5_p+3,1.5_p+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5_p+3] [a1.5_p+3] [1.5_p+3%+5] [5%+1.5_p+3] (1.5_p+3)

;;;; -E -w+all
%iftoken 1e_5
one token
%else
other count
%endif
%ifnum 1e_5
a number
%endif
%ifid 1e_5
an id
%endif
%ifidn 1e_5,1e_5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e_5] [a1e_5] [1e_5%+5] [5%+1e_5] (1e_5)

;;;; -E -w+all
%iftoken 1e+_5
one token
%else
other count
%endif
%ifnum 1e+_5
a number
%endif
%ifid 1e+_5
an id
%endif
%ifidn 1e+_5,1e+_5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e+_5] [a1e+_5] [1e+_5%+5] [5%+1e+_5] (1e+_5)

;;;; -E -w+all
%iftoken 1p_3
one token
%else
other count
%endif
%ifnum 1p_3
a number
%endif
%ifid 1p_3
an id
%endif
%ifidn 1p_3,1p_3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p_3] [a1p_3] [1p_3%+5] [5%+1p_3] (1p_3)

;;;; -E -w+all
%iftoken 1p+_3
one token
%else
other count
%endif
%ifnum 1p+_3
a number
%endif
%ifid 1p+_3
an id
%endif
%ifidn 1p+_3,1p+_3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1p+_3] [a1p+_3] [1p+_3%+5] [5%+1p+_3] (1p+_3)

;;;; -E -w+all
%iftoken 1ee+5
one token
%else
other count
%endif
%ifnum 1ee+5
a number
%endif
%ifid 1ee+5
an id
%endif
%ifidn 1ee+5,1ee+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1ee+5] [a1ee+5] [1ee+5%+5] [5%+1ee+5] (1ee+5)

;;;; -E -w+all
%iftoken 1pp+3
one token
%else
other count
%endif
%ifnum 1pp+3
a number
%endif
%ifid 1pp+3
an id
%endif
%ifidn 1pp+3,1pp+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1pp+3] [a1pp+3] [1pp+3%+5] [5%+1pp+3] (1pp+3)

;;;; -E -w+all
%iftoken 1ep+3
one token
%else
other count
%endif
%ifnum 1ep+3
a number
%endif
%ifid 1ep+3
an id
%endif
%ifidn 1ep+3,1ep+3
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1ep+3] [a1ep+3] [1ep+3%+5] [5%+1ep+3] (1ep+3)

;;;; -E -w+all
%iftoken 1pe+5
one token
%else
other count
%endif
%ifnum 1pe+5
a number
%endif
%ifid 1pe+5
an id
%endif
%ifidn 1pe+5,1pe+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1pe+5] [a1pe+5] [1pe+5%+5] [5%+1pe+5] (1pe+5)

;;;; -E -w+all
%iftoken 01e+5
one token
%else
other count
%endif
%ifnum 01e+5
a number
%endif
%ifid 01e+5
an id
%endif
%ifidn 01e+5,01e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[01e+5] [a01e+5] [01e+5%+5] [5%+01e+5] (01e+5)

;;;; -E -w+all
%iftoken 1ae+5
one token
%else
other count
%endif
%ifnum 1ae+5
a number
%endif
%ifid 1ae+5
an id
%endif
%ifidn 1ae+5,1ae+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1ae+5] [a1ae+5] [1ae+5%+5] [5%+1ae+5] (1ae+5)

;;;; -E -w+all
%iftoken 1e+5+5
one token
%else
other count
%endif
%ifnum 1e+5+5
a number
%endif
%ifid 1e+5+5
an id
%endif
%ifidn 1e+5+5,1e+5+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e+5+5] [a1e+5+5] [1e+5+5%+5] [5%+1e+5+5] (1e+5+5)

;;;; -E -w+all
%iftoken 1e+5e+5
one token
%else
other count
%endif
%ifnum 1e+5e+5
a number
%endif
%ifid 1e+5e+5
an id
%endif
%ifidn 1e+5e+5,1e+5e+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1e+5e+5] [a1e+5e+5] [1e+5e+5%+5] [5%+1e+5e+5] (1e+5e+5)

;;;; -E -w+all
%iftoken 1x+5
one token
%else
other count
%endif
%ifnum 1x+5
a number
%endif
%ifid 1x+5
an id
%endif
%ifidn 1x+5,1x+5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1x+5] [a1x+5] [1x+5%+5] [5%+1x+5] (1x+5)

;;;; -E -w+all
%iftoken 1.5.e5
one token
%else
other count
%endif
%ifnum 1.5.e5
a number
%endif
%ifid 1.5.e5
an id
%endif
%ifidn 1.5.e5,1.5.e5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5.e5] [a1.5.e5] [1.5.e5%+5] [5%+1.5.e5] (1.5.e5)

;;;; -E -w+all
%iftoken 1.5e5.5
one token
%else
other count
%endif
%ifnum 1.5e5.5
a number
%endif
%ifid 1.5e5.5
an id
%endif
%ifidn 1.5e5.5,1.5e5.5
same
%endif

;;;; -E -w+all
%define e5 <e5>
%define e <e>
%define p3 <p3>
%define p <p>
%define f <f>
%define a <a>
%define h5 <h5>
%define x5 <x5>
%define _5 <_5>
%define e5p <e5p>
%define E5 <E5>
%define P3 <P3>
%define b <b>
%define _ <_>
%define _e5 <_e5>
%define __5 <__5>
[1.5e5.5] [a1.5e5.5] [1.5e5.5%+5] [5%+1.5e5.5] (1.5e5.5)

;;;; -E -w+all
%if $1f == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $1f+1
v

;;;; -f bin -w+all
db $1f

;;;; -E -w+all
[dollarhex off]
%if $1f == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $1f+1
v

;;;; -f bin -w+all
[dollarhex off]
db $1f

;;;; -E -w+all
%if $1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $1+1
v

;;;; -f bin -w+all
db $1

;;;; -E -w+all
[dollarhex off]
%if $1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $1+1
v

;;;; -f bin -w+all
[dollarhex off]
db $1

;;;; -E -w+all
%if $a1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $a1+1
v

;;;; -f bin -w+all
db $a1

;;;; -E -w+all
[dollarhex off]
%if $a1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $a1+1
v

;;;; -f bin -w+all
[dollarhex off]
db $a1

;;;; -E -w+all
%if $_1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $_1+1
v

;;;; -f bin -w+all
db $_1

;;;; -E -w+all
[dollarhex off]
%if $_1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $_1+1
v

;;;; -f bin -w+all
[dollarhex off]
db $_1

;;;; -E -w+all
%if $$1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $$1+1
v

;;;; -f bin -w+all
db $$1

;;;; -E -w+all
[dollarhex off]
%if $$1 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $$1+1
v

;;;; -f bin -w+all
[dollarhex off]
db $$1

;;;; -E -w+all
%if $$a == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $$a+1
v

;;;; -f bin -w+all
db $$a

;;;; -E -w+all
[dollarhex off]
%if $$a == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $$a+1
v

;;;; -f bin -w+all
[dollarhex off]
db $$a

;;;; -E -w+all
%if $$ == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $$+1
v

;;;; -f bin -w+all
db $$

;;;; -E -w+all
[dollarhex off]
%if $$ == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $$+1
v

;;;; -f bin -w+all
[dollarhex off]
db $$

;;;; -E -w+all
%if $.a == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $.a+1
v

;;;; -f bin -w+all
db $.a

;;;; -E -w+all
[dollarhex off]
%if $.a == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $.a+1
v

;;;; -f bin -w+all
[dollarhex off]
db $.a

;;;; -E -w+all
%if $1.5 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $1.5+1
v

;;;; -f bin -w+all
db $1.5

;;;; -E -w+all
[dollarhex off]
%if $1.5 == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $1.5+1
v

;;;; -f bin -w+all
[dollarhex off]
db $1.5

;;;; -E -w+all
%if $0x1f == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $0x1f+1
v

;;;; -f bin -w+all
db $0x1f

;;;; -E -w+all
[dollarhex off]
%if $0x1f == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $0x1f+1
v

;;;; -f bin -w+all
[dollarhex off]
db $0x1f

;;;; -E -w+all
%if $1_f == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $1_f+1
v

;;;; -f bin -w+all
db $1_f

;;;; -E -w+all
[dollarhex off]
%if $1_f == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $1_f+1
v

;;;; -f bin -w+all
[dollarhex off]
db $1_f

;;;; -E -w+all
%if $fg == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
%assign v $fg+1
v

;;;; -f bin -w+all
db $fg

;;;; -E -w+all
[dollarhex off]
%if $fg == 0x1f
equal
%else
other
%endif

;;;; -E -w+all
[dollarhex off]
%assign v $fg+1
v

;;;; -f bin -w+all
[dollarhex off]
db $fg
