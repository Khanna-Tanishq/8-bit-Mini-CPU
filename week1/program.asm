; ============================================================
; Program: Sum of numbers 1 to 10 (Expected Result: 55 = 0x37)
; Data Memory Map:
;   0x00 -> sum     (final result = 55 / 0x37)
;   0x01 -> count   (loop counter, starts at 10 down to 0)
; ============================================================

; --- Initialization ---
0x00: LOADI 0        ; A = 0            | Hex: 100
0x01: STORE 0x00     ; sum = 0          | Hex: 300
0x02: LOADI 10       ; A = 10           | Hex: 10A
0x03: STORE 0x01     ; count = 10       | Hex: 301

; --- Main Loop ---
0x04: LOAD  0x01     ; A = count        | Hex: 201
0x05: JZ    0x0C     ; if count==0 halt | Hex: A0C

0x06: LOAD  0x00     ; A = sum          | Hex: 200
0x07: ADD   0x01     ; A = sum + count  | Hex: 401
0x08: STORE 0x00     ; sum = A          | Hex: 300

0x09: LOAD  0x01     ; A = count        | Hex: 201
0x0A: SUBI  1        ; A = count - 1    | Hex: 701
0x0B: STORE 0x01     ; count = A        | Hex: 301
0x0C: JMP   0x04     ; repeat loop      | Hex: 904

; --- End ---
0x0D: LOAD  0x00     ; A = 55 (0x37)    | Hex: 200
0x0E: HALT           ; stop CPU         | Hex: F00
