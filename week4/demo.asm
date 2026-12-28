; ============================================================
; Demo Program: Sum of numbers 1 to 10 (Expected Result: 55 = 0x37)
; Data Memory Map:
;   0x00 -> sum
;   0x01 -> count
; ============================================================

INIT:
    LOADI 0        ; A = 0
    STORE 0x00     ; sum = 0
    LOADI 10       ; A = 10
    STORE 0x01     ; count = 10

LOOP:
    LOAD  0x01     ; A = count
    JZ    DONE     ; if count == 0, jump to DONE

    LOAD  0x00     ; A = sum
    ADD   0x01     ; A = sum + count
    STORE 0x00     ; sum = A

    LOAD  0x01     ; A = count
    SUBI  1        ; A = count - 1
    STORE 0x01     ; count = A
    JMP   LOOP     ; repeat loop

DONE:
    LOAD  0x00     ; A = final sum (55 / 0x37)
    HALT           ; stop CPU
