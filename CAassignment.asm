                                          .8086
.model small

.stack 1000
.data

;main menu option
                                                                             
logo            db              "     __  __  ____  _   _ ____   ____ _____ ____  "
                db 10,13,       "     \ \/ / | __ )| | | |  _ \ / ___| ____|  _ \ "
                db 10,13,       "      \  /  |  _ \| | | | |_) | |  _|  _| | |_) |"
                db 10,13,       "      /  \  | |_) | |_| |  _ <| |_| | |___|  _ < "
                db 10,13,       "     /_/\_\ |____/ \___/|_| \_\\____|_____|_| \_\"
                db 10,13,       "$"
             

;---------------------------------------------------------------------------------- 
menu            db              "_______________________"
                db 10,13,       "| Welcome to X BURGER |"
                db 10,13,       "|---------------------|"
                db 10,13,       "|   1.ORDER MENU      |"
                db 10,13,       "|   2.REPORTING       |"
                db 10,13,       "|   3.EXIT            |"
                db 10,13,       "|_____________________|"
                
                db 10,13,10,13, "PLease enter option: $"
                
option          db ?

invalidOption   db 10,13, "Invalid option...enter any key to continue...$"

;----------------------------------------------------------------------------
;product

productMenu     db              "____________________________________"
                db 10,13,       "| NO.| Item            | Price(RM) |"
                db 10,13,       "|----------------------------------|"
                db 10,13,       "| 1. | Chicken Burger  |   5.00    |"
                db 10,13,       "| 2. | Beef Burger     |   5.00    |"
                db 10,13,       "| 3. | Soda            |   2.00    |"
                db 10,13,       "| 4. | Juice           |   2.00    |"
                db 10,13,       "|__________________________________|"

                db 10,13,       "Input item NO.(Press x to checkout): $"
itemInput       db 100 DUP('$')
invalidInput    db 10,13,       "Invalid input...enter any key to continue...$"
askQuantity     db 10,13,       "Quantity(0-9/press x to cancel order): $"
returnMes       db 10,13,       "Order cancel, return to order page.$"
itemNO1         db 0
itemNO2         db 0
itemNO3         db 0
itemNO4         db 0 
confirm         db 10,13, "Do you confirm your order?(Y/N): $"


;---------------------------------------------------------------------------
;calculation
priceItem1      db 5
priceItem2      db 5
priceItem3      db 2
priceItem4      db 2

quanItem1       db 0
quanItem2       db 0
quanItem3       db 0
quanItem4       db 0

totalItemPrice1 dw 0
totalItemPrice2 dw 0
totalItemPrice3 dw 0
totalItemPrice4 dw 0


quantity        db 0
totalQuantity   dw 0
invalidQuantity db "Invalid quantity...enter any key to continue...$"

quanDigit1      db 0
quanDigit2      db 0

divForPrintLoop dw ?
printEachDigit  db 0

upperline       db 10,13, "______________________________________________$"
summaryMsg      db 10,13, "|                 Order Summary              |$"
receiptMsg      db 10,13, "|                   Receipt                  |"
                db 10,13, "|                                            |"
                db 10,13, "|                  X Burger                  |"
                db 10,13, "|             No.99 SS99/A Sunway            |"
                db 10,13, "|                012 3456789                 |"
                db 10,13, "|                                            |$"
datetime        db 10,13, "|    Date                             Time   |$"  
ko2             db 10,13, "| $"
ko3             db        "                        $"
ko4             db        " |$" 
displayord      db 10,13, "|                 Order#$"
tnkMsg          db 10,13, "|                                            |"
                db 10,13, "|                 Thank You                  |"
                db 10,13, "|               See You Again                |$"


midline1        db 10,13, "|--------------------------------------------|$"
summaryMsg2     db 10,13, "|Item            |Quantity     |Total Price  |$"
midline2        db 10,13, "|--------------------------------------------|$"
                                                          
                                                          
item1Msg        db 10,13, "|Chicken Burger  |$"                        
item2msg        db 10,13, "|Beef Burger     |$"
item3Msg        db 10,13, "|Soda            |$"
item4Msg        db 10,13, "|Juice           |$" 

