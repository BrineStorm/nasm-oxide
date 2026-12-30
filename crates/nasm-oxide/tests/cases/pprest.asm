;;;; -f bin -w+all
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "a.inc"
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%include "a.inc"
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%require "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "a.inc"
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%require "a.inc"
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%include "./a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./a.inc"
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%include "./a.inc"
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%require "./a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./a.inc"
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%require "./a.inc"
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%depend "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "a.inc"
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%depend "a.inc"
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
incbin "a.inc",0,1
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "a.inc",0,1
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
incbin "a.inc",0,1
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%pathsearch p "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%pathsearch p "a.inc"
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%pathsearch p "a.inc"
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%include "a.inc"
%include "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%require "a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%include "./a.inc"
%include "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%require "./a.inc"
%require "./a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%define p %pathsearch("a.inc")
%require "d/a.inc"
%require "a.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/a.inc
db 7
;;;; -f bin -w+all -i d/
%define p %pathsearch("a.inc")
%require "a.inc"
%include "b.inc"
db 9
;;;+ a.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;+ d/b.inc
%require "a.inc"
db 5
;;;; -f bin -w+all
%include "b.inc"
%include "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%include "b.inc"
%include "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%include "b.inc"
%include "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "b.inc"
%require "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%require "b.inc"
%require "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%require "b.inc"
%require "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "b.inc"
%depend "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%depend "b.inc"
%depend "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%depend "b.inc"
%depend "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "b.inc"
incbin "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
incbin "b.inc"
incbin "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
incbin "b.inc"
incbin "b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%strlen a %pathsearch("b.inc")
db a
%include "b.inc"
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%ifidn %realpath("b.inc"), "b.inc"
db 1
%else
db 2
%endif
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "d/b.inc"
%include "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%include "d/b.inc"
%include "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%include "d/b.inc"
%include "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "d/b.inc"
%require "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%require "d/b.inc"
%require "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%require "d/b.inc"
%require "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "d/b.inc"
%depend "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%depend "d/b.inc"
%depend "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%depend "d/b.inc"
%depend "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "d/b.inc"
incbin "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
incbin "d/b.inc"
incbin "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
incbin "d/b.inc"
incbin "d/b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%strlen a %pathsearch("d/b.inc")
db a
%include "d/b.inc"
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%ifidn %realpath("d/b.inc"), "d/b.inc"
db 1
%else
db 2
%endif
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%include "./b.inc"
%include "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%include "./b.inc"
%include "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%include "./b.inc"
%include "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%require "./b.inc"
%require "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%require "./b.inc"
%require "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%require "./b.inc"
%require "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
%depend "./b.inc"
%depend "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%depend "./b.inc"
%depend "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
%depend "./b.inc"
%depend "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
incbin "./b.inc"
incbin "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
incbin "./b.inc"
incbin "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -id -i e/
incbin "./b.inc"
incbin "./b.inc"
%require "b.inc"
db 9
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%strlen a %pathsearch("./b.inc")
db a
%include "./b.inc"
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all -i d/
%ifidn %realpath("./b.inc"), "./b.inc"
db 1
%else
db 2
%endif
;;;+ d/b.inc
%ifndef SEEN
%define SEEN
db 1
%else
db 2
%endif
;;;; -f bin -w+all
x equ y
%require "a.inc"
%require "a.inc"
jmp z
times 200 nop
z:
y equ 5
;;;+ a.inc
db x
;;;; -f bin -w+all
%deftok x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%deftok x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%deftok x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdeftok x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdeftok x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%ideftok x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%ideftok x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%defstr x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defstr x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%idefstr x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%idefstr x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%defalias x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%defalias x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%define x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%define x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%xdefine x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%xdefine x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x ""
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x ""
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x ''
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x ''
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x ``
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x ``
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x 
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x 
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x " "
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x " "
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x %str()
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x %str()
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x %tok("")
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x %tok("")
%defstr s x
db s, 5
;;;; -f bin -w+all
%assign x a
%ifdef x
db 1
%endif
%defstr s x
db s, 5
%ifempty x
db 2
%endif
;;;; -f bin -w+all
%define x 7
%assign x a
%defstr s x
db s, 5
;;;; -f bin -w+all
%macro m 0-*

db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*

%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*

db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1
;;;; -f bin -w+all
%macro m 0-*

%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*

db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2
;;;; -f bin -w+all
%macro m 0-*

%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2
;;;; -f bin -w+all
%macro m 0-*

db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2,+3
;;;; -f bin -w+all
%macro m 0-*

