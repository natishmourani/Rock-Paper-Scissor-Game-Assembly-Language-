.model small
.stack 100h

.data
titleMsg db 13,10,"--- Rock Paper Scissors Game ---",13,10,"$"
inputMsg db 13,10,"Enter your choice (R/P/S): $"
userMsg  db 13,10,"You chose: $"
compMsg  db 13,10,"Computer chose: $"
winMsg   db 13,10,"You Win! $"
loseMsg  db 13,10,"You Lose! $"
drawMsg  db 13,10,"It's a Draw! $"
againMsg db 13,10,"Play again? (Y/N): $"

scoreMsg db 13,10,"Score -> You: $"
scoreMsg2 db "  Computer: $"

userChoice db ?
compChoice db ?
userScore db 0
compScore db 0

.code
main:
    mov ax, @data
    mov ds, ax

startGame:
    lea dx, titleMsg
    mov ah, 09h
    int 21h


    lea dx, scoreMsg
    mov ah, 09h
    int 21h

    mov al, userScore
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    lea dx, scoreMsg2
    mov ah, 09h
    int 21h

    mov al, compScore
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    lea dx, inputMsg
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    mov userChoice, al

    ; Random computer choice
    mov ah, 2Ch
    int 21h
    mov al, dl
    and al, 03
    cmp al, 0
    je compRock
    cmp al, 1
    je compPaper
    jmp compScissors

compRock:
    mov compChoice, 'R'
    jmp showChoices

compPaper:
    mov compChoice, 'P'
    jmp showChoices

compScissors:
    mov compChoice, 'S'

showChoices:
    lea dx, userMsg
    mov ah, 09h
    int 21h
    mov dl, userChoice
    mov ah, 02h
    int 21h

    lea dx, compMsg
    mov ah, 09h
    int 21h
    mov dl, compChoice
    mov ah, 02h
    int 21h

    mov al, userChoice
    mov bl, compChoice

    cmp al, bl
    je draw

    cmp al, 'R'
    je userRock
    cmp al, 'P'
    je userPaper
    cmp al, 'S'
    je userScissors
    jmp lose

userRock:
    cmp bl, 'S'
    je win
    jmp lose

userPaper:
    cmp bl, 'R'
    je win
    jmp lose

userScissors:
    cmp bl, 'P'
    je win
    jmp lose

win:
    inc userScore
    lea dx, winMsg
    mov ah, 09h
    int 21h
    jmp playAgain

lose:
    inc compScore
    lea dx, loseMsg
    mov ah, 09h
    int 21h
    jmp playAgain

draw:
    lea dx, drawMsg
    mov ah, 09h
    int 21h

playAgain:
    lea dx, againMsg
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h

    cmp al, 'Y'
    je repeatGame
    cmp al, 'y'
    je repeatGame
    jmp exitProgram

repeatGame:
    jmp startGame

exitProgram:
    mov ah, 4Ch
    int 21h

end main