space           db        "           |$"
space2          db        ".00     |$"
space3          db        ".00     |$"
space8          db        "                   |$"
rmMsg           db "RM$"

upperline2      db 10,13, " ___________________________________________________ $"
reportingMsg    db 10,13, "|                      Reporting                    |$"   
reqi            db 10,13, "| Date :                                  $" 
ko1             db  " |$"
line1           db 10,13, "|---------------------------------------------------|$"
reportingMsg2   db 10,13, "|Item            |Total Quantity  |Total Sale Amount|$"

space4          db  "              |$"
space5          db  ".00         |$"
bottomline2     db 10,13, "|___________________________________________________|$"
back            db 10,13, "Press any key back to menu.$"

quantity1       db 0
quantity2       db 0       
quantity3       db 0      
quantity4       db 0       

totalAmount1    dw 0       
totalAmount2    dw 0       
totalAmount3    dw 0       
totalAmount4    dw 0
totalAmount     dw 0
totalPrice      dw 0

ordno           db 0

paymentMsg      db "Press any key to continue payment.$"
promptReceiptMsg db "This is your receipt.$"



       
                 


midline3        db 10,13, "|--------------------------------------------|$"
totalAmountMsg  db 10,13, "|Total Amount:                  RM$"
bottomline      db 10,13, "|____________________________________________|$"


thankyouMsg     db 10,13, "Thank you for purchase!$" 

;---------------------------------------------------------------------------
qrcode          db          " ________________________________"
                db 10,13,   "|########  # ##### # ############|"
                db 10,13,   "|#    #########   ##########    #|"
                db 10,13,   "|#    #### ## ######  ##   #    #|"
                db 10,13,   "|#    ##########     #######    #|"
                db 10,13,   "|##########  #####  ##   ########|"
                db 10,13,   "|####  #  ####  #   # ####   ### |"
                db 10,13,   "|    #  ####  # ##  ### ### #####|"
                db 10,13,   "|###### ##   #######  #### ######|"
                db 10,13,   "|# ############  ######  #####  #|"
                db 10,13,   "|## #########  ##### #  ######## |"
                db 10,13,   "|### #####  ########   ##  # ####|"
                db 10,13,   "|#   ### ## #### ####  #### ### #|"
                db 10,13,   "|#### ###   #   ###   #####  ####|"
                db 10,13,   "|######    ##### # ##  ####  ####|"
                db 10,13,   "|#    # ### ######  # #### #### #|"
                db 10,13,   "|#    ########## ## ##### ####  #|"
                db 10,13,   "|#    # ######## ### #### # # ###|"
                db 10,13,   "|######  ##  #### ####  #     ###|"
                db 10,13,   "|________________________________|"
                db 10,13,   "$"

;---------------------------------------------------------------------------
;date/time

year            dw ?
month           db ?
day             db ?
hour            db ?
minute          db ?
second          db ?


;---------------------------------------------------------------------------

;exit

exitMsg         db 10,13, "Thank you for using X BURGER, goodbye!$"
exitConfirm     db 10,13, "Do you really want to exit?(Y/N): $"
exitReturn      db 10,13, "Return to main menu.$"
invalidExit     db 10,13, "Invalid input...please enter again...$"


;---------------------------------------------------------------------------
;for others             
colorOption     db 7
newline         db 10,13, "$"





;main
.code

;main function
main proc
    
    mov  ax,@data
    mov  ds,ax 
    
;call for main menu
    call mainMenu
    mov  ah,4ch
    int  21h
    
main endp

;write code here


;main menu function
mainMenu proc
    
;clear screen
    mov ah,06h
    mov al,00h
    mov bh,colorOption
    mov cx,0000h
    mov dx,184Fh
    int 10h
    
;set position
    mov ah,02h
    mov bh,0
    mov dh,1
    mov dl,0
    int 10h
    
;print logo    
    mov ah,09h
    lea dx,logo
    int 21h
    
;output menu    
    mov ah,09h
    lea dx,menu
    int 21h

;input option    
    mov ah,01h
    int 21h
    mov option,al
    
;option selected
    cmp option,31h
    je  orderPagePor
   
    cmp option,32h
    je  reportingPagePor
     
    cmp option,33h
    je  exitPagePor
    