%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2,+3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2,+3
;;;; -f bin -w+all
%macro m 0-*
%rotate -1
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2,+3
;;;; -f bin -w+all
%macro m 0-*
%rotate 2
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
db 9 %1
db 9 %2
db 9 %3
db 9 %4
%defstr s [%1][%2][%3][%4]
db s
%endmacro
m +1,+2,+3
;;;; -f bin -w+all
%macro m 0-*
%rotate 5
%ifempty %1
db 1
%endif
%ifempty %2
db 2
%endif
%ifempty %3
db 3
%endif
%ifempty %4
db 4
%endif
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:2}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:2}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:2}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{2:1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{2:1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{2:1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{0:1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{0:1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{0:1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:0}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:0}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:0}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-1:1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-1:1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-1:1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:-1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:-1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:-1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-2:-1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-2:-1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-2:-1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{3:3}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{3:3}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{3:3}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:3}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:3}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{1:3}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-3:1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-3:1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-3:1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-4:1}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-4:1}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{-4:1}
%endmacro
m
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{0:0}
%endmacro
m 1
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{0:0}
%endmacro
m 1,2,3
;;;; -f bin -w+all
%macro m 0-*
%rotate 1
db %{0:0}
%endmacro
m
;;;; -f bin -w+all
%macro m 3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 2-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 3-4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 1-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 0x3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 0
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 1-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 3-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 3+
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m -1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 3-a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 99999999999999999999
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 1-
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 08
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 2-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 3-4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 1-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 0x3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 0
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 1-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 3-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 3+
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m -1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 3-a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 99999999999999999999
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 1-
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 3
%macro m 08
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 2-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 3-4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 1-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 0x3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 0
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 1-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 3-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 3+
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m -1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 3-a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 99999999999999999999
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 1-
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 1
%macro m 08
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 2-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 3-4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 4
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 1-3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 0x3
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 0
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 1-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 3-*
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 3+
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m -1
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 3-a
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 99999999999999999999
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 1-
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%pragma limit params 0
%macro m 08
db %0
%endmacro
m 1,2,3
m 1
m
;;;; -f bin -w+all
%macro m 0-2 .nolist
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+.nolist
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 .nolist
db 1
%endrep
;;;; -f bin -w+all
%rep 2.nolist
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 .nolist 5
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+.nolist 5
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 .nolist 5
db 1
%endrep
;;;; -f bin -w+all
%rep 2.nolist 5
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 nolist
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+nolist
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 nolist
db 1
%endrep
;;;; -f bin -w+all
%rep 2nolist
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 5
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+5
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 5
db 1
%endrep
;;;; -f bin -w+all
%rep 25
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 .NoList
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+.NoList
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 .NoList
db 1
%endrep
;;;; -f bin -w+all
%rep 2.NoList
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 .nolist2
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+.nolist2
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 .nolist2
db 1
%endrep
;;;; -f bin -w+all
%rep 2.nolist2
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 eax
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+eax
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 eax
db 1
%endrep
;;;; -f bin -w+all
%rep 2eax
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 .other
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+.other
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 .other
db 1
%endrep
;;;; -f bin -w+all
%rep 2.other
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 ".nolist"
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+".nolist"
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 ".nolist"
db 1
%endrep
;;;; -f bin -w+all
%rep 2".nolist"
db 1
%endrep
;;;; -f bin -w+all
%macro m 0-2 %1
db %0
%defstr s [%1][%2]
db s
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%macro m 0-2+%1
db %0
%endmacro
m
m 1
m 1,2
;;;; -f bin -w+all
%rep 2 %1
db 1
%endrep
;;;; -f bin -w+all
%rep 2%1
db 1
%endrep
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-*
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 2+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1+
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 0-1 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-2+ 7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
[pragma preproc sane_empty_expansion yes]
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m ,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m {}
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1,e
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m 1, 2,
;;;; -f bin -w+all
%define e
%pragma preproc sane_empty_expansion
%macro m 1-*  7
%defstr s %0 [%1][%2]
db s
%endmacro
m {},
;;;; -f bin -w+all
%pragma limit macro-levels 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-levels 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-levels 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-levels 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_levels)
%pragma limit macro-levels 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-levels 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%pragma limit macro-tokens 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit macro-tokens 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit macro-tokens 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit macro-tokens 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(macro_tokens)
%pragma limit macro-tokens 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit macro-tokens 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%pragma limit mmacros 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit mmacros 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit mmacros 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit mmacros 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(mmacros)
%pragma limit mmacros 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit mmacros 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%pragma limit rep 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit rep 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit rep 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit rep 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(rep)
%pragma limit rep 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit rep 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%pragma limit eval 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit eval 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit eval 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit eval 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(eval)
%pragma limit eval 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit eval 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%pragma limit lines 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit lines 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit lines 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit lines 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(lines)
%pragma limit lines 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit lines 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%pragma limit params 0
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 0
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 0
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 2
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 2
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 2
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 3
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 3
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 3
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 4
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 4
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 4
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 5
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 5
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 5
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params -1
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params -1
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params -1
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 20
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 20
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 20
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params unlimited
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params unlimited
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params unlimited
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params x
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params x
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params x
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%pragma limit params 
%define a 1
%define b a
%define c b
%define d c
db a
db b
db c
db d
db a, a, a, a, b
;;;; -f bin -w+all
%pragma limit params 
%macro a 0
db 1
%endmacro
%macro b 0
a
db 2
a
%endmacro
%macro c 0
b
a
db 3
%endmacro
a
b
c
a
;;;; -f bin -w+all
%pragma limit params 
%define f(x) x+1
%define g(x) f(f(x))
db f(1)
db g(1)
db g(g(1))
%rep 3
db 5
%endrep
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 0
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 0
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 1
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 1
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 2
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 2
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 3
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 3
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 4
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 4
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 5
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 5
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 6
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 6
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 7
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 7
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%limit x
%define a %limit(params)
%pragma limit params 8
%rmacro r(x) 1
%imacro r 1-2
%if %1 > 0
db %1
r %1-1
%else
db 77
%endif
%endmacro
r 3
;;;; -f bin -w+all
%pragma limit params 8
%rimacro r 1
%if %1 > 0
db %1
%assign n %1-1
r n
%endif
%endmacro
r 4
r 2
db 5
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {a},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%$a},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%!a},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {+},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {.},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {"s"},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {1.5},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {(},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {$$},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {?},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%%a},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%if},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {@},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {#},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {\},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {0x},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {<<},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {%},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{a}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{1}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{%$b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{+}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{.}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{$}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{"s"}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{%%b}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{%if}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{#}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{?}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{2.5}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{<}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%macro m 2
%defstr s [%1%2][%2%1][%{1}%{2}x][%1 %2]
db s
%endmacro
m {!},{=}
%pop
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %+
%xdefine w %+
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%+ %1][%1 %+][%1%+%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %+ l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+
%xdefine w a %+
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ %1][%1 a %+][%1a %+%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %+ a
%xdefine w %+ a
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%+ a %1][%1 %+ a][%1%+ a%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %+ a l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a%+b
%xdefine w a%+b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a%+b %1][%1 a%+b][%1a%+b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a%+b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ b
%xdefine w a %+ b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ b %1][%1 a %+ b][%1a %+ b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ %+ b
%xdefine w a %+ %+ b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ %+ b %1][%1 a %+ %+ b][%1a %+ %+ b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ %+ b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %+ %+ a
%xdefine w %+ %+ a
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%+ %+ a %1][%1 %+ %+ a][%1%+ %+ a%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %+ %+ a l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ b %+ c
%xdefine w a %+ b %+ c
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ b %+ c %1][%1 a %+ b %+ c][%1a %+ b %+ c%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ b %+ c l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ 1 %+ 2 b
%xdefine w a %+ 1 %+ 2 b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ 1 %+ 2 b %1][%1 a %+ 1 %+ 2 b][%1a %+ 1 %+ 2 b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ 1 %+ 2 b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z "a" %+ "b"
%xdefine w "a" %+ "b"
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s ["a" %+ "b" %1][%1 "a" %+ "b"][%1"a" %+ "b"%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k "a" %+ "b" l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ "b"
%xdefine w a %+ "b"
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ "b" %1][%1 a %+ "b"][%1a %+ "b"%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ "b" l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z 1 %+ 2 3 %+ 4
%xdefine w 1 %+ 2 3 %+ 4
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [1 %+ 2 3 %+ 4 %1][%1 1 %+ 2 3 %+ 4][%11 %+ 2 3 %+ 4%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k 1 %+ 2 3 %+ 4 l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %+ %+
%xdefine w %+ %+
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%+ %+ %1][%1 %+ %+][%1%+ %+%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %+ %+ l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ %+
%xdefine w a %+ %+
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ %+ %1][%1 a %+ %+][%1a %+ %+%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ %+ l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %+a b
%xdefine w %+a b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%+a b %1][%1 %+a b][%1%+a b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %+a b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z  %+ a %+ 
%xdefine w  %+ a %+ 
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [ %+ a %+  %1][%1  %+ a %+ ][%1 %+ a %+ %2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k  %+ a %+  l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ (
%xdefine w a %+ (
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ ( %1][%1 a %+ (][%1a %+ (%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ ( l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z ( %+ a
%xdefine w ( %+ a
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [( %+ a %1][%1 ( %+ a][%1( %+ a%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k ( %+ a l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a %+ %$b
%xdefine w a %+ %$b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a %+ %$b %1][%1 a %+ %$b][%1a %+ %$b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a %+ %$b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %$b %+ a
%xdefine w %$b %+ a
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%$b %+ a %1][%1 %$b %+ a][%1%$b %+ a%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %$b %+ a l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z x %+ y
%xdefine w x %+ y
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [x %+ y %1][%1 x %+ y][%1x %+ y%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k x %+ y l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z y %+ x
%xdefine w y %+ x
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [y %+ x %1][%1 y %+ x][%1y %+ x%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k y %+ x l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z x%+1
%xdefine w x%+1
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [x%+1 %1][%1 x%+1][%1x%+1%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k x%+1 l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z . %+ a b
%xdefine w . %+ a b
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [. %+ a b %1][%1 . %+ a b][%1. %+ a b%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k . %+ a b l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a b %+ c d
%xdefine w a b %+ c d
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a b %+ c d %1][%1 a b %+ c d][%1a b %+ c d%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a b %+ c d l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z 1 a %+ b 1
%xdefine w 1 a %+ b 1
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [1 a %+ b 1 %1][%1 1 a %+ b 1][%11 a %+ b 1%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k 1 a %+ b 1 l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z a  %+  b  c
%xdefine w a  %+  b  c
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [a  %+  b  c %1][%1 a  %+  b  c][%1a  %+  b  c%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k a  %+  b  c l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$b 3
%define x q
%define y w
%define z %+ a b %+ c
%xdefine w %+ a b %+ c
%defstr s [ z ]
db s
%defstr s [ w ]
db s
%pop
;;;; -f bin -w+all
%macro m 1-2 5
%defstr s [%+ a b %+ c %1][%1 %+ a b %+ c][%1%+ a b %+ c%2]
db s
%endmacro
m k
m 1
m {a b}
m {}
;;;; -f bin -w+all
%define f(k,l) [k %+ a b %+ c l]
%defstr s f(1,2) f(a,b) f(,) f(a b,c d)
db s
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[a]]
db s
%xdefine t %[a]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[a]b]
db s
%xdefine t %[a]b
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [b%[a]]
db s
%xdefine t b%[a]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[a]%[a]]
db s
%xdefine t %[a]%[a]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [1%[a]]
db s
%xdefine t 1%[a]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[a]1]
db s
%xdefine t %[a]1
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%$%[a]]
db s
%xdefine t %$%[a]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[n]%[n]]
db s
%xdefine t %[n]%[n]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [a%[n]]
db s
%xdefine t a%[n]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[n]a]
db s
%xdefine t %[n]a
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[p]]
db s
%xdefine t %[p]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[p]if]
db s
%xdefine t %[p]if
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[a].b]
db s
%xdefine t %[a].b
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [.%[a]]
db s
%xdefine t .%[a]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [%[e]]
db s
%xdefine t %[e]
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [a%[e]b]
db s
%xdefine t a%[e]b
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%push c
%define %$q 3
%define a q
%define n 5
%define e
%define p %
%define ab 8
%define q5 77
%defstr s [a %[e] b]
db s
%xdefine t a %[e] b
%defstr s [t]
db s
%pop
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(})
db s
%defstr s f( } , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(1})
db s
%defstr s f( 1} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1})
db s
%defstr s f( {1} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1}})
db s
%defstr s f( {1}} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1},2)
db s
%defstr s f( {1},2 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(}{)
db s
%defstr s f( }{ , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({})
db s
%defstr s f( {} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({},{})
db s
%defstr s f( {},{} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1,2},3)
db s
%defstr s f( {1,2},3 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1 , 2 })
db s
%defstr s f( {1 , 2 } , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({ 1 })
db s
%defstr s f( { 1 } , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f( {1} )
db s
%defstr s f(  {1}  , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(a{1})
db s
%defstr s f( a{1} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1}a)
db s
%defstr s f( {1}a , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({{1}})
db s
%defstr s f( {{1}} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({(},2)
db s
%defstr s f( {(},2 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({)},2)
db s
%defstr s f( {)},2 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({(1,2)})
db s
%defstr s f( {(1,2)} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f((1,2))
db s
%defstr s f( (1,2) , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(((1,2),3))
db s
%defstr s f( ((1,2),3) , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1)
db s
%defstr s f( {1 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f([1,2])
db s
%defstr s f( [1,2] , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(1,{2)
db s
%defstr s f( 1,{2 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(},2)
db s
%defstr s f( },2 , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(1 },2 })
db s
%defstr s f( 1 },2 } , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1}{2})
db s
%defstr s f( {1}{2} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f({1} {2})
db s
%defstr s f( {1} {2} , 7)
db s
;;;; -f bin -w+all
%define f(x) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y) [x|y]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(!x) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(&x) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(&&x) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(!&x) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y+) [x|y]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(x+) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(x,!y+) [x|y]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(&x,&y+) [x|y]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(x,y=5) [x|y]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(=x) [x]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f() []
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
%define f(x,) [x|]
%defstr s f(}},}})
db s
%defstr s f( }},}} , 7)
db s
;;;; -f bin -w+all
db %b2hs(), 0
db 1
;;;; -f bin -w+all
db %b2hs(""), 0
db 1
;;;; -f bin -w+all
db %b2hs(1), 0
db 1
;;;; -f bin -w+all
db %b2hs("ab"), 0
db 1
;;;; -f bin -w+all
db %b2hs("ab",), 0
db 1
;;;; -f bin -w+all
db %b2hs("ab",""), 0
db 1
;;;; -f bin -w+all
db %b2hs("ab",":"), 0
db 1
;;;; -f bin -w+all
db %b2hs('ab','--'), 0
db 1
;;;; -f bin -w+all
db %b2hs("abc",":","x"), 0
db 1
;;;; -f bin -w+all
db %b2hs(a), 0
db 1
;;;; -f bin -w+all
db %b2hs(5,5), 0
db 1
;;;; -f bin -w+all
db 9 %sel(-2)
%defstr s [%sel(-2)]
db s
;;;; -f bin -w+all
db 9 %cond(-2)
%defstr s [%cond(-2)]
db s
;;;; -f bin -w+all
db 9 %sel(-2,5)
%defstr s [%sel(-2,5)]
db s
;;;; -f bin -w+all
db 9 %cond(-2,5)
%defstr s [%cond(-2,5)]
db s
;;;; -f bin -w+all
db 9 %sel(-2,5,6)
%defstr s [%sel(-2,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(-2,5,6)
%defstr s [%cond(-2,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(-2,5,6,7)
%defstr s [%sel(-2,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(-2,5,6,7)
%defstr s [%cond(-2,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(-2,{},6)
%defstr s [%sel(-2,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(-2,{},6)
%defstr s [%cond(-2,{},6)]
db s
;;;; -f bin -w+all
db 9 %sel(-1)
%defstr s [%sel(-1)]
db s
;;;; -f bin -w+all
db 9 %cond(-1)
%defstr s [%cond(-1)]
db s
;;;; -f bin -w+all
db 9 %sel(-1,5)
%defstr s [%sel(-1,5)]
db s
;;;; -f bin -w+all
db 9 %cond(-1,5)
%defstr s [%cond(-1,5)]
db s
;;;; -f bin -w+all
db 9 %sel(-1,5,6)
%defstr s [%sel(-1,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(-1,5,6)
%defstr s [%cond(-1,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(-1,5,6,7)
%defstr s [%sel(-1,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(-1,5,6,7)
%defstr s [%cond(-1,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(-1,{},6)
%defstr s [%sel(-1,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(-1,{},6)
%defstr s [%cond(-1,{},6)]
db s
;;;; -f bin -w+all
db 9 %sel(0)
%defstr s [%sel(0)]
db s
;;;; -f bin -w+all
db 9 %cond(0)
%defstr s [%cond(0)]
db s
;;;; -f bin -w+all
db 9 %sel(0,5)
%defstr s [%sel(0,5)]
db s
;;;; -f bin -w+all
db 9 %cond(0,5)
%defstr s [%cond(0,5)]
db s
;;;; -f bin -w+all
db 9 %sel(0,5,6)
%defstr s [%sel(0,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(0,5,6)
%defstr s [%cond(0,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(0,5,6,7)
%defstr s [%sel(0,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(0,5,6,7)
%defstr s [%cond(0,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(0,{},6)
%defstr s [%sel(0,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(0,{},6)
%defstr s [%cond(0,{},6)]
db s
;;;; -f bin -w+all
db 9 %sel(1)
%defstr s [%sel(1)]
db s
;;;; -f bin -w+all
db 9 %cond(1)
%defstr s [%cond(1)]
db s
;;;; -f bin -w+all
db 9 %sel(1,5)
%defstr s [%sel(1,5)]
db s
;;;; -f bin -w+all
db 9 %cond(1,5)
%defstr s [%cond(1,5)]
db s
;;;; -f bin -w+all
db 9 %sel(1,5,6)
%defstr s [%sel(1,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(1,5,6)
%defstr s [%cond(1,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(1,5,6,7)
%defstr s [%sel(1,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(1,5,6,7)
%defstr s [%cond(1,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(1,{},6)
%defstr s [%sel(1,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(1,{},6)
%defstr s [%cond(1,{},6)]
db s
;;;; -f bin -w+all
db 9 %sel(2)
%defstr s [%sel(2)]
db s
;;;; -f bin -w+all
db 9 %cond(2)
%defstr s [%cond(2)]
db s
;;;; -f bin -w+all
db 9 %sel(2,5)
%defstr s [%sel(2,5)]
db s
;;;; -f bin -w+all
db 9 %cond(2,5)
%defstr s [%cond(2,5)]
db s
;;;; -f bin -w+all
db 9 %sel(2,5,6)
%defstr s [%sel(2,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(2,5,6)
%defstr s [%cond(2,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(2,5,6,7)
%defstr s [%sel(2,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(2,5,6,7)
%defstr s [%cond(2,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(2,{},6)
%defstr s [%sel(2,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(2,{},6)
%defstr s [%cond(2,{},6)]
db s
;;;; -f bin -w+all
db 9 %sel(3)
%defstr s [%sel(3)]
db s
;;;; -f bin -w+all
db 9 %cond(3)
%defstr s [%cond(3)]
db s
;;;; -f bin -w+all
db 9 %sel(3,5)
%defstr s [%sel(3,5)]
db s
;;;; -f bin -w+all
db 9 %cond(3,5)
%defstr s [%cond(3,5)]
db s
;;;; -f bin -w+all
db 9 %sel(3,5,6)
%defstr s [%sel(3,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(3,5,6)
%defstr s [%cond(3,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(3,5,6,7)
%defstr s [%sel(3,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(3,5,6,7)
%defstr s [%cond(3,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(3,{},6)
%defstr s [%sel(3,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(3,{},6)
%defstr s [%cond(3,{},6)]
db s
;;;; -f bin -w+all
db 9 %sel(4)
%defstr s [%sel(4)]
db s
;;;; -f bin -w+all
db 9 %cond(4)
%defstr s [%cond(4)]
db s
;;;; -f bin -w+all
db 9 %sel(4,5)
%defstr s [%sel(4,5)]
db s
;;;; -f bin -w+all
db 9 %cond(4,5)
%defstr s [%cond(4,5)]
db s
;;;; -f bin -w+all
db 9 %sel(4,5,6)
%defstr s [%sel(4,5,6)]
db s
;;;; -f bin -w+all
db 9 %cond(4,5,6)
%defstr s [%cond(4,5,6)]
db s
;;;; -f bin -w+all
db 9 %sel(4,5,6,7)
%defstr s [%sel(4,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %cond(4,5,6,7)
%defstr s [%cond(4,5,6,7)]
db s
;;;; -f bin -w+all
db 9 %sel(4,{},6)
%defstr s [%sel(4,{},6)]
db s
;;;; -f bin -w+all
db 9 %cond(4,{},6)
%defstr s [%cond(4,{},6)]
db s
;;;; -f bin -w+all
db %hex(255,0)
%strlen n %hex(255,0)
dw n
;;;; -f bin -w+all
db %num(255,0)
%strlen n %num(255,0)
dw n
;;;; -f bin -w+all
db %hex(0,0)
%strlen n %hex(0,0)
dw n
;;;; -f bin -w+all
db %num(0,0)
%strlen n %num(0,0)
dw n
;;;; -f bin -w+all
db %hex(-5,0)
%strlen n %hex(-5,0)
dw n
;;;; -f bin -w+all
db %num(-5,0)
%strlen n %num(-5,0)
dw n
;;;; -f bin -w+all
db %hex(255,1)
%strlen n %hex(255,1)
dw n
;;;; -f bin -w+all
db %num(255,1)
%strlen n %num(255,1)
dw n
;;;; -f bin -w+all
db %hex(0,1)
%strlen n %hex(0,1)
dw n
;;;; -f bin -w+all
db %num(0,1)
%strlen n %num(0,1)
dw n
;;;; -f bin -w+all
db %hex(-5,1)
%strlen n %hex(-5,1)
dw n
;;;; -f bin -w+all
db %num(-5,1)
%strlen n %num(-5,1)
dw n
;;;; -f bin -w+all
db %hex(255,-1)
%strlen n %hex(255,-1)
dw n
;;;; -f bin -w+all
db %num(255,-1)
%strlen n %num(255,-1)
dw n
;;;; -f bin -w+all
db %hex(0,-1)
%strlen n %hex(0,-1)
dw n
;;;; -f bin -w+all
db %num(0,-1)
%strlen n %num(0,-1)
dw n
;;;; -f bin -w+all
db %hex(-5,-1)
%strlen n %hex(-5,-1)
dw n
;;;; -f bin -w+all
db %num(-5,-1)
%strlen n %num(-5,-1)
dw n
;;;; -f bin -w+all
db %hex(255,4)
%strlen n %hex(255,4)
dw n
;;;; -f bin -w+all
db %num(255,4)
%strlen n %num(255,4)
dw n
;;;; -f bin -w+all
db %hex(0,4)
%strlen n %hex(0,4)
dw n
;;;; -f bin -w+all
db %num(0,4)
%strlen n %num(0,4)
dw n
;;;; -f bin -w+all
db %hex(-5,4)
%strlen n %hex(-5,4)
dw n
;;;; -f bin -w+all
db %num(-5,4)
%strlen n %num(-5,4)
dw n
;;;; -f bin -w+all
db %hex(255,-4)
%strlen n %hex(255,-4)
dw n
;;;; -f bin -w+all
db %num(255,-4)
%strlen n %num(255,-4)
dw n
;;;; -f bin -w+all
db %hex(0,-4)
%strlen n %hex(0,-4)
dw n
;;;; -f bin -w+all
db %num(0,-4)
%strlen n %num(0,-4)
dw n
;;;; -f bin -w+all
db %hex(-5,-4)
%strlen n %hex(-5,-4)
dw n
;;;; -f bin -w+all
db %num(-5,-4)
%strlen n %num(-5,-4)
dw n
;;;; -f bin -w+all
db %hex(255,64)
%strlen n %hex(255,64)
dw n
;;;; -f bin -w+all
db %num(255,64)
%strlen n %num(255,64)
dw n
;;;; -f bin -w+all
db %hex(0,64)
%strlen n %hex(0,64)
dw n
;;;; -f bin -w+all
db %num(0,64)
%strlen n %num(0,64)
dw n
;;;; -f bin -w+all
db %hex(-5,64)
%strlen n %hex(-5,64)
dw n
;;;; -f bin -w+all
db %num(-5,64)
%strlen n %num(-5,64)
dw n
;;;; -f bin -w+all
db %hex(255,65)
%strlen n %hex(255,65)
dw n
;;;; -f bin -w+all
db %num(255,65)
%strlen n %num(255,65)
dw n
;;;; -f bin -w+all
db %hex(0,65)
%strlen n %hex(0,65)
dw n
;;;; -f bin -w+all
db %num(0,65)
%strlen n %num(0,65)
dw n
;;;; -f bin -w+all
db %hex(-5,65)
%strlen n %hex(-5,65)
dw n
;;;; -f bin -w+all
db %num(-5,65)
%strlen n %num(-5,65)
dw n
;;;; -f bin -w+all
db %hex(255,-65)
%strlen n %hex(255,-65)
dw n
;;;; -f bin -w+all
db %num(255,-65)
%strlen n %num(255,-65)
dw n
;;;; -f bin -w+all
db %hex(0,-65)
%strlen n %hex(0,-65)
dw n
;;;; -f bin -w+all
db %num(0,-65)
%strlen n %num(0,-65)
dw n
;;;; -f bin -w+all
db %hex(-5,-65)
%strlen n %hex(-5,-65)
dw n
;;;; -f bin -w+all
db %num(-5,-65)
%strlen n %num(-5,-65)
dw n
;;;; -f bin -w+all
db %hex(255,256)
%strlen n %hex(255,256)
dw n
;;;; -f bin -w+all
db %num(255,256)
%strlen n %num(255,256)
dw n
;;;; -f bin -w+all
db %hex(0,256)
%strlen n %hex(0,256)
dw n
;;;; -f bin -w+all
db %num(0,256)
%strlen n %num(0,256)
dw n
;;;; -f bin -w+all
db %hex(-5,256)
%strlen n %hex(-5,256)
dw n
;;;; -f bin -w+all
db %num(-5,256)
%strlen n %num(-5,256)
dw n
;;;; -f bin -w+all
db %hex(255,257)
%strlen n %hex(255,257)
dw n
;;;; -f bin -w+all
db %num(255,257)
%strlen n %num(255,257)
dw n
;;;; -f bin -w+all
db %hex(0,257)
%strlen n %hex(0,257)
dw n
;;;; -f bin -w+all
db %num(0,257)
%strlen n %num(0,257)
dw n
;;;; -f bin -w+all
db %hex(-5,257)
%strlen n %hex(-5,257)
dw n
;;;; -f bin -w+all
db %num(-5,257)
%strlen n %num(-5,257)
dw n
;;;; -f bin -w+all
db %hex(255,-256)
%strlen n %hex(255,-256)
dw n
;;;; -f bin -w+all
db %num(255,-256)
%strlen n %num(255,-256)
dw n
;;;; -f bin -w+all
db %hex(0,-256)
%strlen n %hex(0,-256)
dw n
;;;; -f bin -w+all
db %num(0,-256)
%strlen n %num(0,-256)
dw n
;;;; -f bin -w+all
db %hex(-5,-256)
%strlen n %hex(-5,-256)
dw n
;;;; -f bin -w+all
db %num(-5,-256)
%strlen n %num(-5,-256)
dw n
;;;; -f bin -w+all
db %hex(255,-257)
%strlen n %hex(255,-257)
dw n
;;;; -f bin -w+all
db %num(255,-257)
%strlen n %num(255,-257)
dw n
;;;; -f bin -w+all
db %hex(0,-257)
%strlen n %hex(0,-257)
dw n
;;;; -f bin -w+all
db %num(0,-257)
%strlen n %num(0,-257)
dw n
;;;; -f bin -w+all
db %hex(-5,-257)
%strlen n %hex(-5,-257)
dw n
;;;; -f bin -w+all
db %num(-5,-257)
%strlen n %num(-5,-257)
dw n
;;;; -f bin -w+all
db %hex(255,1024)
%strlen n %hex(255,1024)
dw n
;;;; -f bin -w+all
db %num(255,1024)
%strlen n %num(255,1024)
dw n
;;;; -f bin -w+all
db %hex(0,1024)
%strlen n %hex(0,1024)
dw n
;;;; -f bin -w+all
db %num(0,1024)
%strlen n %num(0,1024)
dw n
;;;; -f bin -w+all
db %hex(-5,1024)
%strlen n %hex(-5,1024)
dw n
;;;; -f bin -w+all
db %num(-5,1024)
%strlen n %num(-5,1024)
dw n
;;;; -f bin -w+all
db %hex(255,1025)
%strlen n %hex(255,1025)
dw n
;;;; -f bin -w+all
db %num(255,1025)
%strlen n %num(255,1025)
dw n
;;;; -f bin -w+all
db %hex(0,1025)
%strlen n %hex(0,1025)
dw n
;;;; -f bin -w+all
db %num(0,1025)
%strlen n %num(0,1025)
dw n
;;;; -f bin -w+all
db %hex(-5,1025)
%strlen n %hex(-5,1025)
dw n
;;;; -f bin -w+all
db %num(-5,1025)
%strlen n %num(-5,1025)
dw n
;;;; -f bin -w+all
db %hex(255,-1024)
%strlen n %hex(255,-1024)
dw n
;;;; -f bin -w+all
db %num(255,-1024)
%strlen n %num(255,-1024)
dw n
;;;; -f bin -w+all
db %hex(0,-1024)
%strlen n %hex(0,-1024)
dw n
;;;; -f bin -w+all
db %num(0,-1024)
%strlen n %num(0,-1024)
dw n
;;;; -f bin -w+all
db %hex(-5,-1024)
%strlen n %hex(-5,-1024)
dw n
;;;; -f bin -w+all
db %num(-5,-1024)
%strlen n %num(-5,-1024)
dw n
;;;; -f bin -w+all
db %hex(255,-1025)
%strlen n %hex(255,-1025)
dw n
;;;; -f bin -w+all
db %num(255,-1025)
%strlen n %num(255,-1025)
dw n
;;;; -f bin -w+all
db %hex(0,-1025)
%strlen n %hex(0,-1025)
dw n
;;;; -f bin -w+all
db %num(0,-1025)
%strlen n %num(0,-1025)
dw n
;;;; -f bin -w+all
db %hex(-5,-1025)
%strlen n %hex(-5,-1025)
dw n
;;;; -f bin -w+all
db %num(-5,-1025)
%strlen n %num(-5,-1025)
dw n
;;;; -f bin -w+all
db %hex(255,4096)
%strlen n %hex(255,4096)
dw n
;;;; -f bin -w+all
db %num(255,4096)
%strlen n %num(255,4096)
dw n
;;;; -f bin -w+all
db %hex(0,4096)
%strlen n %hex(0,4096)
dw n
;;;; -f bin -w+all
db %num(0,4096)
%strlen n %num(0,4096)
dw n
;;;; -f bin -w+all
db %hex(-5,4096)
%strlen n %hex(-5,4096)
dw n
;;;; -f bin -w+all
db %num(-5,4096)
%strlen n %num(-5,4096)
dw n
;;;; -f bin -w+all
db %hex(255,4097)
%strlen n %hex(255,4097)
dw n
;;;; -f bin -w+all
db %num(255,4097)
%strlen n %num(255,4097)
dw n
;;;; -f bin -w+all
db %hex(0,4097)
%strlen n %hex(0,4097)
dw n
;;;; -f bin -w+all
db %num(0,4097)
%strlen n %num(0,4097)
dw n
;;;; -f bin -w+all
db %hex(-5,4097)
%strlen n %hex(-5,4097)
dw n
;;;; -f bin -w+all
db %num(-5,4097)
%strlen n %num(-5,4097)
dw n
;;;; -f bin -w+all
db %hex(255,99999)
%strlen n %hex(255,99999)
dw n
;;;; -f bin -w+all
db %num(255,99999)
%strlen n %num(255,99999)
dw n
;;;; -f bin -w+all
db %hex(0,99999)
%strlen n %hex(0,99999)
dw n
;;;; -f bin -w+all
db %num(0,99999)
%strlen n %num(0,99999)
dw n
;;;; -f bin -w+all
db %hex(-5,99999)
%strlen n %hex(-5,99999)
dw n
;;;; -f bin -w+all
db %num(-5,99999)
%strlen n %num(-5,99999)
dw n
;;;; -f bin -w+all
bits 64
default rel
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default rel
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default rel
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64
default abs
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default abs
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default abs
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64
default rel, bnd
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default rel, bnd
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default rel, bnd
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64
default nobnd
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default nobnd
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default nobnd
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64
default rel, fs:rel
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default rel, fs:rel
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default rel, fs:rel
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64
default gs:abs
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default gs:abs
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default gs:abs
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64
default fs:rel, gs:rel
%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64
default fs:rel, gs:rel
%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64
default fs:rel, gs:rel
%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
bits 64

%macro m 0-*
db %0
%rep %0
%defstr s %1
db s
%rotate 1
%endrep
%endmacro
m __?DEFAULT?__
;;;; -f bin -w+all
bits 64

%xdefine o __?DEFAULT?__
default abs
default o
mov eax, [5]
mov eax, [fs:5]
mov eax, [gs:5]
jmp x
x:
;;;; -f bin -w+all
bits 64

%define f(a,b,c,d+) d a
%defstr s f(__?DEFAULT?__)
db s
%xdefine o __?DEFAULT?__
%ifidn o, notfsgs
db 1
%endif
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a) <a>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,b) <a.b>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,b,c) <a.b.c>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a+) <a>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,b+) <a.b>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,b,c+) <a.b.c>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,b,c,d+) <a.b.c.d>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,b=5) <a.b>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(=a,b) <a.b>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,&b+) <a.b>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8,9),1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8,9,10),1,2)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f::2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8,9):2,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8):4,1,2,3,4)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(),1,2)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8,9,10,11),1,2)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8,9,10,11):2,1,2)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8))]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f::3,1,2,3)]
db s
;;;; -f bin -w+all
%define f(a,!b+) <a.b>
%defstr s [%map(f:(8,,9),1,2)]
db s
;;;; -f bin -w+all
%substr s "abcde" -1
db s, 5
db %substr("abcde",-1), 6
;;;; -f bin -w+all
%substr s "abcde" -1,0
db s, 5
db %substr("abcde",-1,0), 6
;;;; -f bin -w+all
%substr s "abcde" -1,1
db s, 5
db %substr("abcde",-1,1), 6
;;;; -f bin -w+all
%substr s "abcde" -1,2
db s, 5
db %substr("abcde",-1,2), 6
;;;; -f bin -w+all
%substr s "abcde" -1,9
db s, 5
db %substr("abcde",-1,9), 6
;;;; -f bin -w+all
%substr s "abcde" -1,-1
db s, 5
db %substr("abcde",-1,-1), 6
;;;; -f bin -w+all
%substr s "abcde" -1,-2
db s, 5
db %substr("abcde",-1,-2), 6
;;;; -f bin -w+all
%substr s "abcde" -1,-5
db s, 5
db %substr("abcde",-1,-5), 6
;;;; -f bin -w+all
%substr s "abcde" -1,-6
db s, 5
db %substr("abcde",-1,-6), 6
;;;; -f bin -w+all
%substr s "abcde" -1,-9
db s, 5
db %substr("abcde",-1,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 0
db s, 5
db %substr("abcde",0), 6
;;;; -f bin -w+all
%substr s "abcde" 0,0
db s, 5
db %substr("abcde",0,0), 6
;;;; -f bin -w+all
%substr s "abcde" 0,1
db s, 5
db %substr("abcde",0,1), 6
;;;; -f bin -w+all
%substr s "abcde" 0,2
db s, 5
db %substr("abcde",0,2), 6
;;;; -f bin -w+all
%substr s "abcde" 0,9
db s, 5
db %substr("abcde",0,9), 6
;;;; -f bin -w+all
%substr s "abcde" 0,-1
db s, 5
db %substr("abcde",0,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 0,-2
db s, 5
db %substr("abcde",0,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 0,-5
db s, 5
db %substr("abcde",0,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 0,-6
db s, 5
db %substr("abcde",0,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 0,-9
db s, 5
db %substr("abcde",0,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 1
db s, 5
db %substr("abcde",1), 6
;;;; -f bin -w+all
%substr s "abcde" 1,0
db s, 5
db %substr("abcde",1,0), 6
;;;; -f bin -w+all
%substr s "abcde" 1,1
db s, 5
db %substr("abcde",1,1), 6
;;;; -f bin -w+all
%substr s "abcde" 1,2
db s, 5
db %substr("abcde",1,2), 6
;;;; -f bin -w+all
%substr s "abcde" 1,9
db s, 5
db %substr("abcde",1,9), 6
;;;; -f bin -w+all
%substr s "abcde" 1,-1
db s, 5
db %substr("abcde",1,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 1,-2
db s, 5
db %substr("abcde",1,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 1,-5
db s, 5
db %substr("abcde",1,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 1,-6
db s, 5
db %substr("abcde",1,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 1,-9
db s, 5
db %substr("abcde",1,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 2
db s, 5
db %substr("abcde",2), 6
;;;; -f bin -w+all
%substr s "abcde" 2,0
db s, 5
db %substr("abcde",2,0), 6
;;;; -f bin -w+all
%substr s "abcde" 2,1
db s, 5
db %substr("abcde",2,1), 6
;;;; -f bin -w+all
%substr s "abcde" 2,2
db s, 5
db %substr("abcde",2,2), 6
;;;; -f bin -w+all
%substr s "abcde" 2,9
db s, 5
db %substr("abcde",2,9), 6
;;;; -f bin -w+all
%substr s "abcde" 2,-1
db s, 5
db %substr("abcde",2,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 2,-2
db s, 5
db %substr("abcde",2,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 2,-5
db s, 5
db %substr("abcde",2,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 2,-6
db s, 5
db %substr("abcde",2,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 2,-9
db s, 5
db %substr("abcde",2,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 3
db s, 5
db %substr("abcde",3), 6
;;;; -f bin -w+all
%substr s "abcde" 3,0
db s, 5
db %substr("abcde",3,0), 6
;;;; -f bin -w+all
%substr s "abcde" 3,1
db s, 5
db %substr("abcde",3,1), 6
;;;; -f bin -w+all
%substr s "abcde" 3,2
db s, 5
db %substr("abcde",3,2), 6
;;;; -f bin -w+all
%substr s "abcde" 3,9
db s, 5
db %substr("abcde",3,9), 6
;;;; -f bin -w+all
%substr s "abcde" 3,-1
db s, 5
db %substr("abcde",3,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 3,-2
db s, 5
db %substr("abcde",3,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 3,-5
db s, 5
db %substr("abcde",3,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 3,-6
db s, 5
db %substr("abcde",3,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 3,-9
db s, 5
db %substr("abcde",3,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 4
db s, 5
db %substr("abcde",4), 6
;;;; -f bin -w+all
%substr s "abcde" 4,0
db s, 5
db %substr("abcde",4,0), 6
;;;; -f bin -w+all
%substr s "abcde" 4,1
db s, 5
db %substr("abcde",4,1), 6
;;;; -f bin -w+all
%substr s "abcde" 4,2
db s, 5
db %substr("abcde",4,2), 6
;;;; -f bin -w+all
%substr s "abcde" 4,9
db s, 5
db %substr("abcde",4,9), 6
;;;; -f bin -w+all
%substr s "abcde" 4,-1
db s, 5
db %substr("abcde",4,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 4,-2
db s, 5
db %substr("abcde",4,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 4,-5
db s, 5
db %substr("abcde",4,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 4,-6
db s, 5
db %substr("abcde",4,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 4,-9
db s, 5
db %substr("abcde",4,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 5
db s, 5
db %substr("abcde",5), 6
;;;; -f bin -w+all
%substr s "abcde" 5,0
db s, 5
db %substr("abcde",5,0), 6
;;;; -f bin -w+all
%substr s "abcde" 5,1
db s, 5
db %substr("abcde",5,1), 6
;;;; -f bin -w+all
%substr s "abcde" 5,2
db s, 5
db %substr("abcde",5,2), 6
;;;; -f bin -w+all
%substr s "abcde" 5,9
db s, 5
db %substr("abcde",5,9), 6
;;;; -f bin -w+all
%substr s "abcde" 5,-1
db s, 5
db %substr("abcde",5,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 5,-2
db s, 5
db %substr("abcde",5,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 5,-5
db s, 5
db %substr("abcde",5,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 5,-6
db s, 5
db %substr("abcde",5,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 5,-9
db s, 5
db %substr("abcde",5,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 6
db s, 5
db %substr("abcde",6), 6
;;;; -f bin -w+all
%substr s "abcde" 6,0
db s, 5
db %substr("abcde",6,0), 6
;;;; -f bin -w+all
%substr s "abcde" 6,1
db s, 5
db %substr("abcde",6,1), 6
;;;; -f bin -w+all
%substr s "abcde" 6,2
db s, 5
db %substr("abcde",6,2), 6
;;;; -f bin -w+all
%substr s "abcde" 6,9
db s, 5
db %substr("abcde",6,9), 6
;;;; -f bin -w+all
%substr s "abcde" 6,-1
db s, 5
db %substr("abcde",6,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 6,-2
db s, 5
db %substr("abcde",6,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 6,-5
db s, 5
db %substr("abcde",6,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 6,-6
db s, 5
db %substr("abcde",6,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 6,-9
db s, 5
db %substr("abcde",6,-9), 6
;;;; -f bin -w+all
%substr s "abcde" 7
db s, 5
db %substr("abcde",7), 6
;;;; -f bin -w+all
%substr s "abcde" 7,0
db s, 5
db %substr("abcde",7,0), 6
;;;; -f bin -w+all
%substr s "abcde" 7,1
db s, 5
db %substr("abcde",7,1), 6
;;;; -f bin -w+all
%substr s "abcde" 7,2
db s, 5
db %substr("abcde",7,2), 6
;;;; -f bin -w+all
%substr s "abcde" 7,9
db s, 5
db %substr("abcde",7,9), 6
;;;; -f bin -w+all
%substr s "abcde" 7,-1
db s, 5
db %substr("abcde",7,-1), 6
;;;; -f bin -w+all
%substr s "abcde" 7,-2
db s, 5
db %substr("abcde",7,-2), 6
;;;; -f bin -w+all
%substr s "abcde" 7,-5
db s, 5
db %substr("abcde",7,-5), 6
;;;; -f bin -w+all
%substr s "abcde" 7,-6
db s, 5
db %substr("abcde",7,-6), 6
;;;; -f bin -w+all
%substr s "abcde" 7,-9
db s, 5
db %substr("abcde",7,-9), 6
;;;; -f bin -w+all
%substr s "" -1
db s, 5
db %substr("",-1), 6
;;;; -f bin -w+all
%substr s "" -1,0
db s, 5
db %substr("",-1,0), 6
;;;; -f bin -w+all
%substr s "" -1,1
db s, 5
db %substr("",-1,1), 6
;;;; -f bin -w+all
%substr s "" -1,2
db s, 5
db %substr("",-1,2), 6
;;;; -f bin -w+all
%substr s "" -1,9
db s, 5
db %substr("",-1,9), 6
;;;; -f bin -w+all
%substr s "" -1,-1
db s, 5
db %substr("",-1,-1), 6
;;;; -f bin -w+all
%substr s "" -1,-2
db s, 5
db %substr("",-1,-2), 6
;;;; -f bin -w+all
%substr s "" -1,-5
db s, 5
db %substr("",-1,-5), 6
;;;; -f bin -w+all
%substr s "" -1,-6
db s, 5
db %substr("",-1,-6), 6
;;;; -f bin -w+all
%substr s "" -1,-9
db s, 5
db %substr("",-1,-9), 6
;;;; -f bin -w+all
%substr s "" 0
db s, 5
db %substr("",0), 6
;;;; -f bin -w+all
%substr s "" 0,0
db s, 5
db %substr("",0,0), 6
;;;; -f bin -w+all
%substr s "" 0,1
db s, 5
db %substr("",0,1), 6
;;;; -f bin -w+all
%substr s "" 0,2
db s, 5
db %substr("",0,2), 6
;;;; -f bin -w+all
%substr s "" 0,9
db s, 5
db %substr("",0,9), 6
;;;; -f bin -w+all
%substr s "" 0,-1
db s, 5
db %substr("",0,-1), 6
;;;; -f bin -w+all
%substr s "" 0,-2
db s, 5
db %substr("",0,-2), 6
;;;; -f bin -w+all
%substr s "" 0,-5
db s, 5
db %substr("",0,-5), 6
;;;; -f bin -w+all
%substr s "" 0,-6
db s, 5
db %substr("",0,-6), 6
;;;; -f bin -w+all
%substr s "" 0,-9
db s, 5
db %substr("",0,-9), 6
;;;; -f bin -w+all
%substr s "" 1
db s, 5
db %substr("",1), 6
;;;; -f bin -w+all
%substr s "" 1,0
db s, 5
db %substr("",1,0), 6
;;;; -f bin -w+all
%substr s "" 1,1
db s, 5
db %substr("",1,1), 6
;;;; -f bin -w+all
%substr s "" 1,2
db s, 5
db %substr("",1,2), 6
;;;; -f bin -w+all
%substr s "" 1,9
db s, 5
db %substr("",1,9), 6
;;;; -f bin -w+all
%substr s "" 1,-1
db s, 5
db %substr("",1,-1), 6
;;;; -f bin -w+all
%substr s "" 1,-2
db s, 5
db %substr("",1,-2), 6
;;;; -f bin -w+all
%substr s "" 1,-5
db s, 5
db %substr("",1,-5), 6
;;;; -f bin -w+all
%substr s "" 1,-6
db s, 5
db %substr("",1,-6), 6
;;;; -f bin -w+all
%substr s "" 1,-9
db s, 5
db %substr("",1,-9), 6
;;;; -f bin -w+all
%substr s "" 2
db s, 5
db %substr("",2), 6
;;;; -f bin -w+all
%substr s "" 2,0
db s, 5
db %substr("",2,0), 6
;;;; -f bin -w+all
%substr s "" 2,1
db s, 5
db %substr("",2,1), 6
;;;; -f bin -w+all
%substr s "" 2,2
db s, 5
db %substr("",2,2), 6
;;;; -f bin -w+all
%substr s "" 2,9
db s, 5
db %substr("",2,9), 6
;;;; -f bin -w+all
%substr s "" 2,-1
db s, 5
db %substr("",2,-1), 6
;;;; -f bin -w+all
%substr s "" 2,-2
db s, 5
db %substr("",2,-2), 6
;;;; -f bin -w+all
%substr s "" 2,-5
db s, 5
db %substr("",2,-5), 6
;;;; -f bin -w+all
%substr s "" 2,-6
db s, 5
db %substr("",2,-6), 6
;;;; -f bin -w+all
%substr s "" 2,-9
db s, 5
db %substr("",2,-9), 6
;;;; -f bin -w+all
%substr s "" 3
db s, 5
db %substr("",3), 6
;;;; -f bin -w+all
%substr s "" 3,0
db s, 5
db %substr("",3,0), 6
;;;; -f bin -w+all
%substr s "" 3,1
db s, 5
db %substr("",3,1), 6
;;;; -f bin -w+all
%substr s "" 3,2
db s, 5
db %substr("",3,2), 6
;;;; -f bin -w+all
%substr s "" 3,9
db s, 5
db %substr("",3,9), 6
;;;; -f bin -w+all
%substr s "" 3,-1
db s, 5
db %substr("",3,-1), 6
;;;; -f bin -w+all
%substr s "" 3,-2
db s, 5
db %substr("",3,-2), 6
;;;; -f bin -w+all
%substr s "" 3,-5
db s, 5
db %substr("",3,-5), 6
;;;; -f bin -w+all
%substr s "" 3,-6
db s, 5
db %substr("",3,-6), 6
;;;; -f bin -w+all
%substr s "" 3,-9
db s, 5
db %substr("",3,-9), 6
;;;; -f bin -w+all
%substr s "" 4
db s, 5
db %substr("",4), 6
;;;; -f bin -w+all
%substr s "" 4,0
db s, 5
db %substr("",4,0), 6
;;;; -f bin -w+all
%substr s "" 4,1
db s, 5
db %substr("",4,1), 6
;;;; -f bin -w+all
%substr s "" 4,2
db s, 5
db %substr("",4,2), 6
;;;; -f bin -w+all
%substr s "" 4,9
db s, 5
db %substr("",4,9), 6
;;;; -f bin -w+all
%substr s "" 4,-1
db s, 5
db %substr("",4,-1), 6
;;;; -f bin -w+all
%substr s "" 4,-2
db s, 5
db %substr("",4,-2), 6
;;;; -f bin -w+all
%substr s "" 4,-5
db s, 5
db %substr("",4,-5), 6
;;;; -f bin -w+all
%substr s "" 4,-6
db s, 5
db %substr("",4,-6), 6
;;;; -f bin -w+all
%substr s "" 4,-9
db s, 5
db %substr("",4,-9), 6
;;;; -f bin -w+all
%substr s "" 5
db s, 5
db %substr("",5), 6
;;;; -f bin -w+all
%substr s "" 5,0
db s, 5
db %substr("",5,0), 6
;;;; -f bin -w+all
%substr s "" 5,1
db s, 5
db %substr("",5,1), 6
;;;; -f bin -w+all
%substr s "" 5,2
db s, 5
db %substr("",5,2), 6
;;;; -f bin -w+all
%substr s "" 5,9
db s, 5
db %substr("",5,9), 6
;;;; -f bin -w+all
%substr s "" 5,-1
db s, 5
db %substr("",5,-1), 6
;;;; -f bin -w+all
%substr s "" 5,-2
db s, 5
db %substr("",5,-2), 6
;;;; -f bin -w+all
%substr s "" 5,-5
db s, 5
db %substr("",5,-5), 6
;;;; -f bin -w+all
%substr s "" 5,-6
db s, 5
db %substr("",5,-6), 6
;;;; -f bin -w+all
%substr s "" 5,-9
db s, 5
db %substr("",5,-9), 6
;;;; -f bin -w+all
%substr s "" 6
db s, 5
db %substr("",6), 6
;;;; -f bin -w+all
%substr s "" 6,0
db s, 5
db %substr("",6,0), 6
;;;; -f bin -w+all
%substr s "" 6,1
db s, 5
db %substr("",6,1), 6
;;;; -f bin -w+all
%substr s "" 6,2
db s, 5
db %substr("",6,2), 6
;;;; -f bin -w+all
%substr s "" 6,9
db s, 5
db %substr("",6,9), 6
;;;; -f bin -w+all
%substr s "" 6,-1
db s, 5
db %substr("",6,-1), 6
;;;; -f bin -w+all
%substr s "" 6,-2
db s, 5
db %substr("",6,-2), 6
;;;; -f bin -w+all
%substr s "" 6,-5
db s, 5
db %substr("",6,-5), 6
;;;; -f bin -w+all
%substr s "" 6,-6
db s, 5
db %substr("",6,-6), 6
;;;; -f bin -w+all
%substr s "" 6,-9
db s, 5
db %substr("",6,-9), 6
;;;; -f bin -w+all
%substr s "" 7
db s, 5
db %substr("",7), 6
;;;; -f bin -w+all
%substr s "" 7,0
db s, 5
db %substr("",7,0), 6
;;;; -f bin -w+all
%substr s "" 7,1
db s, 5
db %substr("",7,1), 6
;;;; -f bin -w+all
%substr s "" 7,2
db s, 5
db %substr("",7,2), 6
;;;; -f bin -w+all
%substr s "" 7,9
db s, 5
db %substr("",7,9), 6
;;;; -f bin -w+all
%substr s "" 7,-1
db s, 5
db %substr("",7,-1), 6
;;;; -f bin -w+all
%substr s "" 7,-2
db s, 5
db %substr("",7,-2), 6
;;;; -f bin -w+all
%substr s "" 7,-5
db s, 5
db %substr("",7,-5), 6
;;;; -f bin -w+all
%substr s "" 7,-6
db s, 5
db %substr("",7,-6), 6
;;;; -f bin -w+all
%substr s "" 7,-9
db s, 5
db %substr("",7,-9), 6
;;;; -f bin -w+all
%substr s "a" -1
db s, 5
db %substr("a",-1), 6
;;;; -f bin -w+all
%substr s "a" -1,0
db s, 5
db %substr("a",-1,0), 6
;;;; -f bin -w+all
%substr s "a" -1,1
db s, 5
db %substr("a",-1,1), 6
;;;; -f bin -w+all
%substr s "a" -1,2
db s, 5
db %substr("a",-1,2), 6
;;;; -f bin -w+all
%substr s "a" -1,9
db s, 5
db %substr("a",-1,9), 6
;;;; -f bin -w+all
%substr s "a" -1,-1
db s, 5
db %substr("a",-1,-1), 6
;;;; -f bin -w+all
%substr s "a" -1,-2
db s, 5
db %substr("a",-1,-2), 6
;;;; -f bin -w+all
%substr s "a" -1,-5
db s, 5
db %substr("a",-1,-5), 6
;;;; -f bin -w+all
%substr s "a" -1,-6
db s, 5
db %substr("a",-1,-6), 6
;;;; -f bin -w+all
%substr s "a" -1,-9
db s, 5
db %substr("a",-1,-9), 6
;;;; -f bin -w+all
%substr s "a" 0
db s, 5
db %substr("a",0), 6
;;;; -f bin -w+all
%substr s "a" 0,0
db s, 5
db %substr("a",0,0), 6
;;;; -f bin -w+all
%substr s "a" 0,1
db s, 5
db %substr("a",0,1), 6
;;;; -f bin -w+all
%substr s "a" 0,2
db s, 5
db %substr("a",0,2), 6
;;;; -f bin -w+all
%substr s "a" 0,9
db s, 5
db %substr("a",0,9), 6
;;;; -f bin -w+all
%substr s "a" 0,-1
db s, 5
db %substr("a",0,-1), 6
;;;; -f bin -w+all
%substr s "a" 0,-2
db s, 5
db %substr("a",0,-2), 6
;;;; -f bin -w+all
%substr s "a" 0,-5
db s, 5
db %substr("a",0,-5), 6
;;;; -f bin -w+all
%substr s "a" 0,-6
db s, 5
db %substr("a",0,-6), 6
;;;; -f bin -w+all
%substr s "a" 0,-9
db s, 5
db %substr("a",0,-9), 6
;;;; -f bin -w+all
%substr s "a" 1
db s, 5
db %substr("a",1), 6
;;;; -f bin -w+all
%substr s "a" 1,0
db s, 5
db %substr("a",1,0), 6
;;;; -f bin -w+all
%substr s "a" 1,1
db s, 5
db %substr("a",1,1), 6
;;;; -f bin -w+all
%substr s "a" 1,2
db s, 5
db %substr("a",1,2), 6
;;;; -f bin -w+all
%substr s "a" 1,9
db s, 5
db %substr("a",1,9), 6
;;;; -f bin -w+all
%substr s "a" 1,-1
db s, 5
db %substr("a",1,-1), 6
;;;; -f bin -w+all
%substr s "a" 1,-2
db s, 5
db %substr("a",1,-2), 6
;;;; -f bin -w+all
%substr s "a" 1,-5
db s, 5
db %substr("a",1,-5), 6
;;;; -f bin -w+all
%substr s "a" 1,-6
db s, 5
db %substr("a",1,-6), 6
;;;; -f bin -w+all
%substr s "a" 1,-9
db s, 5
db %substr("a",1,-9), 6
;;;; -f bin -w+all
%substr s "a" 2
db s, 5
db %substr("a",2), 6
;;;; -f bin -w+all
%substr s "a" 2,0
db s, 5
db %substr("a",2,0), 6
;;;; -f bin -w+all
%substr s "a" 2,1
db s, 5
db %substr("a",2,1), 6
;;;; -f bin -w+all
%substr s "a" 2,2
db s, 5
db %substr("a",2,2), 6
;;;; -f bin -w+all
%substr s "a" 2,9
db s, 5
db %substr("a",2,9), 6
;;;; -f bin -w+all
%substr s "a" 2,-1
db s, 5
db %substr("a",2,-1), 6
;;;; -f bin -w+all
%substr s "a" 2,-2
db s, 5
db %substr("a",2,-2), 6
;;;; -f bin -w+all
%substr s "a" 2,-5
db s, 5
db %substr("a",2,-5), 6
;;;; -f bin -w+all
%substr s "a" 2,-6
db s, 5
db %substr("a",2,-6), 6
;;;; -f bin -w+all
%substr s "a" 2,-9
db s, 5
db %substr("a",2,-9), 6
;;;; -f bin -w+all
%substr s "a" 3
db s, 5
db %substr("a",3), 6
;;;; -f bin -w+all
%substr s "a" 3,0
db s, 5
db %substr("a",3,0), 6
;;;; -f bin -w+all
%substr s "a" 3,1
db s, 5
db %substr("a",3,1), 6
;;;; -f bin -w+all
%substr s "a" 3,2
db s, 5
db %substr("a",3,2), 6
;;;; -f bin -w+all
%substr s "a" 3,9
db s, 5
db %substr("a",3,9), 6
;;;; -f bin -w+all
%substr s "a" 3,-1
db s, 5
db %substr("a",3,-1), 6
;;;; -f bin -w+all
%substr s "a" 3,-2
db s, 5
db %substr("a",3,-2), 6
;;;; -f bin -w+all
%substr s "a" 3,-5
db s, 5
db %substr("a",3,-5), 6
;;;; -f bin -w+all
%substr s "a" 3,-6
db s, 5
db %substr("a",3,-6), 6
;;;; -f bin -w+all
%substr s "a" 3,-9
db s, 5
db %substr("a",3,-9), 6
;;;; -f bin -w+all
%substr s "a" 4
db s, 5
db %substr("a",4), 6
;;;; -f bin -w+all
%substr s "a" 4,0
db s, 5
db %substr("a",4,0), 6
;;;; -f bin -w+all
%substr s "a" 4,1
db s, 5
db %substr("a",4,1), 6
;;;; -f bin -w+all
%substr s "a" 4,2
db s, 5
db %substr("a",4,2), 6
;;;; -f bin -w+all
%substr s "a" 4,9
db s, 5
db %substr("a",4,9), 6
;;;; -f bin -w+all
%substr s "a" 4,-1
db s, 5
db %substr("a",4,-1), 6
;;;; -f bin -w+all
%substr s "a" 4,-2
db s, 5
db %substr("a",4,-2), 6
;;;; -f bin -w+all
%substr s "a" 4,-5
db s, 5
db %substr("a",4,-5), 6
;;;; -f bin -w+all
%substr s "a" 4,-6
db s, 5
db %substr("a",4,-6), 6
;;;; -f bin -w+all
%substr s "a" 4,-9
db s, 5
db %substr("a",4,-9), 6
;;;; -f bin -w+all
%substr s "a" 5
db s, 5
db %substr("a",5), 6
;;;; -f bin -w+all
%substr s "a" 5,0
db s, 5
db %substr("a",5,0), 6
;;;; -f bin -w+all
%substr s "a" 5,1
db s, 5
db %substr("a",5,1), 6
;;;; -f bin -w+all
%substr s "a" 5,2
db s, 5
db %substr("a",5,2), 6
;;;; -f bin -w+all
%substr s "a" 5,9
db s, 5
db %substr("a",5,9), 6
;;;; -f bin -w+all
%substr s "a" 5,-1
db s, 5
db %substr("a",5,-1), 6
;;;; -f bin -w+all
%substr s "a" 5,-2
db s, 5
db %substr("a",5,-2), 6
;;;; -f bin -w+all
%substr s "a" 5,-5
db s, 5
db %substr("a",5,-5), 6
;;;; -f bin -w+all
%substr s "a" 5,-6
db s, 5
db %substr("a",5,-6), 6
;;;; -f bin -w+all
%substr s "a" 5,-9
db s, 5
db %substr("a",5,-9), 6
;;;; -f bin -w+all
%substr s "a" 6
db s, 5
db %substr("a",6), 6
;;;; -f bin -w+all
%substr s "a" 6,0
db s, 5
db %substr("a",6,0), 6
;;;; -f bin -w+all
%substr s "a" 6,1
db s, 5
db %substr("a",6,1), 6
;;;; -f bin -w+all
%substr s "a" 6,2
db s, 5
db %substr("a",6,2), 6
;;;; -f bin -w+all
%substr s "a" 6,9
db s, 5
db %substr("a",6,9), 6
;;;; -f bin -w+all
%substr s "a" 6,-1
db s, 5
db %substr("a",6,-1), 6
;;;; -f bin -w+all
%substr s "a" 6,-2
db s, 5
db %substr("a",6,-2), 6
;;;; -f bin -w+all
%substr s "a" 6,-5
db s, 5
db %substr("a",6,-5), 6
;;;; -f bin -w+all
%substr s "a" 6,-6
db s, 5
db %substr("a",6,-6), 6
;;;; -f bin -w+all
%substr s "a" 6,-9
db s, 5
db %substr("a",6,-9), 6
;;;; -f bin -w+all
%substr s "a" 7
db s, 5
db %substr("a",7), 6
;;;; -f bin -w+all
%substr s "a" 7,0
db s, 5
db %substr("a",7,0), 6
;;;; -f bin -w+all
%substr s "a" 7,1
db s, 5
db %substr("a",7,1), 6
;;;; -f bin -w+all
%substr s "a" 7,2
db s, 5
db %substr("a",7,2), 6
;;;; -f bin -w+all
%substr s "a" 7,9
db s, 5
db %substr("a",7,9), 6
;;;; -f bin -w+all
%substr s "a" 7,-1
db s, 5
db %substr("a",7,-1), 6
;;;; -f bin -w+all
%substr s "a" 7,-2
db s, 5
db %substr("a",7,-2), 6
;;;; -f bin -w+all
%substr s "a" 7,-5
db s, 5
db %substr("a",7,-5), 6
;;;; -f bin -w+all
%substr s "a" 7,-6
db s, 5
db %substr("a",7,-6), 6
;;;; -f bin -w+all
%substr s "a" 7,-9
db s, 5
db %substr("a",7,-9), 6
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c

%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c

%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear defalias
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear defalias
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear define
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear define
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear alldefine
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear alldefine
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear alldef
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear alldef
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear ctx define
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear ctx define
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear ctx defalias
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear ctx defalias
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear context alldefine
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear context alldefine
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear global define
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear global define
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear nonmacro
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear nonmacro
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear all
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear all
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%aliases on
%define c 5
db a
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%aliases on
%define c 5
db %$a
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a


%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a


%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear defalias

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear defalias

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear define

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear define

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear alldefine

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear alldefine

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear alldef

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear alldef

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear ctx define

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear ctx define

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear ctx defalias

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear ctx defalias

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear context alldefine

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear context alldefine

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear global define

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear global define

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear nonmacro

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear nonmacro

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%clear all

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%clear all

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
db 1 a
%aliases on

%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
db 1 %$a
%aliases on

%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5

db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5

db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear defalias
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear defalias
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear define
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear define
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear alldefine
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear alldefine
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear alldef
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear alldef
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear ctx define
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear ctx define
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear ctx defalias
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear ctx defalias
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear context alldefine
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear context alldefine
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear global define
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear global define
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear nonmacro
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear nonmacro
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%clear all
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%clear all
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define a 5
%aliases on
db b
%undef a
%ifdef b
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$a 5
%aliases on
db %$b
%undef %$a
%ifdef %$b
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3

%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3

%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear defalias
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear defalias
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear define
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear define
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear alldefine
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear alldefine
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear alldef
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear alldef
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear ctx define
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear ctx define
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear ctx defalias
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear ctx defalias
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear context alldefine
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear context alldefine
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear global define
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear global define
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear nonmacro
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear nonmacro
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%clear all
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%clear all
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%define b 3
%aliases on
%undefalias a
%ifdef a
db 1
%endif
db b
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%define %$b 3
%aliases on
%undefalias %$a
%ifdef %$a
db 1
%endif
db %$b
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c

%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c

%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear defalias
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear defalias
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear define
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear define
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear alldefine
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear alldefine
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear alldef
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear alldef
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear ctx define
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear ctx define
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear ctx defalias
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear ctx defalias
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear context alldefine
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear context alldefine
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear global define
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear global define
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear nonmacro
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear nonmacro
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%clear all
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%clear all
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias a b
%defalias b c
%aliases on
%defalias c d
%defalias d e
%define e 4
db a
%undef a
%ifdef e
db 1
%endif
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%defalias %$a %$b
%defalias %$b c
%aliases on
%defalias c d
%defalias d e
%define e 4
db %$a
%undef %$a
%ifdef e
db 1
%endif
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b

db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b

db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear defalias
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear defalias
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear define
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear define
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear alldefine
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear alldefine
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear alldef
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear alldef
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear ctx define
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear ctx define
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear ctx defalias
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear ctx defalias
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear context alldefine
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear context alldefine
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear global define
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear global define
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear nonmacro
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear nonmacro
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%clear all
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%clear all
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define b(x) x
%defalias a b
%aliases on
db a(5)
%define a(x,y) x+y
db b(1,2)
db b(7)
%ifdef a
db 91
%endif
%ifdefalias a
db 92
%endif
%pop
;;;; -f bin -w+all
%push k
%define %$b(x) x
%defalias %$a %$b
%aliases on
db %$a(5)
%define %$a(x,y) x+y
db %$b(1,2)
db %$b(7)
%ifdef %$a
db 91
%endif
%ifdefalias %$a
db 92
%endif
%pop
;;;; -f bin -w+all
%define a 1
%define a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%idefine a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%defalias a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%idefalias a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%define a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%idefine a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%defalias a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%idefalias a b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef a
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%define A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%idefine A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%defalias A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%idefalias A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%define A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%idefine A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%defalias A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%idefalias A b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef A
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%define B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%idefine B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%defalias B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%define a 1
%idefalias B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%define B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%idefine B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%defalias B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
;;;; -f bin -w+all
%idefine a 1
%idefalias B b
%define b 6
%ifdef a
db 1
%endif
%ifdef A
db 2
%endif
%defstr s a A B
db s
%undef B
%defstr s a A B
db s
