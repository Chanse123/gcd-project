.syntax unified
.cpu cortex-m0plus
.thumb
.thumb_func
.global main
.func main

.data
.balign 4
delay:  .word 1000
a:      .word 15
b:      .word 5

msg1:   .asciz "Variable 1: %d\n"
msg2:   .asciz "Variable 2: %d\n"
msg3:   .asciz "GCD: %d\n"
msg4:   .asciz "\n"

.text
main:
    bl stdio_init_all

loop:
    ldr r0, =delay
    ldr r0, [r0]
    bl sleep_ms

    ldr r1, =a
    ldr r1, [r1]
    ldr r2, =b
    ldr r2, [r2]

    cmp r1, r2
    beq done
    bgt a_greater

    subs r2, r2, r1
    ldr r3, =b
    str r2, [r3]
    b print_vals

a_greater:
    subs r1, r1, r2
    ldr r3, =a
    str r1, [r3]

print_vals:
    ldr r0, =msg1
    ldr r1, =a
    ldr r1, [r1]
    bl printf

    ldr r0, =msg2
    ldr r1, =b
    ldr r1, [r1]
    bl printf

    ldr r0, =msg4
    bl printf

    b loop

done:
    ldr r0, =msg1
    ldr r1, =a
    ldr r1, [r1]
    bl printf

    ldr r0, =msg2
    ldr r1, =b
    ldr r1, [r1]
    bl printf

    ldr r0, =msg3
    ldr r1, =a
    ldr r1, [r1]
    bl printf

done_loop:
    b done_loop