;no 123
    mov ah,09h
    lea dx,invalidOption
    int 21h
    
;back output menu
    mov ah,01h
    int 21h
    
    jmp mainMenu

;jump to order   
orderPagePor:
    jmp orderPage
    
;jump to report    
reportingPagePor:
    jmp reportingPage

;jump to exit    
exitPagePor:
    jmp exitPage
         
mainMenu endp


;order page
orderPage proc
    
;clear screen
    mov ah,06h
    mov al,00h
    mov bh,colorOption
    mov cx,0000h
    mov dx,184Fh
    int 10h
    
;set position
    mov ah,02h
    mov bh,0
    mov dh,1
    mov dl,0
    int 10h
    
;output product table
    mov ah,09h
    lea dx,productMenu
    int 21h
    
    mov ah,01h
    int 21h
    mov itemInput,al
    
;product select
    cmp itemInput,'1'
    je  item1Por
    
    cmp itemInput,'2'
    je  item2Por
    
    cmp itemInput,'3'
    je  item3Por
    
    cmp itemInput,'4'
    je  item4Por
    
    cmp itemInput,'x'
    je  printReceiptPor
    
    cmp itemInput,'X'
    je  printReceiptPor
    
;no 1234
    mov ah,09h
    lea dx,invalidInput
    int 21h
    
    mov ah,01h
    int 21h
    
    jmp orderPage
        
orderPage endp


;report page
reportingPage proc
    
;clear screen
    mov ah,06h
    mov al,00h
    mov bh,colorOption
    mov cx,0000h
    mov dx,184Fh
    int 10h
    
;set position
    mov ah,02h
    mov bh,0
    mov dh,1
    mov dl,0
    int 10h

;print logo    
    mov ah,09h
    lea dx,logo
    int 21h

;report table    
    mov ah,09h
    lea dx,upperline2
    int 21h
    
    mov ah,09h
    lea dx,reportingMsg
    int 21h
    
    mov ah,09h
    lea dx,reqi
    int 21h
    call date
    
    mov ah,09h
    lea dx,ko1
    int 21h    
    
    mov ah,09h
    lea dx,line1
    int 21h
    
    mov ah,09h
    lea dx,reportingMsg2
    int 21h
                           
                           
    mov ah,09h
    lea dx,line1
    int 21h

;---------------------------------------------------
;item 1    
    mov ah,09h
    lea dx,item1Msg
    int 21h  
    
    mov al,quantity1
    mov quantity,al
    call clearReg
    call printQuantity
    
    mov ah,09h
    lea dx,space4
    int 21h 
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalAmount1
    mov totalPrice,ax
    call printDecimal
    
    mov ah,09h
    lea dx,space5
    int 21h
         
;------------------------------------------------    
;item 2
    
    mov ah,09h
    lea dx,item2Msg
    int 21h
    
    mov al,quantity2
    mov quantity,al
    call clearReg
    call printQuantity
    
    mov ah,09h
    lea dx,space4
    int 21h       
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalAmount2 
    mov totalPrice,ax
    call printDecimal          
    
    mov ah,09h
    lea dx,space5
    int 21h

;------------------------------------------------    
;item 3
 
    mov ah,09h
    lea dx,item3Msg
    int 21h
    
    mov al,quantity3
    mov quantity,al
    call clearReg
    call printQuantity  
    
    mov ah,09h
    lea dx,space4
    int 21h              
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalAmount3 
    mov totalPrice,ax
    call printDecimal            
    
    mov ah,09h
    lea dx,space5
    int 21h
    
;---------------------------------------------------
;item 4

    mov ah,09h
    lea dx,item4Msg
    int 21h
    
    mov al,quantity4
    mov quantity,al
    call clearReg
    call printQuantity    
    
    mov ah,09h
    lea dx,space4
    int 21h              
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalAmount4 
    mov totalPrice,ax
    call printDecimal         
    
    mov ah,09h
    lea dx,space5
    int 21h   
    
    mov ah,09h
    lea dx,bottomline2
    int 21h

;---------------------------------------------------------
;report finish back to main menu
    
    mov ah,09h
    lea dx,back
    int 21h
    
    mov ah,01h
    int 21h
    
    call clearReg
    jmp mainmenu
    ret
