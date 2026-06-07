%macro print 2
mov eax,4
mov ebx,1
mov ecx,%1
mov edx,%2
int 0x80
%endmacro

section .data

menu db 10,"========================================",10
     db "      LIBRARY MANAGEMENT SYSTEM",10
     db "========================================",10,10
     db " [1] View Book Details",10
     db " [2] View Available Books",10
     db " [3] View Borrowed Books",10
     db " [4] Delete Book",10
     db " [5] Restore Book",10
     db " [6] View Discussion Rooms",10
     db " [7] View Available Rooms",10
     db " [8] View Occupied Rooms",10
     db " [9] Library Statistics",10
     db " [A] Reset Records",10
     db " [B] Exit System",10,10
     db "========================================",10
     db " Enter Choice: "
menuLen equ $-menu

bookPrompt db 10,"Enter Book ID (1-9): "
bookPromptLen equ $-bookPrompt

invalidMsg db 10,"Invalid Input!",10
invalidMsgLen equ $-invalidMsg

continueMsg db 10,"Press ENTER To Continue...",10
continueMsgLen equ $-continueMsg

bookDeleted db 10,"Book Deleted Successfully!",10
bookDeletedLen equ $-bookDeleted

bookRestored db 10,"Book Restored Successfully!",10
bookRestoredLen equ $-bookRestored

alreadyDeleted db 10,"Book Already Deleted!",10
alreadyDeletedLen equ $-alreadyDeleted

notDeleted db 10,"Book Is Not Deleted!",10
notDeletedLen equ $-notDeleted

statsTitle db 10,"========== LIBRARY STATISTICS ==========",10
statsTitleLen equ $-statsTitle

allBooksTitle db 10,"========== BOOK LIST ==========" ,10
allBooksTitleLen equ $-allBooksTitle

availableBooksTitle db 10,"========== AVAILABLE BOOKS ==========" ,10
availableBooksTitleLen equ $-availableBooksTitle

borrowedBooksTitle db 10,"========== BORROWED BOOKS ==========" ,10
borrowedBooksTitleLen equ $-borrowedBooksTitle

roomsTitle db 10,"========== DISCUSSION ROOMS ==========" ,10
roomsTitleLen equ $-roomsTitle

availableRoomsTitle db 10,"========== AVAILABLE ROOMS ==========" ,10
availableRoomsTitleLen equ $-availableRoomsTitle

occupiedRoomsTitle db 10,"========== OCCUPIED ROOMS ==========" ,10
occupiedRoomsTitleLen equ $-occupiedRoomsTitle

thankMsg db 10,"Thank You For Using LMS!",10
thankMsgLen equ $-thankMsg

statusAvail db "Status      : Available",10
statusAvailLen equ $-statusAvail

statusBorrow db "Status      : Borrowed",10
statusBorrowLen equ $-statusBorrow

statusDelete db "Status      : Deleted",10
statusDeleteLen equ $-statusDelete

newline db 10
num db '0',10

