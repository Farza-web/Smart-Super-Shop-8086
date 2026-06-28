; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

jmp start

; =========================
; DATA SECTION
; =========================

mainMenu db 13,10,'===== SMART SUPER SHOP =====',13,10
db '1. Grocery',13,10
db '2. Drinks',13,10
db '3. Snacks',13,10
db '4. Fruits',13,10
db '5. Electronics',13,10
db '6. Exit',13,10
db 'Choose Category: $'

groceryMenu db 13,10,'--- Grocery ---',13,10
db '1. Rice (50)',13,10
db '2. Oil (120)',13,10
db '3. Sugar (70)',13,10
db '4. Salt (20)',13,10
db '5. Flour (60)',13,10
db 'Choice: $'

drinkMenu db 13,10,'--- Drinks ---',13,10
db '1. Juice (40)',13,10
db '2. Water (20)',13,10
db 'Choice: $'

snackMenu db 13,10,'--- Snacks ---',13,10
db '1. Chips (30)',13,10
db '2. Biscuit (25)',13,10
db 'Choice: $'
 
fruitMenu db 13,10,'--- Fruits ---',13,10
db '1. Apple (25)',13,10
db '2. Banana (10)',13,10
db 'Choice: $'  

electronicMenu db 13,10,'--- Electronics ---',13,10
db '1. Headphone (500)',13,10
db '2. Mouse (300)',13,10
db 'Choice: $'

qtyMsg db 13,10,'Enter Quantity (1-9): $'

memberMsg db 13,10,'Customer Type',13,10
db '1. Regular',13,10
db '2. Premium',13,10
db 'Choice: $'

billMsg db 13,10,13,10,'====== Receipt ======$'
stockMsg db 13,10,'Current Stock Available: $'

; Game Selection 
gameMenu db 13,10,13,10,'--- Play a Bonus Game! ---',13,10
db '1. Lucky Box',13,10
db '2. Spin Wheel',13,10
db '3. Guess Number',13,10
db '4. Dice Game',13,10
db 'Choice: $'

; Lucky Box Strings
rewardMsg db 13,10,'Select Lucky Box (1-3): $'
reward1 db 13,10,'Reward: Free Biscuit!$'
reward2 db 13,10,'Reward: Extra Discount!$'
reward3 db 13,10,'Reward: Better Luck Next Time!$'

; Spin Wheel Strings
spinMsg db 13,10,'Spinning the Wheel (Select 1-5): $'
spin1 db 13,10,'Reward: 5% Discount$'
spin2 db 13,10,'Reward: 10% Discount$'
spin3 db 13,10,'Reward: Free Chips$'
spin4 db 13,10,'Reward: Free Juice$'
spin5 db 13,10,'Reward: No Prize$'

; Guess Number Strings
guessMsg db 13,10,'Guess a Number between 1 and 5: $'
guessWin db 13,10,'Congratulations!',13,10,'You won 20 Taka Discount.$'
guessLose db 13,10,'Wrong!',13,10,'Try Again Next Time.$'
secretNumber db '3' ; Winning baseline guess digit

; Dice Game Strings
diceMsg db 13,10,'Choose Dice Face (1-6): $'
diceWin db 13,10,'Free Biscuit$'
diceLose db 13,10,'Wrong Roll! Better luck next time.$'
secretDice db '5' ; Winning baseline dice roll

exitMsg db 13,10,13,10,'Thank You for shopping with us!$'

; Changed price to dw to support values > 255 (like 500 for headphones)
price dw 0
qty db 0
total dw 0
discount dw 0
finalBill dw 0
productPtr dw ?

; Stock Variables
riceStock db 50
oilStock db 40
sugarStock db 30
saltStock db 60
flourStock db 25

juiceStock db 35
waterStock db 100

chipsStock db 40
biscuitStock db 45

appleStock db 30
bananaStock db 50

headphoneStock db 15
mouseStock db 20

productName db 'Unknown$'

