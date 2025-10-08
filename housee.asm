; Проста програма для малювання будиночка
; Для DOS з використанням BIOS переривань

.MODEL SMALL
.STACK 100h
.CODE

START:
    ; Встановлення графічного режиму 13h (320x200, 256 кольорів)
    mov ah, 0
    mov al, 13h
    int 10h

    ; Малюємо стіни будинку (жовтий прямокутник)
    mov cx, 120      ; x початок
    mov dx, 100      ; y початок
WALL_Y:
    cmp dx, 160      ; кінець по Y
    jge WALL_DONE
    mov cx, 120      ; повертаємо x на початок
WALL_X:
    cmp cx, 200      ; кінець по X
    jge NEXT_WALL_Y
    mov ah, 0Ch      ; малювати піксель
    mov al, 14       ; жовтий колір
    xor bx, bx
    int 10h
    inc cx
    jmp WALL_X
NEXT_WALL_Y:
    inc dx
    jmp WALL_Y
WALL_DONE:

    ; Малюємо дах (червоний трикутник)
    mov dx, 60       ; верхівка даху (y)
    mov si, 160      ; центр по x
ROOF_Y:
    cmp dx, 100      ; до початку стін
    jge ROOF_DONE
    ; Лівий край лінії
    mov di, 160
    sub di, dx
    add di, 60
    ; Правий край лінії
    mov bp, 160
    add bp, dx
    sub bp, 60
    
    mov cx, di       ; початок лінії
ROOF_X:
    cmp cx, bp
    jg NEXT_ROOF_Y
    mov ah, 0Ch
    mov al, 4        ; червоний колір
    push bx
    xor bx, bx
    int 10h
    pop bx
    inc cx
    jmp ROOF_X
NEXT_ROOF_Y:
    inc dx
    jmp ROOF_Y
ROOF_DONE:

    ; Малюємо двері (коричневі)
    mov cx, 145      ; x початок
    mov dx, 130      ; y початок
DOOR_Y:
    cmp dx, 160      ; кінець дверей
    jge DOOR_DONE
    mov cx, 145
DOOR_X:
    cmp cx, 165      ; ширина дверей
    jge NEXT_DOOR_Y
    mov ah, 0Ch
    mov al, 6        ; коричневий колір
    xor bx, bx
    int 10h
    inc cx
    jmp DOOR_X
NEXT_DOOR_Y:
    inc dx
    jmp DOOR_Y
DOOR_DONE:

    ; Малюємо вікно (блакитне)
    mov cx, 175      ; x початок
    mov dx, 115      ; y початок
WINDOW_Y:
    cmp dx, 135      ; кінець вікна
    jge WINDOW_DONE
    mov cx, 175
WINDOW_X:
    cmp cx, 190      ; ширина вікна
    jge NEXT_WINDOW_Y
    mov ah, 0Ch
    mov al, 9        ; світло-блакитний
    xor bx, bx
    int 10h
    inc cx
    jmp WINDOW_X
NEXT_WINDOW_Y:
    inc dx
    jmp WINDOW_Y
WINDOW_DONE:

    ; Чекаємо натискання клавіші
    mov ah, 0
    int 16h

    ; Повертаємося в текстовий режим
    mov ah, 0
    mov al, 3
    int 10h

    ; Завершення програми
    mov ah, 4Ch
    int 21h

END START