reportingPage endp


;exit page
exitPage proc
;clear screen
    mov ah,06h
    mov al,00h
    mov bh,colorOption
    mov cx,0000h
    mov dx,184Fh
    int 10h
    
;set position
    mov ah,02h
    mov bh,0
    mov dh,1
    mov dl,0
    int 10h
    
;exit message
    mov ah,09h
    lea dx,exitConfirm
    int 21h
    
    mov ah,01h
    int 21h
    
    cmp al,'Y'
    je  confirmExit
    cmp al,'y'
    je  confirmExit
    
    cmp al,'N'
    je  returnMenu
    cmp al,'n'
    je  returnMenu
    
;customer input wrong alphebet
    mov ah,09h
    lea dx,invalidExit
    int 21h
    
    mov ah,01h
    int 21h
    
    jmp exitPage


;close program    
confirmExit:
    mov ah,09h
    lea dx,exitMsg
    int 21h
    
    mov ah,4ch
    mov al,00h
    int 21h

;back to main menu    
returnMenu:
    mov ah,09h
    lea dx,exitReturn
    int 21h
    
    mov ah,01h
    int 21h
    
    jmp mainMenu
        
    
exitPage endp


;let customer confirm for quantity
confirmPor proc
    
    mov ah,09h
    lea dx,confirm
    int 21h 
    
    mov ah,01h
    int 21h
    
    cmp al,'y'
    je  aI
    cmp al,'Y'
    je  aI
    cmp al,'n'
    je  b
    cmp al,'N'
    je  b 
    
    mov ah,09h
    lea dx,invalidExit
    int 21h
    
    jmp confirmPor
    
    
    ;continue
    aI:    
    call clearReg
    ret
    
    ;clear quantity and back to order page
    b:           
    mov quantity,0
    call clearReg
  
    jmp orderPage
    
    ret
    
confirmPor endp



;function for quantity
quantityMov proc
    
    mov ah,09h
    lea dx,askQuantity
    int 21h
    
    mov ah,01h
    int 21h
    
    mov quantity,al
    
    cmp al,30h
    je  invalidQuantityPor
    
    cmp al,'x'
    je  return
    
    call confirmPor
    call clearReg
    ret    

;let customer return to order page
return:

    mov ah,09h
    lea dx,newline
    int 21h
        
    mov ah,09h
    lea dx,returnMes
    int 21h
    
    mov ah,01h
    int 21h
        
    jmp orderPage


;when customer input wrong digit        
invalidQuantityPor:

    mov ah,09h
    lea dx,newline
    int 21h
      
    mov ah,09h
    lea dx,invalidQuantity
    int 21h
       
    mov ah,01h
    int 21h   
       
    mov quantity,0
    ret
    
    jmp orderPage
            
quantityMov endp    
    

;clear register 
clearReg proc
    mov ax,0
    mov bx,0
    mov cx,0
    mov dx,0
    ret
    
clearReg endp 
 
 
;make a portal to call add item function    
item1Por:       
    call addItem1   
    jmp  orderPage
    
item2Por:
    call addItem2
    jmp  orderPage
    
item3Por:
    call addItem3
    jmp  orderPage
    
item4Por:
    call addItem4
    jmp  orderPage
    
printReceiptPor:
    jmp  printReceipt 
    

;prepare for print receipt

;add item 1 into each quantity and amount    
addItem1 proc
    call quantityMov
    
    sub quantity,30h

    mov bl,quantity  
    add quanItem1,bl 

    mov al,priceItem1
    mul bl            
    add totalItemPrice1,ax 
    add totalAmount,ax

    call clearReg
    call orderPage
    ret
addItem1 endp
   

;add item 2 into each quantity and amount
addItem2 proc
    call quantityMov
    
    sub quantity,30h

    mov bl,quantity  
    add quanItem2,bl

    mov al,priceItem2
    mul bl            
    add totalItemPrice2,ax
    add totalAmount,ax

    call clearReg
    call orderPage
    ret
    
addItem2 endp   


;add item 3 into each quantity and amount
addItem3 proc
    call quantityMov
    
    sub quantity,30h

    mov bl,quantity  
    add quanItem3,bl 

    mov al,priceItem3
    mul bl            
    add totalItemPrice3,ax
    add totalAmount,ax

    call clearReg
    call orderPage
    ret
    
