.text
.global _start

_start:
    mov r0, #1          @ m = start value
    mov r1, #10         @ n = end value
    mov r2, #0          @ r2 = sum accumulator
    mov r3, #4          @ r3 = bytes per word

    @ === Loop body starts here ===
    add r2, r2, r0      @ sum += current
    add r0, r0, #1      @ current++

    cmp r0, r1          @ compare current with n
    mov r4, #4          @ r4 = number of words to jump back
    mul r5, r4, r3      @ r5 = 4 * 4 = 16 bytes
    sub r5, pc, r5      @ r5 = target address (back to add r2, r2, r0)
    movle pc, r5        @ if current <= n, jump back

    @ Loop done. Result is in r2.
    @ For CPUlator, we can halt with a simple infinite stop:
    mov r4, #1          @ offset of 1 word (self)
    mul r5, r4, r3      @ r5 = 4 bytes
    sub r5, pc, r5      @ r5 = address of this very instruction
    mov pc, r5          @ spin here forever (halt)