%include "common.inc"
global add_two
extern a_function_with_a_long_name
add_two:
    jmp a_function_with_a_long_name
