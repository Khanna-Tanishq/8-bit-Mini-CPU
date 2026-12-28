; ============================================================
; Program 3: Parity Check using AND mask (21 & 1 = 1 -> Odd)
; Data Memory Map:
;   0x00 -> result (1 = odd, 0 = even)
;   0x01 -> input number (21 / 0x15)
;   0x02 -> bitmask (1)
; ============================================================

INIT:
    LOADI 21       ; A = 21 (0x15, odd)
    STORE 0x01     ; input = 21
    LOADI 1        ; A = 1
    STORE 0x02     ; mask = 1

    LOAD  0x01     ; A = 21
    AND   0x02     ; A = 21 & 1 = 1
    JZ    EVEN     ; if zero, jump to EVEN

ODD:
    LOADI 1        ; A = 1 (odd)
    STORE 0x00     ; result = 1
    JMP   DONE

EVEN:
    LOADI 0        ; A = 0 (even)
    STORE 0x00     ; result = 0

DONE:
    LOAD  0x00     ; A = final result (1)
    HALT