book1 db 10,"Book ID     : 1",10,"ISBN        : 9781001",10,"Title       : Assembly Language",10,"Author      : John Carter",10,"Description : NASM fundamentals.",10
book1Len equ $-book1
book2 db 10,"Book ID     : 2",10,"ISBN        : 9781002",10,"Title       : Operating Systems",10,"Author      : Sarah Lee",10,"Description : Core OS concepts.",10
book2Len equ $-book2
book3 db 10,"Book ID     : 3",10,"ISBN        : 9781003",10,"Title       : Computer Networks",10,"Author      : Mike Tan",10,"Description : Network communication basics.",10
book3Len equ $-book3
book4 db 10,"Book ID     : 4",10,"ISBN        : 9781004",10,"Title       : Linux Programming",10,"Author      : Adam Lim",10,"Description : Linux system programming.",10
book4Len equ $-book4
book5 db 10,"Book ID     : 5",10,"ISBN        : 9781005",10,"Title       : Database Systems",10,"Author      : Eric Wong",10,"Description : Relational database design.",10
book5Len equ $-book5
book6 db 10,"Book ID     : 6",10,"ISBN        : 9781006",10,"Title       : Cyber Security",10,"Author      : Jason Ng",10,"Description : Security principles and risks.",10
book6Len equ $-book6
book7 db 10,"Book ID     : 7",10,"ISBN        : 9781007",10,"Title       : Data Structures",10,"Author      : Henry Yap",10,"Description : Algorithms and structures.",10
book7Len equ $-book7
book8 db 10,"Book ID     : 8",10,"ISBN        : 9781008",10,"Title       : Web Development",10,"Author      : Daniel Ho",10,"Description : Modern web application design.",10
book8Len equ $-book8
book9 db 10,"Book ID     : 9",10,"ISBN        : 9781009",10,"Title       : Artificial Intelligence",10,"Author      : Chloe Tan",10,"Description : AI concepts and applications.",10
book9Len equ $-book9
borrow1 db "Student ID  : TP075829",10
borrow1Len equ $-borrow1
borrow2 db "Student ID  : TP074562",10
borrow2Len equ $-borrow2
borrow3 db "Student ID  : TP072211",10
borrow3Len equ $-borrow3
borrow4 db "Student ID  : TP071998",10
borrow4Len equ $-borrow4
borrow5 db "Student ID  : TP076123",10
borrow5Len equ $-borrow5
borrow6 db "Student ID  : TP070333",10
borrow6Len equ $-borrow6
borrow7 db "Student ID  : TP078551",10
borrow7Len equ $-borrow7
borrow8 db "Student ID  : TP073444",10
borrow8Len equ $-borrow8
borrow9 db "Student ID  : TP079887",10
borrow9Len equ $-borrow9
room1 db 10,"Room ID     : DR-01",10,"Capacity    : 4",10,"Monitors    : 1",10
room1Len equ $-room1
room2 db 10,"Room ID     : DR-02",10,"Capacity    : 6",10,"Monitors    : 2",10
room2Len equ $-room2
room3 db 10,"Room ID     : DR-03",10,"Capacity    : 8",10,"Monitors    : 2",10
room3Len equ $-room3
room4 db 10,"Room ID     : DR-04",10,"Capacity    : 10",10,"Monitors    : 3",10
room4Len equ $-room4
room5 db 10,"Room ID     : DR-05",10,"Capacity    : 12",10,"Monitors    : 4",10
room5Len equ $-room5

roomStudent1 db "Student ID  : TP075829",10
roomStudent1Len equ $-roomStudent1
roomStudent2 db "Student ID  : TP074562",10
roomStudent2Len equ $-roomStudent2
roomStudent3 db "Student ID  : TP070888",10
roomStudent3Len equ $-roomStudent3
roomStudent4 db "Student ID  : TP079911",10
roomStudent4Len equ $-roomStudent4
roomStudent5 db "Student ID  : TP073001",10
roomStudent5Len equ $-roomStudent5

bookPtrs dd book1,book2,book3,book4,book5,book6,book7,book8,book9
bookLens dd book1Len,book2Len,book3Len,book4Len,book5Len,book6Len,book7Len,book8Len,book9Len
borrowPtrs dd borrow1,borrow2,borrow3,borrow4,borrow5,borrow6,borrow7,borrow8,borrow9
borrowLens dd borrow1Len,borrow2Len,borrow3Len,borrow4Len,borrow5Len,borrow6Len,borrow7Len,borrow8Len,borrow9Len

roomPtrs dd room1,room2,room3,room4,room5
roomLens dd room1Len,room2Len,room3Len,room4Len,room5Len
roomStudentPtrs dd roomStudent1,roomStudent2,roomStudent3,roomStudent4,roomStudent5
roomStudentLens dd roomStudent1Len,roomStudent2Len,roomStudent3Len,roomStudent4Len,roomStudent5Len

availableBooksText db 10,"Total Available Books : "
availableBooksTextLen equ $-availableBooksText
borrowedBooksText db 10,"Total Borrowed Books  : "
borrowedBooksTextLen equ $-borrowedBooksText
deletedBooksText db 10,"Total Deleted Books   : "
deletedBooksTextLen equ $-deletedBooksText

totalBooksText db 10,"Total Books           : 9",10
totalBooksTextLen equ $-totalBooksText

totalRoomsText db 10,"Total Rooms           : 5",10
totalRoomsTextLen equ $-totalRoomsText

availableRoomsText db "Available Rooms       : "
availableRoomsTextLen equ $-availableRoomsText
occupiedRoomsText db "Occupied Rooms        : "
occupiedRoomsTextLen equ $-occupiedRoomsText

section .bss
choice resb 2
input resb 2
pauseBuf resb 2
bookStatus resb 9
roomStatus resb 5
availableBookCount resb 1
borrowedBookCount resb 1
deletedBookCount resb 1

availableRoomCount resb 1
occupiedRoomCount resb 1

section .text
global _start

_start:
mov byte [bookStatus],0
mov byte [bookStatus+1],1
mov byte [bookStatus+2],0
mov byte [bookStatus+3],0
mov byte [bookStatus+4],1
mov byte [bookStatus+5],2
mov byte [bookStatus+6],0
mov byte [bookStatus+7],1
mov byte [bookStatus+8],0

