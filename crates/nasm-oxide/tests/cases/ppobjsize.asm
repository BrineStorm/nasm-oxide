;;;; -f obj --reproducible -w+all
segment a
common x 127
;;;; -f obj --reproducible -w+all
segment a
common x 127:far
;;;; -f obj --reproducible -w+all
segment a
common x 254:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 127:near
common y 5
common z 127:far 127
;;;; -f obj --reproducible -w+all
segment a
common x 128
;;;; -f obj --reproducible -w+all
segment a
common x 128:far
;;;; -f obj --reproducible -w+all
segment a
common x 256:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 128:near
common y 5
common z 128:far 128
;;;; -f obj --reproducible -w+all
segment a
common x 129
;;;; -f obj --reproducible -w+all
segment a
common x 129:far
;;;; -f obj --reproducible -w+all
segment a
common x 258:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 129:near
common y 5
common z 129:far 129
;;;; -f obj --reproducible -w+all
segment a
common x 130
;;;; -f obj --reproducible -w+all
segment a
common x 130:far
;;;; -f obj --reproducible -w+all
segment a
common x 260:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 130:near
common y 5
common z 130:far 130
;;;; -f obj --reproducible -w+all
segment a
common x 255
;;;; -f obj --reproducible -w+all
segment a
common x 255:far
;;;; -f obj --reproducible -w+all
segment a
common x 510:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 255:near
common y 5
common z 255:far 255
;;;; -f obj --reproducible -w+all
segment a
common x 256
;;;; -f obj --reproducible -w+all
segment a
common x 256:far
;;;; -f obj --reproducible -w+all
segment a
common x 512:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 256:near
common y 5
common z 256:far 256
;;;; -f obj --reproducible -w+all
segment a
common x 300
;;;; -f obj --reproducible -w+all
segment a
common x 300:far
;;;; -f obj --reproducible -w+all
segment a
common x 600:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 300:near
common y 5
common z 300:far 300
;;;; -f obj --reproducible -w+all
segment a
common x 32767
;;;; -f obj --reproducible -w+all
segment a
common x 32767:far
;;;; -f obj --reproducible -w+all
segment a
common x 65534:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 32767:near
common y 5
common z 32767:far 32767
;;;; -f obj --reproducible -w+all
segment a
common x 32768
;;;; -f obj --reproducible -w+all
segment a
common x 32768:far
;;;; -f obj --reproducible -w+all
segment a
common x 65536:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 32768:near
common y 5
common z 32768:far 32768
;;;; -f obj --reproducible -w+all
segment a
common x 65534
;;;; -f obj --reproducible -w+all
segment a
common x 65534:far
;;;; -f obj --reproducible -w+all
segment a
common x 131068:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 65534:near
common y 5
common z 65534:far 65534
;;;; -f obj --reproducible -w+all
segment a
common x 65535
;;;; -f obj --reproducible -w+all
segment a
common x 65535:far
;;;; -f obj --reproducible -w+all
segment a
common x 131070:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 65535:near
common y 5
common z 65535:far 65535
;;;; -f obj --reproducible -w+all
segment a
common x 65536
;;;; -f obj --reproducible -w+all
segment a
common x 65536:far
;;;; -f obj --reproducible -w+all
segment a
common x 131072:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 65536:near
common y 5
common z 65536:far 65536
;;;; -f obj --reproducible -w+all
segment a
common x 65537
;;;; -f obj --reproducible -w+all
segment a
common x 65537:far
;;;; -f obj --reproducible -w+all
segment a
common x 131074:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 65537:near
common y 5
common z 65537:far 65537
;;;; -f obj --reproducible -w+all
segment a
common x 16777215
;;;; -f obj --reproducible -w+all
segment a
common x 16777215:far
;;;; -f obj --reproducible -w+all
segment a
common x 33554430:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 16777215:near
common y 5
common z 16777215:far 16777215
;;;; -f obj --reproducible -w+all
segment a
common x 16777216
;;;; -f obj --reproducible -w+all
segment a
common x 16777216:far
;;;; -f obj --reproducible -w+all
segment a
common x 33554432:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 16777216:near
common y 5
common z 16777216:far 16777216
;;;; -f obj --reproducible -w+all
segment a
common x 305419896
;;;; -f obj --reproducible -w+all
segment a
common x 305419896:far
;;;; -f obj --reproducible -w+all
segment a
common x 610839792:far 2
;;;; -f obj --reproducible -w+all
segment a
common x 305419896:near
common y 5
common z 305419896:far 305419896
;;;; -f obj --reproducible -w+all
segment a 
resb 255
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 255
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 255
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 255
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 255
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 255
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 256
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 256
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 256
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 256
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 256
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 256
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 257
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 257
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 257
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 257
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 257
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 257
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 4096
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 4096
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 4096
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 4096
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 4096
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 4096
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 32767
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 32767
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 32767
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 32767
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 32767
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 32767
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 32768
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 32768
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 32768
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 32768
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 32768
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 32768
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 65534
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 65534
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 65534
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 65534
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 65534
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 65534
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 65535
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 65535
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 65535
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 65535
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 65535
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 65535
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 65536
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 65536
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 65536
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 65536
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 65536
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 65536
db 2, 3
;;;; -f obj --reproducible -w+all
segment a 
resb 65537
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
global x, y
resb 65537
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a 
dw 1
resb 65537
db 2, 3
;;;; -f obj --reproducible -w+all
segment a use32
resb 65537
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
global x, y
resb 65537
x: resb 1
y:
;;;; -f obj --reproducible -w+all
segment a use32
dw 1
resb 65537
db 2, 3
;;;; -f obj --reproducible -w+all
global x, y, z
x equ 5
y equ 7
z equ 5+1
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z
x equ 0xffff
y equ 7
z equ 0xffff+1
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z
x equ 0x10000
y equ 7
z equ 0x10000+1
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z
x equ 0x12345
y equ 7
z equ 0x12345+1
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z, w
segment a absolute=0x40
x: resw 1
w: resw 1
segment b absolute=0x50
y: resw 1
z equ 5
segment c
mov ax,[x]
mov ax,[y]
;;;; -f obj --reproducible -w+all
global x, y, z, w
absolute 0x40
x: resw 1
absolute 0x50:3
y: resw 1
absolute 0x60:3
z: resw 1
w: resw 1
segment c
nop
;;;; -f obj --reproducible -w+all
global x, y, z, w
x equ 0x40:5
y equ 0x50:6
z equ 0x50:7
w equ 5
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z, w
segment a
x equ 0x40:5
y equ 0x50:6
z equ 0x50:7
w equ 5
mov ax, x
mov ax, seg y
mov ax, w
;;;; -f obj --reproducible -w+all
global x, y, z, w
x equ 0x40:5
y equ 9
z equ 0x40:7
w equ 0x41:8
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z, w
segment a
x equ 0x40:5
y equ 9
z equ 0x40:7
w equ 0x41:8
mov ax, x
mov ax, seg y
mov ax, w
;;;; -f obj --reproducible -w+all
global x, y, z, w
x equ 0:5
y equ 0x40:5
z equ 0:7
w equ 0xffff:8
segment a
nop
;;;; -f obj --reproducible -w+all
global x, y, z, w
segment a
x equ 0:5
y equ 0x40:5
z equ 0:7
w equ 0xffff:8
mov ax, x
mov ax, seg y
mov ax, w
;;;; -f obj --reproducible -w+all
%assign i 0
%rep 270
extern e%[i]
%assign i i+1
%endrep
segment a
dw e0, e254, e255, e256, e269, seg e256
dd e268
;;;; -f obj --reproducible -w+all
%assign i 0
%rep 262
segment s%[i]
x%[i]: db i
global x%[i]
%assign i i+1
%endrep
dw x0, x254, x255, x256, x261
group g s0 s255 s256 s261
;;;; -f obj --reproducible -w+all
segment a 
db 1
resb 5
db 2
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
db 1
resb 5
db 2
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
resb 5
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
resb 5
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
dw a
resb 1100
dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
dw a
resb 1100
dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
times 1024 db 1
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
times 1024 db 1
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
times 1023 db 1
dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
times 1023 db 1
dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
times 1020 db 1
dd a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
times 1020 db 1
dd a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
times 1025 db 1
resb 1
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
times 1025 db 1
resb 1
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
times 508 dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
times 508 dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
times 1100 db 1
dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
times 1100 db 1
dw a
segment b
nop
;;;; -f obj --reproducible -w+all
segment a 
resb 1
times 2050 db 3
resb 1
segment b
nop
;;;; -f obj --reproducible -w+all
segment a use32
resb 1
times 2050 db 3
resb 1
segment b
nop
