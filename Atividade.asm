;---------------------------------------------------
; Programa: Recebe três números e exibe o valor maior
; Autor: José Lucas
; Data: 18/09/2025
;---------------------------------------------------
ORG 0

INICIO:     IN 0            ; Recebe o primeiro número
            STA NUM1        ; Armazena em NUM1

            IN 0            ; Recebe o segundo número
            STA NUM2        ; Armazena em NUM2

            IN 0            ; Recebe o terceiro número
            STA NUM3        ; Armazena em NUM3

            ; Começa assumindo que NUM1 é o maior
            LDA NUM1        ; Carrega o valor de NUM1 na memória (acumulador)
            STA MAIOR       ; Armazena o valor de NUM1 em MAIOR, já que começamos com ele como maior


            ; Compara NUM2 com MAIOR
            LDA NUM2        ; Carrega o valor de NUM2 na memória (acumulador)
            SUB MAIOR       ; Subtrai o valor de MAIOR de NUM2, verificando se NUM2 é maior
            JN SEGUE        ; Se NUM2 < MAIOR, segue
            JZ SEGUE        ; Se NUM2 == MAIOR, segue
            LDA NUM2        ; Se NUM2 for maior, carrega o valor de NUM2 na memória
            STA MAIOR       ; Se NUM2 > MAIOR, atualiza MAIOR

SEGUE:      ; Compara NUM3 com MAIOR
            LDA NUM3        ; Carrega o valor de NUM3 na memória (acumulador)
            SUB MAIOR       ; Subtrai o valor de MAIOR de NUM3, verificando se NUM3 é maior
            JN FIM          ; Se NUM3 < MAIOR, finaliza
            JZ FIM          ; Se NUM3 == MAIOR, finaliza
            LDA NUM3        ; Se NUM3 for maior, carrega o valor de NUM3 na memória
            STA MAIOR       ; Se NUM3 > MAIOR, atualiza MAIOR

FIM:        LDA MAIOR       ; Carrega o maior número encontrado em MAIOR
            OUT 0           ; Exibe o maior número
            HLT             ; Finaliza o programa

; -- Variáveis --
NUM1:       DB 0
NUM2:       DB 0
NUM3:       DB 0
MAIOR:      DB 0