addItem3 endp   


;add item 4 into each quantity and amount
addItem4 proc
    call quantityMov
    
    sub quantity,30h

    mov bl,quantity  
    add quanItem4,bl 

    mov al,priceItem4
    mul bl            
    add totalItemPrice4,ax
    add totalAmount,ax

    call clearReg
    call orderPage
    ret
    
addItem4 endp   



;print receipt
printReceipt proc
    
;clear screen
    mov ah,06h
    mov al,00h
    mov bh,colorOption
    mov cx,0000h
    mov dx,184Fh
    int 10h
    
;set position
    mov ah,02h
    mov bh,0
    mov dh,1
    mov dl,0
    int 10h
    
;summary message 
    mov ah,09h
    lea dx,upperline
    int 21h
    
    mov ah,09h
    lea dx,summaryMsg
    int 21h
    
    mov ah,09h
    lea dx,midline1
    int 21h
    
    mov ah,09h
    lea dx,summaryMsg2
    int 21h
    
    mov ah,09h
    lea dx,midline2
    int 21h
    
;quantity and total price for item 1
      
    mov ah,09h
    lea dx,item1Msg
    int 21h        
    
    mov al,quanItem1
    mov quantity,al
    call clearReg
    call printQuantity
    
    mov ah,09h
    lea dx,space
    int 21h
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice1 
    mov totalPrice,ax
    call printDecimal
    
    mov ah,09h
    lea dx,space2
    int 21h
    
    
;quantity and total price for item 2

    
    mov ah,09h
    lea dx,item2Msg
    int 21h
    
    mov al,quanItem2
    mov quantity,al
    call clearReg
    call printQuantity
    
    mov ah,09h
    lea dx,space
    int 21h       
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice2 
    mov totalPrice,ax
    call printDecimal          
    
    mov ah,09h
    lea dx,space2
    int 21h
    
;quantity and total price for item 3
  
    mov ah,09h
    lea dx,item3Msg
    int 21h
    
    mov al,quanItem3
    mov quantity,al
    call clearReg
    call printQuantity  
    
    mov ah,09h
    lea dx,space
    int 21h              
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice3 
    mov totalPrice,ax
    call printDecimal            
    
    mov ah,09h
    lea dx,space2
    int 21h
    

;quantity and total price for item 4

    mov ah,09h
    lea dx,item4Msg
    int 21h
    
    mov al,quanItem4
    mov quantity,al
    call clearReg
    call printQuantity    
    
    mov ah,09h
    lea dx,space
    int 21h              
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice4 
    mov totalPrice,ax
    call printDecimal         
    
    mov ah,09h
    lea dx,space2
    int 21h
    
    
;ready to display amount
 
    mov ah,09h
    lea dx,midline3
    int 21h
    
    mov ah,09h
    lea dx,totalAmountMsg
    int 21h              
    
;add to total amount
    mov ax,totalItemPrice1
    add ax,totalItemPrice2
    add ax,totalItemPrice3
    add ax,totalItemPrice4
    mov totalPrice,ax
    add totalAmount,ax
    call printDecimal
    
    
    mov ah,09h
    lea dx,space3
    int 21h
    
    mov ah,09h
    lea dx,bottomline
    int 21h
    
;call to confirm purchase
 
    call confirm1
    
    mov ah,09h
    lea dx,newline
    int 21h
    
    mov ah,09h
    lea dx,qrcode
    int 21h
    
    mov ah,09h
    lea dx,paymentMsg
    int 21h 
    
    mov ah,01h
    int 21h
    
    mov ah,09h
    lea dx,thankyouMsg
    int 21h
    
    call Receipt
    
    mov ah,09h
    lea dx,newline
    int 21h 
        
    mov ah,09h
    lea dx,promptReceiptMsg
    int 21h
      
    mov ah,01h
    int 21h
  
    call clearAll
    
    call mainMenu
    
    ret
    
printReceipt endp


Receipt proc
    
    ;clear screen
    mov ah,06h
    mov al,00h
    mov bh,colorOption
    mov cx,0000h
    mov dx,184Fh
    int 10h
    
