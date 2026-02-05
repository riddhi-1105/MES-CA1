ORG 0000H

; -------- Make 75H ----------
MOV A,#06H
MOV B,#10H
MUL AB          ; 7 × 16 = 70H
ADD A,#06H      ; A = 75H

MOV R0,A        ; ? Save 75H (VERY IMPORTANT)

; -------- Make 12H ----------
MOV A,#01H
MOV B,#10H
MUL AB          ; 1 × 16 = 10H
ADD A,#00H      ; A = 12H

MOV B,A         ; B = 12H

; -------- Restore 75H ----------
MOV A,R0        ; A = 75H

HERE: SJMP HERE
END