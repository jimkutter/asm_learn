.org $300

cout    =   $fded
home    =   $fc58

.code
start:   jsr home   ; clear screen
         lda #$ff   ; load val 0x55 to A
loop:    lda cnt    ; load A to cnt
         jsr cout   ; print A
         dec cnt    ; cnt--
         bne loop   ; jump if cnt <> 0
end:     lda $00    ; load val 0x00 to A
         rts        ; return to sender

.data
cnt:    .byte $00