riceName db 'Rice$'
oilName db 'Oil$'
sugarName db 'Sugar$'
saltName db 'Salt$'
flourName db 'Flour$'

juiceName db 'Juice$'
waterName db 'Water$'

chipsName db 'Chips$'
biscuitName db 'Biscuit$' 

appleName db 'Apple$'
bananaName db 'Banana$'
                         
headphoneName db 'Headphone$'
mouseName db 'Mouse$'
                        
productMsg db 13,10,'Product: $'
qtyBillMsg db 13,10,'Quantity: $'
totalMsg db 13,10,'Total Amount: $'


; =========================
; MAIN EXECUTION
; =========================

start:
    call customer_type

menu:
    mov ah,09h
    lea dx,mainMenu
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je grocery

    cmp al,'2'
    je drinks

    cmp al,'3'
    je snacks

    cmp al,'4'
    je fruits

    cmp al,'5'
    je electronics

    cmp al,'6'
    je finish

    jmp menu

; =========================
; GROCERY CATEGORY
; =========================

grocery:
    mov ah,09h
    lea dx,groceryMenu
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je rice

    cmp al,'2'
    je oil

    cmp al,'3'
    je sugar

    cmp al,'4'
    je salt

    cmp al,'5'
    je flour

    jmp menu

rice:
    mov ah,09h
    lea dx,stockMsg
    int 21h
    mov al,riceStock
    cbw
    call print_num
    
    mov price,50
    mov productPtr, offset riceName
    jmp quantity_input

oil:
    mov price,120
    mov productPtr, offset oilName
    jmp quantity_input

sugar:
    mov price,70
    mov productPtr, offset sugarName
    jmp quantity_input

salt:
    mov price,20
    mov productPtr, offset saltName
    jmp quantity_input

flour:
    mov price,60
    mov productPtr, offset flourName
    jmp quantity_input

; =========================
; DRINKS CATEGORY
; =========================

drinks:
    mov ah,09h
    lea dx,drinkMenu
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je juice

    cmp al,'2'
    je water

    jmp menu

juice:
    mov price,40
    mov productPtr, offset juiceName
    jmp quantity_input

water:
    mov price,20
    mov productPtr, offset waterName
    jmp quantity_input

; =========================
; SNACKS CATEGORY
; =========================

snacks:
    mov ah,09h
    lea dx,snackMenu
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je chips

    cmp al,'2'
    je biscuit

    jmp menu

chips:
    mov price,30
    mov productPtr, offset chipsName
    jmp quantity_input

biscuit:
    mov price,25
    mov productPtr, offset biscuitName
    jmp quantity_input 

; =========================
; FRUITS CATEGORY
; =========================

fruits:
    mov ah,09h
    lea dx,fruitMenu
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je apple

    cmp al,'2'
    je banana

    jmp menu

apple:
    mov price,25
    mov productPtr,offset appleName
    jmp quantity_input

banana:
    mov price,10
    mov productPtr,offset bananaName
    jmp quantity_input
                   
; =========================
; ELECTRONICS CATEGORY
; =========================

electronics:
    mov ah,09h
    lea dx,electronicMenu
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je headphone

    cmp al,'2'
    je mouse

    jmp menu

headphone:
    mov price,500
    mov productPtr,offset headphoneName
    jmp quantity_input

mouse:
    mov price,300
    mov productPtr,offset mouseName
    jmp quantity_input                   
       
; =========================
; QUANTITY INPUT
; =========================

quantity_input:
    mov ah,09h
    lea dx,qtyMsg
    int 21h

    mov ah,01h
    int 21h

    sub al,'0'
    mov qty,al

    call calculate_bill
    call select_game

    jmp menu

; =========================
; GAME CONTROLLER SELECTOR
; =========================
select_game proc
    mov ah, 09h
    lea dx, gameMenu
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    je play_lucky

    cmp al, '2'
    je play_spin

    cmp al, '3'
    je play_guess

    cmp al, '4'
    je play_dice

    ret

play_lucky:
    call reward_game
    ret
play_spin:
    call spin_wheel_game
    ret
