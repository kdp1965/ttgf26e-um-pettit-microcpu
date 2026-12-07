; INCP and DECP.  Write (low nibble + high nibble of the address) into the 40
; cells from 0x0A: the pointer {R1, R0} is stepped by INCP across the 16-cell
; rows, and {R3, R2} counts the loop down with DECP, whose Z is of all 8 bits.
; Then output ports 4 and 5, the last two, get 0xA and 0x5.
        LDI 0x0A
        ST  R0
        LDI 0
        ST  R1          ; pointer {R1, R0} = 0x0A
        LDI 8
        ST  R2
        LDI 2
        ST  R3          ; count {R3, R2} = 0x28 = 40
        JMP loop
        .page
loop:   LD  R0
        ADD R1
        STM             ; mem[{R1, R0}] = R0 + R1
        INCP R0         ; the pointer, 8 bits
        DECP R2         ; the count, 8 bits
        BNZ loop
        LDI 0xA
        OUT 4
        LDI 0x5
        OUT 5
        HALT
