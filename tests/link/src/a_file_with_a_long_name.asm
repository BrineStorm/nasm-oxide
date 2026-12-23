%include "common.inc"
global a_function_with_a_long_name
a_function_with_a_long_name:
%ifidn __?OUTPUT_FORMAT?__, win64
    lea eax, [rcx + TWO]
%else
    lea eax, [rdi + TWO]
%endif
    ret
