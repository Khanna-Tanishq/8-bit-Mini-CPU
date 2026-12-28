; ============================================================
; Program 2: Multiplication by Repeated Addition (6 * 7 = 42 / 0x2A)
; Data Memory Map:
;   0x00 -> product (result)
;   0x01 -> multiplicand (6)
;   0x02 -> multiplier / counter (7)
; ============================================================

INIT:
    LOADI 0        ; A = 0
    STORE 0x00     ; product = 0
    LOADI 6        ; A = 6
    STORE 0x01     ; multiplicand = 6
    LOADI 7        ; A = 7
    STORE 0x02     ; counter = 7

MUL_LOOP:
    LOAD  0x02     ; A = counter
    JZ    DONE     ; if counter == 0, finish

    LOAD  0x00     ; A = product
    ADD   0x01     ; A = product + 6
    STORE 0x00     ; product = A

    LOAD  0x02     ; A = counter
    SUBI  1        ; A = counter - 1
    STORE 0x02     ; counter = A
    JMP   MUL_LOOP

DONE:
    LOAD  0x00     ; A = final product (42 / 0x2A)
    HALT
