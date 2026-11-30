; Recursive factorial: input in R1, result in R0.
; Non-base calls save n; CALL saves each return address.
.text
main: LOAD R1, [input]
    CALL factorial
    STORE R0, [result]
    HALT

factorial: LDI R2, 0
    CMP R1, R2
    JZ base
    PUSH R1
    ADDI R1, -1
    CALL factorial
    POP R2
    MUL R0, R2
    RET
base: LDI R0, 1
    RET
.data
input: .word 4
result: .word 0