;set position
    mov ah,02h
    mov bh,0
    mov dh,1
    mov dl,0
    int 10h
    
;summary message 
    mov ah,09h
    lea dx,upperline
    int 21h
    
    mov ah,09h
    lea dx,receiptMsg
    int 21h  
    
    mov ah,09h
    lea dx,displayord
    int 21h
    
    inc ordno
    mov al,ordno
    mov quantity,al
    call printQuantity
    
    mov ah,09h
    lea dx,space8
    int 21h
    
    mov ah,09h    
    lea dx,datetime
    int 21h
    
    mov ah,09h
    lea dx,ko2
    int 21h
    call date
    
    mov ah,09h
    lea dx,ko3
    int 21h
    call shiji
    
    mov ah,09h
    lea dx,ko4
    int 21h  
    
    mov ah,09h
    lea dx,midline1
    int 21h
    
    mov ah,09h
    lea dx,summaryMsg2
    int 21h
    
    mov ah,09h
    lea dx,midline2
    int 21h
    
;quantity and total price for item 1
      
    mov ah,09h
    lea dx,item1Msg
    int 21h        
    
    mov al,quanItem1 
    add quantity1,al
    mov quantity,al
    call clearReg
    call printQuantity
    
    mov ah,09h
    lea dx,space
    int 21h
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice1 
    add totalAmount1,ax
    mov totalPrice,ax
    call printDecimal
    
    mov ah,09h
    lea dx,space2
    int 21h
    
    
;quantity and total price for item 2

    
    mov ah,09h
    lea dx,item2Msg
    int 21h
    
    mov al,quanItem2
    add quantity2,al
    mov quantity,al 
    call clearReg
    call printQuantity
    
    mov ah,09h
    lea dx,space
    int 21h       
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice2
    add totalAmount2,ax 
    mov totalPrice,ax
    call printDecimal          
    
    mov ah,09h
    lea dx,space2
    int 21h
    
;quantity and total price for item 3
  
    mov ah,09h
    lea dx,item3Msg
    int 21h
    
    mov al,quanItem3   
    add quantity3,al
    mov quantity,al
    call clearReg
    call printQuantity  
    
    mov ah,09h
    lea dx,space
    int 21h              
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice3
    add totalAmount3,ax 
    mov totalPrice,ax
    call printDecimal            
    
    mov ah,09h
    lea dx,space2
    int 21h
    

;quantity and total price for item 4

    mov ah,09h
    lea dx,item4Msg
    int 21h
    
    mov al,quanItem4 
    add quantity4,al
    mov quantity,al
    call clearReg
    call printQuantity    
    
    mov ah,09h
    lea dx,space
    int 21h              
    
    mov ah,09h
    lea dx,rmMsg
    int 21h
    
    mov ax,totalItemPrice4
    add totalAmount4,ax 
    mov totalPrice,ax
    call printDecimal         
    
    mov ah,09h
    lea dx,space2
    int 21h
    
    
;ready to display amount
 
    mov ah,09h
    lea dx,midline3
    int 21h
    
    mov ah,09h
    lea dx,totalAmountMsg
    int 21h              
    
;add to total amount
    mov ax,totalItemPrice1
    add ax,totalItemPrice2
    add ax,totalItemPrice3
    add ax,totalItemPrice4
    mov totalPrice,ax
    add totalAmount,ax
    call printDecimal
    
    
    mov ah,09h
    lea dx,space3
    int 21h
    
    mov ah,09h
    lea dx,tnkMsg
    int 21h
    
    mov ah,09h
    lea dx,bottomline
    int 21h
    ret
      
      
Receipt endp




;let customer confirm to purchase
confirm1 proc
    
    mov ah,09h
    lea dx,confirm
    int 21h
    
    mov ah,01h
    int 21h
    
    cmp al,'y'
    je  continue
    
    cmp al,'Y'
    je  continue
    
    cmp al,'n'
    je  return1
    
    cmp al,'N'
    je  return1
    
    mov ah,09h
    lea dx,invalidInput
    int 21h
    
    jmp confirm1
      
    continue:
    ret
    
    return1:
    call clearAll
    call clearReg
    jmp orderPage
    
