#x1 return adress for calling
#x2 size
#x3 pointer to first element
#x4 incrementer value
#x5 left value
#x6 middle value
#x7 right value
#x8 intermediate value
#x10 pointer to current value
#x11 return value from medianos
#x31, random value of 1
lw x2, 0x00000004(x0) 
lw x3, 0x00000008(x0) 

addi x4, zero, 0
addi x31, zero, 1
lw x8, 0(x3)
for:
	addi x4, x4, 1
	beq x2, x4, write_last	
 	add t3, x4, x4
 	add t3, t3, t3
 	add a0, t3, x3
 	jal x1, medianos
 	beq x4, x31, skip_first_element
 	sw x8, -4(a0)       #intermediate into array
 	skip_first_element:
 	add x8, a1, zero   #return value into intermediate
 	
	jal zero, for 


medianos:
lw   t0, -4(a0)  
lw   t1,  0(a0)     
lw   t2,  4(a0)      

blt t0, t1, l1
jal zero, l2



l1:
blt t1, t2, returnmid
jal zero, l3

l2:
blt t0, t2, returnleft 
jal zero, l4


l3:
blt t0, t2, returnright
jal zero, returnleft

l4:
blt t1, t2, returnright
jal zero, returnmid
#----------------------------------------------------------
returnmid:

addi a1, t1, 0
jalr x0, x1, 0 

#----------------------------------------------------------
returnleft:

addi a1, t0, 0
jalr x0, x1, 0 

#----------------------------------------------------------
returnright:

addi a1, t2, 0
jalr x0, x1, 0 




write_last:
sw x8, 0(a0) 