play_guess:
    call guess_number_game
    ret
play_dice:
    call dice_game
    ret
select_game endp

; =========================
; BILL CALCULATION PROCEDURE
; =========================
calculate_bill proc
    mov ax, price
    mov cl, qty
    xor ch, ch       
    mul cx           

    mov total, ax
    mov finalBill, ax

    mov ah, 09h
    lea dx, billMsg
    int 21h

    mov ah, 09h
    lea dx, productMsg
    int 21h
    
    mov ah, 09h
    mov dx, productPtr
    int 21h

    mov ah, 09h
    lea dx, qtyBillMsg
    int 21h
    
    mov al, qty
    xor ah, ah
    call print_num

    mov ah, 09h
    lea dx, totalMsg
    int 21h

    mov ax, total
    call print_num
    ret
calculate_bill endp

; =========================
; CUSTOMER TYPE PROCEDURE
; =========================

customer_type proc
    mov ah,09h
    lea dx,memberMsg
    int 21h

    mov ah,01h
    int 21h

    cmp al,'2'
    jne done_member

    mov discount,5

done_member:
    ret
customer_type endp

; =========================
; 1. REWARD GAME (LUCKY BOX)
; =========================

reward_game proc
    mov ah,09h
    lea dx,rewardMsg
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je box1

    cmp al,'2'
    je box2

    cmp al,'3'
    je box3
    ret

box1:
    mov ah,09h
    lea dx,reward1
    int 21h
    ret
box2:
    mov ah,09h
    lea dx,reward2
    int 21h
    ret
box3:
    mov ah,09h
    lea dx,reward3
    int 21h
    ret
reward_game endp

; =========================
; 2. SPIN WHEEL GAME
; =========================
spin_wheel_game proc
    mov ah, 09h
    lea dx, spinMsg
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    je spin_res1

    cmp al, '2'
    je spin_res2

    cmp al, '3'
    je spin_res3

    cmp al, '4'
    je spin_res4

    cmp al, '5'
    je spin_res5
    ret

spin_res1:
    mov ah, 09h
    lea dx, spin1
    int 21h
    ret
spin_res2:
    mov ah, 09h
    lea dx, spin2
    int 21h
    ret
spin_res3:
    mov ah, 09h
    lea dx, spin3
    int 21h
    ret
spin_res4:
    mov ah, 09h
    lea dx, spin4
    int 21h
    ret
spin_res5:
    mov ah, 09h
    lea dx, spin5
    int 21h
    ret
spin_wheel_game endp

; =========================
; 3. GUESS NUMBER GAME
; =========================
guess_number_game proc
    mov ah, 09h
    lea dx, guessMsg
    int 21h

    mov ah, 01h
    int 21h

    cmp al, secretNumber
    je win_guess

    mov ah, 09h
    lea dx, guessLose
    int 21h
    ret

win_guess:
    mov ah, 09h
    lea dx, guessWin
    int 21h
    ret
guess_number_game endp

; =========================
; 4. DICE GAME
; =========================
dice_game proc
    mov ah, 09h
    lea dx, diceMsg
    int 21h

    mov ah, 01h
    int 21h

    cmp al, secretDice
    je win_dice

    mov ah, 09h
    lea dx, diceLose
    int 21h
    ret

win_dice:
    mov ah, 09h
    lea dx, diceWin
    int 21h
    ret
dice_game endp


; =========================
; PRINT NUMBER PROCEDURE
; =========================

print_num proc
    push ax
    push bx
    push cx
    push dx

    mov bx,10
    xor cx,cx

next_digit:
    xor dx,dx
    div bx
    push dx
    inc cx

    cmp ax,0
    jne next_digit

print_loop:
    pop dx
    add dl,'0'

    mov ah,02h
    int 21h

    loop print_loop

    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_num endp

; =========================
; EXIT PROGRAM
; =========================

finish:
    mov ah,09h
    lea dx,exitMsg
    int 21h

    mov ah,4Ch
    int 21h
end