mov byte [roomStatus],0
mov byte [roomStatus+1],1
mov byte [roomStatus+2],0
mov byte [roomStatus+3],1
mov byte [roomStatus+4],0

menu_loop:
print menu,menuLen

mov eax,3
mov ebx,0
mov ecx,choice
mov edx,2
int 0x80

mov al,[choice]
cmp al,'1'
je view_book_details
cmp al,'2'
je view_available_books
cmp al,'3'
je view_borrowed_books
cmp al,'4'
je delete_book
cmp al,'5'
je restore_book
cmp al,'6'
je view_rooms
cmp al,'7'
je view_available_rooms
cmp al,'8'
je view_occupied_rooms
cmp al,'9'
je statistics
cmp al,'A'
je reset_records
cmp al,'a'
je reset_records
cmp al,'B'
je exit_program
cmp al,'b'
je exit_program
jmp invalid_input

view_book_details:
call show_book_ids
print bookPrompt,bookPromptLen
call read_book
call print_book
mov al,[bookStatus+esi]
cmp al,0
je detail_available
cmp al,1
je detail_borrowed
print statusDelete,statusDeleteLen
jmp pause_screen

detail_available:
print statusAvail,statusAvailLen
jmp pause_screen

detail_borrowed:
print statusBorrow,statusBorrowLen
jmp pause_screen

view_available_books:
print availableBooksTitle,availableBooksTitleLen
xor esi,esi

available_loop:
cmp esi,9
je available_count
cmp byte [bookStatus+esi],0
jne next_available
call print_book

next_available:
inc esi
jmp available_loop

available_count:
xor bl,bl
xor esi,esi

available_count_loop:
cmp esi,9
je available_done
cmp byte [bookStatus+esi],0
jne next_available_count
inc bl

next_available_count:
inc esi
jmp available_count_loop

available_done:
mov [availableBookCount],bl

print availableBooksText,availableBooksTextLen

