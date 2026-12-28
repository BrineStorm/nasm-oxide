;;;; -f bin -w+all
%macro numbers 0
dd 0x1.000001p0, -0x1.000001p0, 0x1.000003p0, -0x1.000003p0
dd 0x1.0000008p0, -0x1.0000008p0, 0x1.0000018p0, -0x1.0000018p0
dd 0x1.00000000000000000000001p0, -0x1.00000000000000000000001p0
dd 0x1.00000100000000000000001p0, -0x1.00000100000000000000001p0
dd 0x1.ffffffp0, -0x1.ffffffp0, 0x1.fffffep0, 1.5, -1.5
dd 0x1p-149, 0x1p-150, 0x1.8p-150, 0x1p-151, -0x1p-150, -0x1p-151
dd 0x1.fffffep-127, 0x1.fffffcp-127, 0x1p-126, 0x1p127, 0x1.ffffffp127
dq 0x1.00000000000008p0, -0x1.00000000000008p0, 0x1.00000000000018p0
dq 0x1.fffffffffffff8p0, -0x1.fffffffffffff8p0, 0x1.00000000000004p0
dq 0x1.fffffffffffffp-1023, 0x1p-1075, 0x1.8p-1075, 0x1.fffffffffffff8p1023
dt 0x1.ffffffffffffffffp0, 0x1.0000000000000001p0, 0x1.0000000000000003p0
dt 0x1.fffffffffffffffep-16383, 0x1p-16446, 0x1.ffffffffffffffffp16383
do 0x1.ffffffffffffffffffffffffffff8p0, 0x1.00000000000000000000000000008p0
do 0x1.ffffffffp0, 0x1.00000000000000000000000000018p0
dw 0x1.002p0, 0x1.006p0, 0x1.ffep0, 0x1p-24, 0x1p-25, 0x1.ffep15, -0x1.002p0
db __?float8?__(0x1.1p0), __?float8?__(0x1.fp0), __?float8?__(-0x1.3p0)
dd 0.1, -0.1, 0.3, 1.0e-40, -1.0e-40, 1.0e10, 1.0e38, 1.0e39
%endmacro
numbers
float up
numbers
float down
numbers
float zero
numbers
float near
dd 0x1.000001p0
float daz
dd 0x1p-149, 0x1p-150, 0x1p-126, 1.0e-40, 0.0
float nodaz
dd 0x1p-149
float default
;;;; -f bin -w+all
%macro numbers 0
%endmacro
float up
float down
float zero
float near
float daz
float nodaz
float default
float sideways
;;;; -f bin -w+all
dq 1.2345678901234567890123456789012345678901234567890123
dq 1.23456789012345678901234567890123456789012345678901234
dq 1.2345678901234567890123456789012345678901234567890123456789
dt 0.0000000000001234567890123456789012345678901234567890123
dt 0.00000000000012345678901234567890123456789012345678901234567890
dt 0000000000000001234567890123456789012345678901234567890123.0
dq 100.0, 1000000.0, 1.0e22, 1.0e23, 5.0e-324, 2.0e-324, 0.5, 0.25, 0.75
dq 1.0e+5, 1.0e-5, 1.0e, 1.0e0, 1_000.5, 1.0e4999, 1.0e-4999, 1.0e6000
dt 10.0, 0.1, 1.0e4932, 1.0e4933, 1.0e-4951, 1.0e-4952
do 10.0, 0.1, 1.0e4932, 1.0e-4966, 1.0e-4967
;;;; -f bin -w+all
dq 1.2.3
dq 0.0.1
dq 1.5f, 1.5g3
;;;; -f bin -w+all
dt 12345678901234567p, 123456789012345678p, 1234567890123456789p
dt 12345678901234567890p, 123456789012345678901p, -12p, 0p1234, 7p
dt 1_2_3p, 0p99, 00000000000000000012p, 000000000000000000012p
;;;; -f bin -w+all
dq 12p
dt 12.5p
;;;; -f bin -w+all
dd __?Infinity?__, -__?Infinity?__, __?QNaN?__, __?SNaN?__, __?NaN?__
dq __?Infinity?__, -__?SNaN?__, __?QNaN?__
dt __?Infinity?__, __?QNaN?__, __?SNaN?__
do __?Infinity?__, __?QNaN?__
dw __?Infinity?__, __?QNaN?__, __?SNaN?__
dd 0.0, -0.0, 0x0p0, 0b1.1, 0o7.4, 0y1.01p1, $1.8, 0h1.8, 0q1.4, 0d1.5, 0t1.5
bits 64
mov eax, __?float32?__(1.5)
mov rax, __?float64?__(-1.5)
mov rax, __?float80m?__(1.5)
mov ax, __?float80e?__(-1.5)
mov rax, __?float128l?__(0.1)
mov rax, __?float128h?__(0.1)
mov ax, __?float16?__(0.1)
mov ax, __?bfloat16?__(0.1)
