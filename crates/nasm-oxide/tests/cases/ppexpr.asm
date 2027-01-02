;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd a - x
dd x + x
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f elf32 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f elf32 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dq 5 < 5
dq 5 > 5
dq a - b
dq b - a
dq d - a
dq d - $
dq $ - $$
dq $$ - $
dq a - $$
dq d - $$
dq a + a - a
dq a + d - d
dq a - $ - $
dq a * 1
dq a * -1
dq -a
dq -a + d
dq d - d + 7
dq later - $
dq d - later
dq later - later2
dq x
dq x + 5
dq x - $
dq x - x
dq x - a
dq x + a - $
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dq a - d
dq $ - d
dq a + b
dq a + d
dq d - $ - $
dq d + d - $
dq d - a - a
dq d - a - $$
dq a * 2
dq -d
dq a * d
dq a * later
dq later * a
dq later * later2
dq later * 3
dq 3 * later
dq later + d
dq seg a
dq seg d
dq seg later
dq seg 5
dq seg (a - d)
dq a wrt d
dq a wrt later
dq a wrt 5
dq a wrt seg d
dq d wrt seg a
dq a - x
dq x + x
dq x - $ - $
dq x wrt seg x
dq seg x
dq ~a
dq !a
dq ~later
dq a | 1
dq a & d
dq a << 1
dq later | 1
dq a / 2
dq 4 / later
dq a && 1
dq a ? 1 : 2
dq later ? 1 : 2
later:
later2:
;;;; --reproducible -f win32 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a * 1
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x + a - $
dd eax - eax
later:
later2:
;;;; --reproducible -f win32 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd a - $ - $
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd a * -1
dd -a
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd seg a
dd seg d
dd seg later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x wrt seg x
dd seg x
dd x + a - $
dd eax - eax
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a - x
dd x + x
dd x - $ - $
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dq 5 < 5
dq 5 > 5
dq a - b
dq b - a
dq d - a
dq d - $
dq $ - $$
dq $$ - $
dq a - $$
dq d - $$
dq a + a - a
dq a + d - d
dq a - $ - $
dq a * 1
dq a * -1
dq -a
dq -a + d
dq d - d + 7
dq later - $
dq d - later
dq later - later2
dq seg a
dq seg d
dq seg later
dq a wrt 5
dq a wrt seg d
dq d wrt seg a
dq x
dq x + 5
dq x - $
dq x - x
dq x - a
dq x wrt seg x
dq seg x
dq x + a - $
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dq a - d
dq $ - d
dq a + b
dq a + d
dq d - $ - $
dq d + d - $
dq d - a - a
dq d - a - $$
dq a * 2
dq -d
dq a * d
dq a * later
dq later * a
dq later * later2
dq later * 3
dq 3 * later
dq later + d
dq seg 5
dq seg (a - d)
dq a wrt d
dq a wrt later
dq a - x
dq x + x
dq x - $ - $
dq ~a
dq !a
dq ~later
dq a | 1
dq a & d
dq a << 1
dq later | 1
dq a / 2
dq 4 / later
dq a && 1
dq a ? 1 : 2
dq later ? 1 : 2
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a * 1
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd seg a
dd seg d
dd seg later
dd a wrt seg d
dd d wrt seg a
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x wrt seg x
dd seg x
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd a - $ - $
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd a * -1
dd -a
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg 5
dd seg (a - d)
dd a wrt d
dd a - x
dd x + x
dd x - $ - $
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f macho64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x - $
dd x - x
dd x - a
dd eax - eax
later:
later2:
;;;; -f macho64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd d - a
dd $ - d
dd a + b
dd a + d
dd a + a - a
dd a + d - d
dd a - $ - $
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 1
dd a * 2
dd a * -1
dd -a
dd -a + d
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd x
dd x + 5
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd x + a - $
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f macho64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dq 5 < 5
dq 5 > 5
dq a - b
dq b - a
dq d - $
dq $ - $$
dq $$ - $
dq a - $$
dq d - $$
dq a + a - a
dq a + d - d
dq a * 1
dq d - d + 7
dq later - $
dq d - later
dq later - later2
dq x
dq x + 5
dq x - $
dq x - x
dq x - a
dq x + a - $
later:
later2:
;;;; -f macho64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dq a - d
dq d - a
dq $ - d
dq a + b
dq a + d
dq a - $ - $
dq d - $ - $
dq d + d - $
dq d - a - a
dq d - a - $$
dq a * 2
dq a * -1
dq -a
dq -a + d
dq -d
dq a * d
dq a * later
dq later * a
dq later * later2
dq later * 3
dq 3 * later
dq later + d
dq seg a
dq seg d
dq seg later
dq seg 5
dq seg (a - d)
dq a wrt d
dq a wrt later
dq a wrt 5
dq a wrt seg d
dq d wrt seg a
dq a - x
dq x + x
dq x - $ - $
dq x wrt seg x
dq seg x
dq ~a
dq !a
dq ~later
dq a | 1
dq a & d
dq a << 1
dq later | 1
dq a / 2
dq 4 / later
dq a && 1
dq a ? 1 : 2
dq later ? 1 : 2
later:
later2:
;;;; -f aout -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f aout -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f aoutb -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f aoutb -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f as86 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 >= 5
dd 5 >= 6
dd 6 >= 5
dd 5 <=> 5
dd 5 <=> 6
dd 6 <=> 5
dd 5 <= 5
dd 5 < 5
dd 5 > 5
dd a >= a
dd b >= a
dd a <=> b
dd a == d
dd a - b
dd b - a
dd d - a
dd d - $
dd $ - $$
dd $$ - $
dd a - $$
dd d - $$
dd a + a - a
dd a + d - d
dd a - $ - $
dd a * 1
dd a * -1
dd -a
dd -a + d
dd d - d + 7
dd later - $
dd d - later
dd later - later2
dd x
dd x + 5
dd x - $
dd x - x
dd x - a
dd x + a - $
dd eax - eax
later:
later2:
;;;; -f as86 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a <=> d
dd a - d
dd $ - d
dd a + b
dd a + d
dd d - $ - $
dd d + d - $
dd d - a - a
dd d - a - $$
dd a * 2
dd -d
dd a * d
dd a * later
dd later * a
dd later * later2
dd later * 3
dd 3 * later
dd later + d
dd later >= 4
dd ilog2e(8)
dd ilog2w(9)
dd ilog2f(9)
dd ilog2c(9)
dd ilog2e(9)
dd ilog2c(1)
dd ilog2f(0)
dd seg a
dd seg d
dd seg later
dd seg 5
dd seg (a - d)
dd a wrt d
dd a wrt later
dd a wrt 5
dd a wrt seg d
dd d wrt seg a
dd a - x
dd x + x
dd x - $ - $
dd x wrt seg x
dd seg x
dd eax
dd eax + 5
dd eax * 2
dd eax + eax
dd eax + ebx
dd eax + a
dd eax + later
dd 2 * eax + ebx
dd eax * later
dd eax * ebx
dd -eax
dd eax - $
dd ~a
dd !a
dd ~later
dd a | 1
dd a & d
dd a << 1
dd later | 1
dd a / 2
dd 4 / later
dd a && 1
dd a ? 1 : 2
dd later ? 1 : 2
dd eax ? 1 : 2
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
times 5 int3
times b - a int3
times a - a + 16 int3
times x int3
times later - later int3
times $ - $$ int3
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
times a int3
times later int3
times eax int3
times 16 wrt 3 int3
times seg a int3
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
resb 5
resb b - a
resb a - a + 16
resb x
resb later - later
resb $ - $$
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
resb a
resb later
resb eax
resb 16 wrt 3
resb seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
align b - a
align a - a + 16
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
align 5
align a
align later
align eax
align x
align later - later
align $ - $$
align 16 wrt 3
align seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 4 dup (5)
dd 4 dup (a)
dd 4 dup (b - a)
dd 4 dup (later)
dd 4 dup (a - a + 16)
dd 4 dup (x)
dd 4 dup (later - later)
dd 4 dup ($ - $$)
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 4 dup (eax)
dd 4 dup (16 wrt 3)
dd 4 dup (seg a)
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 dup (1)
dd b - a dup (1)
dd a - a + 16 dup (1)
dd x dup (1)
dd later - later dup (1)
dd $ - $$ dup (1)
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a dup (1)
dd later dup (1)
dd eax dup (1)
dd 16 wrt 3 dup (1)
dd seg a dup (1)
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
db 5
db a
db b - a
db later
db a - a + 16
db x
db later - later
db $ - $$
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
db eax
db 16 wrt 3
db seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dw 5
dw a
dw b - a
dw later
dw a - a + 16
dw x
dw later - later
dw $ - $$
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dw eax
dw 16 wrt 3
dw seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, 5
mov eax, a
mov eax, b - a
mov eax, later
mov eax, eax
mov eax, a - a + 16
mov eax, x
mov eax, later - later
mov eax, $ - $$
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, 16 wrt 3
mov eax, seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, [5]
mov eax, [a]
mov eax, [b - a]
mov eax, [later]
mov eax, [eax]
mov eax, [a - a + 16]
mov eax, [x]
mov eax, [later - later]
mov eax, [$ - $$]
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, [16 wrt 3]
mov eax, [seg a]
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
jmp 5
jmp a
jmp b - a
jmp later
jmp eax
jmp a - a + 16
jmp x
jmp later - later
jmp $ - $$
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
jmp 16 wrt 3
jmp seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
push 5
push a
push b - a
push later
push eax
push a - a + 16
push x
push later - later
push $ - $$
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
push 16 wrt 3
push seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
times 5 int3
times b - a int3
times a - a + 16 int3
times later - later int3
times $ - $$ int3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
times a int3
times later int3
times eax int3
times x int3
times 16 wrt 3 int3
times seg a int3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
resb 5
resb b - a
resb a - a + 16
resb later - later
resb $ - $$
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
resb a
resb later
resb eax
resb x
resb 16 wrt 3
resb seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
align b - a
align a - a + 16
align $ - $$
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
align 5
align a
align later
align eax
align x
align later - later
align 16 wrt 3
align seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 4 dup (5)
dd 4 dup (a)
dd 4 dup (b - a)
dd 4 dup (later)
dd 4 dup (a - a + 16)
dd 4 dup (x)
dd 4 dup (later - later)
dd 4 dup ($ - $$)
dd 4 dup (16 wrt 3)
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 4 dup (eax)
dd 4 dup (seg a)
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 dup (1)
dd b - a dup (1)
dd a - a + 16 dup (1)
dd later - later dup (1)
dd $ - $$ dup (1)
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a dup (1)
dd later dup (1)
dd eax dup (1)
dd x dup (1)
dd 16 wrt 3 dup (1)
dd seg a dup (1)
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
db 5
db a
db b - a
db later
db a - a + 16
db x
db later - later
db $ - $$
db 16 wrt 3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
db eax
db seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dw 5
dw a
dw b - a
dw later
dw a - a + 16
dw x
dw later - later
dw $ - $$
dw 16 wrt 3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dw eax
dw seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, 5
mov eax, a
mov eax, b - a
mov eax, later
mov eax, eax
mov eax, a - a + 16
mov eax, x
mov eax, later - later
mov eax, $ - $$
mov eax, 16 wrt 3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, [5]
mov eax, [a]
mov eax, [b - a]
mov eax, [later]
mov eax, [eax]
mov eax, [a - a + 16]
mov eax, [x]
mov eax, [later - later]
mov eax, [$ - $$]
mov eax, [16 wrt 3]
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, [seg a]
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
jmp 5
jmp a
jmp b - a
jmp later
jmp a - a + 16
jmp x
jmp later - later
jmp $ - $$
jmp 16 wrt 3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
jmp eax
jmp seg a
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
push 5
push a
push b - a
push later
push a - a + 16
push x
push later - later
push $ - $$
push 16 wrt 3
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
push eax
push seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
times 5 int3
times b - a int3
times a - a + 16 int3
times later - later int3
times $ - $$ int3
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
times a int3
times later int3
times eax int3
times x int3
times 16 wrt 3 int3
times seg a int3
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
resb 5
resb b - a
resb a - a + 16
resb later - later
resb $ - $$
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
resb a
resb later
resb eax
resb x
resb 16 wrt 3
resb seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
align b - a
align a - a + 16
align $ - $$
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
align 5
align a
align later
align eax
align x
align later - later
align 16 wrt 3
align seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 4 dup (5)
dd 4 dup (a)
dd 4 dup (b - a)
dd 4 dup (later)
dd 4 dup (a - a + 16)
dd 4 dup (x)
dd 4 dup (later - later)
dd 4 dup ($ - $$)
dd 4 dup (16 wrt 3)
dd 4 dup (seg a)
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 4 dup (eax)
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 5 dup (1)
dd b - a dup (1)
dd a - a + 16 dup (1)
dd later - later dup (1)
dd $ - $$ dup (1)
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd a dup (1)
dd later dup (1)
dd eax dup (1)
dd x dup (1)
dd 16 wrt 3 dup (1)
dd seg a dup (1)
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
db 5
db a
db b - a
db later
db a - a + 16
db x
db later - later
db $ - $$
db 16 wrt 3
db seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
db eax
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dw 5
dw a
dw b - a
dw later
dw a - a + 16
dw x
dw later - later
dw $ - $$
dw 16 wrt 3
dw seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dw eax
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, 5
mov eax, a
mov eax, b - a
mov eax, later
mov eax, eax
mov eax, a - a + 16
mov eax, x
mov eax, later - later
mov eax, $ - $$
mov eax, 16 wrt 3
mov eax, seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, [5]
mov eax, [a]
mov eax, [b - a]
mov eax, [later]
mov eax, [eax]
mov eax, [a - a + 16]
mov eax, [x]
mov eax, [later - later]
mov eax, [$ - $$]
mov eax, [16 wrt 3]
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
mov eax, [seg a]
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
jmp 5
jmp a
jmp b - a
jmp later
jmp a - a + 16
jmp x
jmp later - later
jmp $ - $$
jmp 16 wrt 3
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
jmp eax
jmp seg a
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
push 5
push a
push b - a
push later
push a - a + 16
push x
push later - later
push $ - $$
push 16 wrt 3
later:
later2:
;;;; --reproducible -f win64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
push eax
push seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
times 5 int3
times b - a int3
times a - a + 16 int3
times later - later int3
times $ - $$ int3
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
times a int3
times later int3
times eax int3
times x int3
times 16 wrt 3 int3
times seg a int3
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
resb 5
resb b - a
resb a - a + 16
resb later - later
resb $ - $$
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
resb a
resb later
resb eax
resb x
resb 16 wrt 3
resb seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
align b - a
align a - a + 16
align $ - $$
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
align 5
align a
align later
align eax
align x
align later - later
align 16 wrt 3
align seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dd 4 dup (5)
dd 4 dup (a)
dd 4 dup (b - a)
dd 4 dup (later)
dd 4 dup (a - a + 16)
dd 4 dup (x)
dd 4 dup (later - later)
dd 4 dup ($ - $$)
dd 4 dup (16 wrt 3)
dd 4 dup (seg a)
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dd 4 dup (eax)
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dd 5 dup (1)
dd b - a dup (1)
dd a - a + 16 dup (1)
dd later - later dup (1)
dd $ - $$ dup (1)
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dd a dup (1)
dd later dup (1)
dd eax dup (1)
dd x dup (1)
dd 16 wrt 3 dup (1)
dd seg a dup (1)
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
db 5
db b - a
db a - a + 16
db later - later
db $ - $$
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
db a
db later
db eax
db x
db 16 wrt 3
db seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dw 5
dw a
dw b - a
dw later
dw a - a + 16
dw x
dw later - later
dw $ - $$
dw 16 wrt 3
dw seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
dw eax
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
mov eax, 5
mov eax, a
mov eax, b - a
mov eax, later
mov eax, eax
mov eax, a - a + 16
mov eax, x
mov eax, later - later
mov eax, $ - $$
mov eax, 16 wrt 3
mov eax, seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
mov eax, [5]
mov eax, [a]
mov eax, [b - a]
mov eax, [later]
mov eax, [eax]
mov eax, [a - a + 16]
mov eax, [x]
mov eax, [later - later]
mov eax, [$ - $$]
mov eax, [16 wrt 3]
mov eax, [seg a]
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
jmp a
jmp later
jmp eax
jmp x
jmp seg a
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
jmp 5
jmp b - a
jmp a - a + 16
jmp later - later
jmp $ - $$
jmp 16 wrt 3
later:
later2:
;;;; -f obj -w+all
extern x
segment data
dd 1, 2
d: dd 3
segment text
nop
a: nop
b: nop
push 5
push a
push b - a
push later
push eax
push a - a + 16
push x
push later - later
push $ - $$
push 16 wrt 3
push seg a
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute 5
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute a
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute b - a
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute later
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute eax
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute a - a + 16
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute x
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute later - later
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute $ - $$
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute 16 wrt 3
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute seg a
q: resb 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ 5
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ a
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ b - a
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ later
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ eax
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ a - a + 16
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ x
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ later - later
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ $ - $$
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ 16 wrt 3
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ seg a
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q 5
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q a
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q b - a
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q later
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q eax
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q a - a + 16
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q x
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q later - later
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q $ - $$
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q 16 wrt 3
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q seg a
dd q
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if 5
dd 1
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if a
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if b - a
dd 1
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if later
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if eax
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if a - a + 16
dd 1
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if x
dd 1
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if later - later
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if $ - $$
dd 1
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if 16 wrt 3
%endif
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f bin -w+all
x equ 9
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if seg a
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute 5
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute a
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute b - a
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute later
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute eax
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute a - a + 16
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute x
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute later - later
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute $ - $$
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute 16 wrt 3
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
absolute seg a
q: resb 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ 5
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ a
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ b - a
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ later
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ eax
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ a - a + 16
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ x
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ later - later
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ $ - $$
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ 16 wrt 3
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
q equ seg a
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q 5
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q a
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q b - a
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q later
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q eax
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q a - a + 16
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q x
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q later - later
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q $ - $$
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q 16 wrt 3
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%assign q seg a
dd q
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if 5
dd 1
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if a
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if b - a
dd 1
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if later
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if eax
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if a - a + 16
dd 1
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if x
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if later - later
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if $ - $$
dd 1
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if 16 wrt 3
%endif
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
dd 1
later:
later2:
;;;; -f elf64 -w+all
extern x
segment .data
dd 1, 2
d: dd 3
segment .text
nop
a: nop
b: nop
%if seg a
%endif
later:
later2:
;;;; -E -w+all
a:
%assign q $
dd q
;;;; -E -w+all
a:
%assign q $$
dd q
;;;; -E -w+all
a:
%assign q a
dd q
;;;; -E -w+all
a:
%assign q 5
dd q
;;;; -E -w+all
a:
%assign q $ + 1
dd q
;;;; -E -w+all
a:
%assign q later
dd q
;;;; -E -w+all
a:
%if $
dd 1
%endif
;;;; -E -w+all
a:
%if $$
dd 1
%endif
;;;; -E -w+all
a:
%if a
dd 1
%endif
;;;; -E -w+all
a:
%if 5
dd 1
%endif
;;;; -E -w+all
a:
%if $ + 1
dd 1
%endif
;;;; -E -w+all
a:
%if later
dd 1
%endif
;;;; -E -w+all
a:
%rep $
nop
%endrep
;;;; -E -w+all
a:
%rep $$
nop
%endrep
;;;; -E -w+all
a:
%rep a
nop
%endrep
;;;; -E -w+all
a:
%rep 5
nop
%endrep
;;;; -E -w+all
a:
%rep $ + 1
nop
%endrep
;;;; -E -w+all
a:
%rep later
nop
%endrep
;;;; -f bin
a equ 0x10:5
%substr b "xyz" a - a + 3
db b
