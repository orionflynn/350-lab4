	.globl lab04b

lab04b: 
	
	SUB SP, SP, #16
	STP X19, X30, [SP, #0]
	
	MOV X19, X0                 //saves n in X19
	                            
	CMP X19, #0                 //compares n to 0
	
	B.NE recursive
	
	MOV X0, #1                  //set return to 1
	B end_factorial
	
recursive:
	
	SUB X0, X19, #1             //creating n-1
	BL lab04b                   //calling factorial(n-1)
	
	MOV X1, X19                 //moving saved n to X1
	BL my_mul                   //call my_mul with X0 and X1
	
end_factorial:
	
	LDP X19, X30, [SP, #0]      //restore original X19 and X30 values from stack
	ADD SP, SP, #16             //deallocating space from stack
	
	RET