confirm1 endp


;use to print decimal for quantity  
printQuantity proc

    call clearReg
    mov  bl,10d         ;10 decimal
    mov  al,quantity    ;put quantity
    div  bl
    mov  quanDigit1,al  ;if 14 al 1
    mov  quanDigit2,ah  ;if 14 ah 4

    mov  ah,02h
    add  quanDigit1,30h ;add '0'
    mov  dl,quanDigit1  ;print
    int  21h

    mov  ah,02h
    add  quanDigit2,30h
    mov  dl,quanDigit2  
    int  21h

    call clearReg
    ret

printQuantity endp



;use to print decimal for amount
printDecimal proc 
    
    call clearReg

    mov  cx,3                 ;loop for 3 times
    mov  divForPrintLoop,100d ;100 decimal

;loop
lpPrint:                   
    
    mov  ax,totalPrice
    mov  bx,divForPrintLoop
    div  bx
    mov  bx,0
    mov  printEachDigit,al  ;lower digit
    mov  totalPrice,dx      ;put remainder inside to loop

    mov  ah,02h
    add  printEachDigit,30h ;add '0'
    mov  dl,printEachDigit  ;print digit
    int  21h
    mov  dx,0               ;reset remainder

    mov  ax,divForPrintLoop
    mov  bx,10d
    div  bx                 ;100d/10d=10d  10d/10d=1d
    mov  divForPrintLoop,ax ;put back
    mov  dx,0

    loop lpPrint

    ret
   
printDecimal endp

;clear for order item
clearAll proc 
    
    mov quanItem1,0
    mov quanItem2,0
    mov quanItem3,0
    mov quanItem4,0
    mov totalItemPrice1,0
    mov totalItemPrice2,0
    mov totalItemPrice3,0
    mov totalItemPrice4,0
    mov totalPrice,0
    ret
    
clearAll endp


;clear for report variable
clearReport proc
    
    mov quantity1,0
    mov totalAmount1,0
    mov quantity2,0
    mov totalAmount2,0
    mov quantity3,0
    mov totalAmount3,0
    mov quantity4,0
    mov totalAmount4,0 
    ret
    
clearReport endp

shiji proc
    
    mov ah, 2ch               
    int 21h
    mov hour, ch             
    mov minute, cl            
    mov second, dh            

    mov al, hour
    call 2digit
    mov ah, 02h
    mov dl, ':'               
    int 21h

    mov al, minute
    call 2digit
    mov ah, 02h
    mov dl, ':'               
    int 21h

    mov al, second
    call 2digit

    ret

shiji endp
     
     
;date
date proc
    
     mov ah, 2ah              
    int 21h
    mov year, cx              
    mov month, dh             
    mov day, dl               

    mov ax, year
    call 4digit
    mov ah, 02h
    mov dl, '/'               
    int 21h

    mov al, month
    call 2digit
    mov ah, 02h
    mov dl, '/'               
    int 21h

    mov al, day
    call 2digit 
    
    ret
    
date endp


;4digit
4digit proc
    
    push ax
    push dx
    xor dx, dx
    mov bx, 1000            
    div bx                   
    add al, '0'  
    mov cx, dx
    mov dl, al
    mov ah, 02h
    int 21h                  

    mov ax, cx      
    xor dx, dx
    mov bx, 100             
    div bx
    add al, '0'
    mov cx, dx 
    mov dl, al
    mov ah, 02h
    int 21h                  

    mov ax, cx
    xor dx, dx
    mov bx, 10               
    div bx
    add al, '0'
    mov cx, dx 
    mov dl, al
    mov ah, 02h
    int 21h                  

    mov dx, cx
    add dl, '0'             
    mov ah, 02h
    int 21h 
    
    pop dx
    pop ax
    ret                 
    
4digit endp  

2digit proc
     
    push ax
    push dx
    xor dx, dx
    mov ah, 00
    mov bx, 10               
    div bx
    add al, '0'
    mov cx, dx 
    mov dl, al
    mov ah, 02h
    int 21h                  

    mov dx, cx
    add dl, '0'             
    mov ah, 02h
    int 21h 
    
    pop dx
    pop ax
    ret                 
               
2digit endp