mov al,[availableBookCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

jmp pause_screen

view_borrowed_books:
print borrowedBooksTitle,borrowedBooksTitleLen
xor esi,esi

borrowed_loop:
cmp esi,9
je borrowed_count
cmp byte [bookStatus+esi],1
jne next_borrowed
call print_book
call print_student

next_borrowed:
inc esi
jmp borrowed_loop

borrowed_count:
xor bl,bl
xor esi,esi

borrowed_count_loop:
cmp esi,9
je borrowed_done
cmp byte [bookStatus+esi],1
jne next_borrowed_count
inc bl

next_borrowed_count:
inc esi
jmp borrowed_count_loop

borrowed_done:
mov [borrowedBookCount],bl

print borrowedBooksText,borrowedBooksTextLen

mov al,[borrowedBookCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

jmp pause_screen

delete_book:
print availableBooksTitle,availableBooksTitleLen
xor esi,esi

delete_show_loop:
cmp esi,9
je delete_prompt
cmp byte [bookStatus+esi],2
je delete_next
call print_book

delete_next:
inc esi
jmp delete_show_loop

delete_prompt:
print bookPrompt,bookPromptLen
call read_book
mov byte [bookStatus+esi],2
print bookDeleted,bookDeletedLen
jmp pause_screen

restore_book:
print allBooksTitle,allBooksTitleLen
xor esi,esi

restore_show_loop:
cmp esi,9
je restore_prompt
cmp byte [bookStatus+esi],2
jne restore_next
call print_book

restore_next:
inc esi
jmp restore_show_loop

restore_prompt:
print bookPrompt,bookPromptLen
call read_book
cmp byte [bookStatus+esi],2
jne not_deleted_msg
mov byte [bookStatus+esi],0
print bookRestored,bookRestoredLen
jmp pause_screen

view_rooms:
print roomsTitle,roomsTitleLen
xor esi,esi

room_loop:
cmp esi,5
je pause_screen
call print_room
inc esi
jmp room_loop

view_available_rooms:
print availableRoomsTitle,availableRoomsTitleLen
xor esi,esi

available_room_loop:
cmp esi,5
je available_room_count
cmp byte [roomStatus+esi],0
jne next_available_room
call print_room

next_available_room:
inc esi
jmp available_room_loop

available_room_count:
xor bl,bl
xor esi,esi

available_room_count_loop:
cmp esi,5
je available_room_done
cmp byte [roomStatus+esi],0
jne next_available_room_count
inc bl

next_available_room_count:
inc esi
jmp available_room_count_loop

available_room_done:
mov [availableRoomCount],bl

print availableRoomsText,availableRoomsTextLen

mov al,[availableRoomCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

jmp pause_screen

view_occupied_rooms:
print occupiedRoomsTitle,occupiedRoomsTitleLen
xor esi,esi

occupied_room_loop:
cmp esi,5
je occupied_room_count
cmp byte [roomStatus+esi],1
jne next_occupied_room
call print_room
call print_room_student

next_occupied_room:
inc esi
jmp occupied_room_loop

occupied_room_count:
xor bl,bl
xor esi,esi

occupied_room_count_loop:
cmp esi,5
je occupied_room_done
cmp byte [roomStatus+esi],1
jne next_occupied_room_count
inc bl

next_occupied_room_count:
inc esi
jmp occupied_room_count_loop

occupied_room_done:
mov [occupiedRoomCount],bl

print occupiedRoomsText,occupiedRoomsTextLen

mov al,[occupiedRoomCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

jmp pause_screen

statistics:
print statsTitle,statsTitleLen
print totalBooksText,totalBooksTextLen

xor eax,eax
xor ebx,ebx
xor ecx,ecx
xor esi,esi

stats_book_loop:
cmp esi,9
je stats_book_done
mov dl,[bookStatus+esi]
cmp dl,0
je stat_available
cmp dl,1
je stat_borrowed
inc cl
jmp next_stats_book

stat_available:
inc al
jmp next_stats_book

stat_borrowed:
inc bl

next_stats_book:
inc esi
jmp stats_book_loop

stats_book_done:

mov byte [availableBookCount],al
mov byte [borrowedBookCount],bl
mov byte [deletedBookCount],cl

stats_rooms:
print availableBooksText,availableBooksTextLen

mov al,[availableBookCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

print borrowedBooksText,borrowedBooksTextLen

mov al,[borrowedBookCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

print deletedBooksText,deletedBooksTextLen

mov al,[deletedBookCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

print totalRoomsText,totalRoomsTextLen

xor dh,dh
xor esi,esi

room_stats_loop:
cmp esi,5
je room_stats_done
cmp byte [roomStatus+esi],1
jne next_room_stat
inc dh
next_room_stat:
inc esi
jmp room_stats_loop


room_stats_done:
mov al,5
sub al,dh
mov [availableRoomCount],al
mov [occupiedRoomCount],dh

print availableRoomsText,availableRoomsTextLen

mov al,[availableRoomCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

print occupiedRoomsText,occupiedRoomsTextLen

mov al,[occupiedRoomCount]
add al,'0'
mov [num],al
mov byte [num+1],10

print num,2

jmp pause_screen

reset_records:
xor esi,esi

reset_books:
cmp esi,9
je reset_rooms
mov byte [bookStatus+esi],0
inc esi
jmp reset_books

reset_rooms:
xor esi,esi

reset_room_loop:
cmp esi,5
je reset_done
mov byte [roomStatus+esi],0
inc esi
jmp reset_room_loop

reset_done:
print newline,1
print bookRestored,bookRestoredLen
jmp pause_screen

invalid_input:
print invalidMsg,invalidMsgLen
jmp pause_screen

already_deleted_msg:
print alreadyDeleted,alreadyDeletedLen
jmp pause_screen

not_deleted_msg:
print notDeleted,notDeletedLen
jmp pause_screen

pause_screen:
print continueMsg,continueMsgLen
mov eax,3
mov ebx,0
mov ecx,pauseBuf
mov edx,2
int 0x80
jmp menu_loop

show_book_ids:
print allBooksTitle,allBooksTitleLen
xor esi,esi

show_loop:
cmp esi,10
je show_done
call print_book
inc esi
jmp show_loop

show_done:
ret

read_book:
mov eax,3
mov ebx,0
mov ecx,input
mov edx,2
int 0x80
mov al,[input]
sub al,'1'
cmp al,8
ja invalid_input
movzx esi,al
ret



print_book:
ov eax,[bookPtrs+esi*4]
mov edx,[bookLens+esi*4]
mov ecx,eax
mov eax,4
mov ebx,1
int 0x80
ret

print_student:
mov eax,[borrowPtrs+esi*4]
mov edx,[borrowLens+esi*4]
mov ecx,eax
mov eax,4
mov ebx,1
int 0x80
ret

print_room:
mov eax,[roomPtrs+esi*4]
mov edx,[roomLens+esi*4]
mov ecx,eax
mov eax,4
mov ebx,1
int 0x80
ret

print_room_student:
mov eax,[roomStudentPtrs+esi*4]
mov edx,[roomStudentLens+esi*4]
mov ecx,eax
mov eax,4
mov ebx,1
int 0x80
ret

exit_program:
print thankMsg,thankMsgLen
mov eax,1
mov ebx,0
int 0x80
