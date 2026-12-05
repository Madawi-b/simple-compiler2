B:
while:
push Y
pop r2 
cmp r2,0 
be endwhile
push Y
push 1
pop r1
pop r2
sub r2, r1
push r2
pop Y
b while
endwhile
ret
main:
push X
push 2
pop r1
pop r2
sub r2, r1
push r2
pop r2 
cmp r2,0 
be else
call B
else:
exit
