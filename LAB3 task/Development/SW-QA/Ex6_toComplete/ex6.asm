data segment:	;DTCM content
arr dc16 63,542,245,190,91,86,78,64,83,16,24,62,79,19
sums ds16 2

code segment:	;ITCM content
mov r1,arr
mov r2,sums
mov r4,0
mov r5,1
mov r6,14
mov r8,0
mov r9,0
ld  r7,0(r1)
add r9,r9,r7
add r1,r1,r5
add r4,r4,r5
sub r10,r4,r6
jlo -6
st  r8,0(r2)
st  r9,1(r2)
done
nop
jmp -2
