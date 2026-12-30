;;;; -f obj2 --reproducible -w+all
segment CODE
db 1
;;;; -f obj2 --reproducible -w+all
segment CODE class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment TEXT
db 1
;;;; -f obj2 --reproducible -w+all
segment TEXT class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment CODE32
db 1
;;;; -f obj2 --reproducible -w+all
segment CODE32 class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment TEXT32
db 1
;;;; -f obj2 --reproducible -w+all
segment TEXT32 class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment CONST
db 1
;;;; -f obj2 --reproducible -w+all
segment CONST class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment CONST32
db 1
;;;; -f obj2 --reproducible -w+all
segment CONST32 class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment DATA
db 1
;;;; -f obj2 --reproducible -w+all
segment DATA class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment DATA32
db 1
;;;; -f obj2 --reproducible -w+all
segment DATA32 class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment BSS
db 1
;;;; -f obj2 --reproducible -w+all
segment BSS class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment BSS32
db 1
;;;; -f obj2 --reproducible -w+all
segment BSS32 class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment STACK
db 1
;;;; -f obj2 --reproducible -w+all
segment STACK class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment STACK32
db 1
;;;; -f obj2 --reproducible -w+all
segment STACK32 class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment code
db 1
;;;; -f obj2 --reproducible -w+all
segment code class=MINE
db 1
;;;; -f obj2 --reproducible -w+all
segment OTHER
db 1
;;;; -f obj2 --reproducible -w+all
segment OTHER class=MINE
db 1
;;;; -f obj --reproducible -w+all
segment CODE
db 1
;;;; -f obj2 --reproducible -w+all
segment a use16
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a use16
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a use32
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a use32
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a USE16
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a USE16
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a use32 use16
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a use32 use16
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a use16 use32
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a use16 use32
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a public
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a public
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a private public
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a private public
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a stack public
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a stack public
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a common public
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a common public
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a use16 class=X
db 1
segment b
dw 2
;;;; -f obj --reproducible -w+all
segment a use16 class=X
db 1
segment b
dw 2
;;;; -f obj2 --reproducible -w+all
segment a use32
db 1
segment b use32
dd a, b
group g a b
;;;; -f obj --reproducible -w+all
segment a absolute=0
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=1
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x3fff
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x40000
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0xb800
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x3fffffff
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x40000000
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x7fffffff
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x80000000
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=-1
x: resb 1
segment b
mov ax, [x]
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x40
x: resb 1
sectalign 2
resb 1
segment b
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x40
x: resb 1
sectalign 16
resb 1
segment b
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x40
x: resb 1
sectalign 64
resb 1
segment b
mov ax, seg x
;;;; -f obj --reproducible -w+all
segment a absolute=0x40
x: resb 1
sectalign 4096
resb 1
segment b
mov ax, seg x
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd seg x
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd seg x + 1
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd seg x + 0x10000
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dw seg x
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd x
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd seg y
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd seg y + 1
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dw seg y
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd a
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd a + 1
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dd 5 wrt 5
;;;; -f obj --reproducible -w+all
extern y
segment a
x: db seg x
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dq x
;;;; -f obj --reproducible -w+all
extern y
segment a
x: dq seg x
;;;; -f obj --reproducible -w+all
extern p:wrt later
extern q:wrt other
extern r:wrt later
extern s:wrt a
segment a
dw p, q, r, s
dw seg p, seg q, seg r, seg s
segment later
db 1
segment other
db 2
;;;; -f obj --reproducible -w+all
extern p:wrt g
extern q:wrt h
extern r:wrt g
segment a
dw p, q, r
dw seg p, seg q, seg r
segment b
db 1
group g a
group h b
;;;; -f obj --reproducible -w+all
extern p:wrt never
segment a
dw p
dw seg p
;;;; -f obj --reproducible -w+all
segment a
dw p
dw seg p
extern p
;;;; -f obj --reproducible -w+all
segment a
dw seg p
extern p:wrt later
segment later
db 1
;;;; -f obj --reproducible -w+all
extern e0
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
extern e255
extern e256
extern e257
extern e258
extern e259
extern e260
extern e261
extern e262
extern e263
extern e264
extern e265
extern e266
extern e267
extern e268
extern e269
extern e270
extern e271
extern e272
extern e273
extern e274
extern e275
extern e276
extern e277
extern e278
extern e279
extern e280
extern e281
extern e282
extern e283
extern e284
extern e285
extern e286
extern e287
extern e288
extern e289
extern e290
extern e291
extern e292
extern e293
extern e294
extern e295
extern e296
extern e297
extern e298
extern e299
segment a
dw e0, seg e0
dw e1, seg e1
dw e63, seg e63
dw e64, seg e64
dw e126, seg e126
dw e127, seg e127
dw e128, seg e128
dw e129, seg e129
dw e255, seg e255
dw e256, seg e256
dw e257, seg e257
dw e299, seg e299
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x y]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x y 5]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x y z]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x 5]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x resident]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x nodata]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x parm=3]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x parm=z]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[export x other]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[import]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[import x]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[import x y]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[import x y z]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[uppercase]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[uppercase yes]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[uppercase no]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[uppercase 7]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[group]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[group g]
global x
;;;; -f obj --reproducible -w+all
segment a
x: db 1
[group g a]
global x
;;;; -f obj --reproducible -w+all
%pragma obj nodepend
segment a
db 1
;;;; -f obj --reproducible -w+all
%pragma obj other
segment a
db 1
;;;; -f obj --reproducible -w+all
%pragma obj nodepend yes
segment a
db 1
;;;; -f obj --reproducible -g -F borland
segment a
x: db 1
..@y: db 2
.z: db 3
extern e
global x
w equ 5
segment b
v: dw 1
..start: nop
;;;; -f bin -w+all
org 0x100
section .text start=0x100
db 1
section .data
db 2
;;;; -f bin -w+all
org 0x100
section .text start=0xff
db 1
section .data
db 2
;;;; -f bin -w+all
org 0x100
section .text start=0x101
db 1
section .data
db 2
;;;; -f bin -w+all
org 0x101
section .text align=16
db 1
section b follows=.text align=8
db 2
section c follows=b
db 3
;;;; -f bin -w+all
[map	all]
org 0x100
db 1
section .data
db 2
section .bss
x: resb 3
;;;; -f bin -w+all
[map 	 brief]
org 0x100
db 1
section .data
db 2
section .bss
x: resb 3
;;;; -f bin -w+all
[map all	stdout]
org 0x100
db 1
section .data
db 2
section .bss
x: resb 3
;;;; -f bin -w+all
[map	]
org 0x100
db 1
section .data
db 2
section .bss
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section a 
db 2
section b follows=.text
db 3
section c follows=a
db 4
;;;; -f bin -w+all
section .text
db 1
section a 
db 2
section b follows=.text
db 3
section c follows=a
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a follows=c
db 2
section b 
db 3
section c follows=.text
db 4
;;;; -f bin -w+all
section .text
db 1
section a follows=c
db 2
section b 
db 3
section c follows=.text
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a follows=b
db 2
section b follows=c
db 3
section c follows=.text
db 4
;;;; -f bin -w+all
section .text
db 1
section a follows=b
db 2
section b follows=c
db 3
section c follows=.text
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a follows=.text
db 2
section b follows=.text
db 3
section c 
db 4
;;;; -f bin -w+all
section .text
db 1
section a follows=.text
db 2
section b follows=.text
db 3
section c 
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a follows=a
db 2
section b 
db 3
section c 
db 4
;;;; -f bin -w+all
section .text
db 1
section a follows=a
db 2
section b 
db 3
section c 
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a follows=none
db 2
section b 
db 3
section c 
db 4
;;;; -f bin -w+all
section .text
db 1
section a follows=none
db 2
section b 
db 3
section c 
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=b
db 2
section b vfollows=c
db 3
section c vstart=0x500
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=b
db 2
section b vfollows=c
db 3
section c vstart=0x500
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=b
db 2
section b vfollows=a
db 3
section c 
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=b
db 2
section b vfollows=a
db 3
section c 
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=b
db 2
section b vfollows=c
db 3
section c vfollows=a
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=b
db 2
section b vfollows=c
db 3
section c vfollows=a
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=c valign=16
db 2
section b vfollows=a
db 3
section c vstart=0x500
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=c valign=16
db 2
section b vfollows=a
db 3
section c vstart=0x500
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=none
db 2
section b 
db 3
section c 
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=none
db 2
section b 
db 3
section c 
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=.text
db 2
section b vfollows=a valign=8
db 3
section c vfollows=b
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=.text
db 2
section b vfollows=a valign=8
db 3
section c vfollows=b
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a vfollows=a
db 2
section b 
db 3
section c 
db 4
;;;; -f bin -w+all
section .text
db 1
section a vfollows=a
db 2
section b 
db 3
section c 
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a start=0x10
db 2
section b start=0x20
db 3
section c start=0x30
db 4
;;;; -f bin -w+all
section .text
db 1
section a start=0x10
db 2
section b start=0x20
db 3
section c start=0x30
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a start=0x30
db 2
section b start=0x20
db 3
section c start=0x10
db 4
;;;; -f bin -w+all
section .text
db 1
section a start=0x30
db 2
section b start=0x20
db 3
section c start=0x10
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section a valign=32
db 2
section b align=32
db 3
section c align=8 valign=16
db 4
;;;; -f bin -w+all
section .text
db 1
section a valign=32
db 2
section b align=32
db 3
section c align=8 valign=16
db 4
x: dd section.a.start, section.a.vstart, section.b.start, section.b.vstart, section.c.start, section.c.vstart
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss start=0x100
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss align=16
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss follows=.text
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss vstart=0x100
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss valign=16
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss vfollows=.text
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss vfollows=.data
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss start=0x100 vstart=0x200
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss follows=.text valign=8
x: resb 3
;;;; -f bin -w+all
section .text
db 1
section .data
dd x
section .bss nobits align=8
x: resb 3
;;;; -f as86 --reproducible -w+all
extern e0
extern e1
extern e2
extern e3
extern e4
extern e5
extern e6
extern e7
extern e8
extern e9
extern e10
extern e11
extern e12
extern e13
extern e14
extern e15
extern e16
extern e17
extern e18
extern e19
extern e20
extern e21
extern e22
extern e23
extern e24
extern e25
extern e26
extern e27
extern e28
extern e29
extern e30
extern e31
extern e32
extern e33
extern e34
extern e35
extern e36
extern e37
extern e38
extern e39
extern e40
extern e41
extern e42
extern e43
extern e44
extern e45
extern e46
extern e47
extern e48
extern e49
extern e50
extern e51
extern e52
extern e53
extern e54
extern e55
extern e56
extern e57
extern e58
extern e59
extern e60
extern e61
extern e62
extern e63
extern e64
extern e65
extern e66
extern e67
extern e68
extern e69
extern e70
extern e71
extern e72
extern e73
extern e74
extern e75
extern e76
extern e77
extern e78
extern e79
extern e80
extern e81
extern e82
extern e83
extern e84
extern e85
extern e86
extern e87
extern e88
extern e89
extern e90
extern e91
extern e92
extern e93
extern e94
extern e95
extern e96
extern e97
extern e98
extern e99
extern e100
extern e101
extern e102
extern e103
extern e104
extern e105
extern e106
extern e107
extern e108
extern e109
extern e110
extern e111
extern e112
extern e113
extern e114
extern e115
extern e116
extern e117
extern e118
extern e119
extern e120
extern e121
extern e122
extern e123
extern e124
extern e125
extern e126
extern e127
extern e128
extern e129
extern e130
extern e131
extern e132
extern e133
extern e134
extern e135
extern e136
extern e137
extern e138
extern e139
extern e140
extern e141
extern e142
extern e143
extern e144
extern e145
extern e146
extern e147
extern e148
extern e149
extern e150
extern e151
extern e152
extern e153
extern e154
extern e155
extern e156
extern e157
extern e158
extern e159
extern e160
extern e161
extern e162
extern e163
extern e164
extern e165
extern e166
extern e167
extern e168
extern e169
extern e170
extern e171
extern e172
extern e173
extern e174
extern e175
extern e176
extern e177
extern e178
extern e179
extern e180
extern e181
extern e182
extern e183
extern e184
extern e185
extern e186
extern e187
extern e188
extern e189
extern e190
extern e191
extern e192
extern e193
extern e194
extern e195
extern e196
extern e197
extern e198
extern e199
extern e200
extern e201
extern e202
extern e203
extern e204
extern e205
extern e206
extern e207
extern e208
extern e209
extern e210
extern e211
extern e212
extern e213
extern e214
extern e215
extern e216
extern e217
extern e218
extern e219
extern e220
extern e221
extern e222
extern e223
extern e224
extern e225
extern e226
extern e227
extern e228
extern e229
extern e230
extern e231
extern e232
extern e233
extern e234
extern e235
extern e236
extern e237
extern e238
extern e239
extern e240
extern e241
extern e242
extern e243
extern e244
extern e245
extern e246
extern e247
extern e248
extern e249
extern e250
extern e251
extern e252
extern e253
extern e254
extern e255
extern e256
extern e257
extern e258
extern e259
section .text
dw e0
dd e0+0
dw e1
dd e1+1
dw e253
dd e253+255
dw e254
dd e254+256
dw e255
dd e255+65535
dw e256
dd e256+65536
dw e257
dd e257+-1
dw e259
dd e259+5
;;;; -f as86 --reproducible -w+all
section .text
..start: nop
global x
x: dw 1
section .data
y: dd x, y, z, ..start
section .bss
resb 5
z: resd 1
abs1 equ 5
global abs1
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dw 5
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dw 5
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd 5
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd 5
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dw x
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dw x
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd x
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd x
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd e
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd e
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd e+5
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd e+5
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd e-x
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd e-x
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: jmp e
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: jmp e
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: jmp 5
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: jmp 5
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: call 0x1234
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: call 0x1234
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: jmp word 5
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: jmp word 5
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: jmp dword 5
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: jmp dword 5
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dw e-$
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dw e-$
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd e-$
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd e-$
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: db e-$
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: db e-$
;;;; -f as86 --reproducible -w+all
bits 16
extern e
section .text
x: dd 5-$
;;;; -f as86 --reproducible -w+all
bits 32
extern e
section .text
x: dd 5-$
;;;; -f as86 --reproducible -w+all
section .text
times 1 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 62 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 63 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 64 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 65 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 127 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 128 db 1
dw x
x: db 2
;;;; -f as86 --reproducible -w+all
section .text
times 129 db 1
dw x
x: db 2
