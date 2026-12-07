INCLUDE Irvine32.inc

.386
.stack 4096

.data
lookupTable WORD 10, 20, 30, 40, 100, 200, 300, 65535
encodedIndices BYTE 7, 0, 3, 7, 1, 2
total DWORD 0
decodedValues WORD 6 DUP(0)
byteOffsets DWORD 6 DUP(0)
titleMsg BYTE "LOOKUP TABLE DATA RECONSTRUCTION ENGINE", 0
offsetMsg BYTE "Relative byte offsets: ", 0
decodedMsg BYTE "Decoded values: ", 0
totalMsg BYTE "Total value: ", 0
space BYTE " ", 0

.code
main PROC
	mov eax , 0
	mov ecx , 6
	mov esi , 0

	getTotal:
		movzx ebx , BYTE PTR [encodedIndices + esi]
		movzx edx , WORD PTR [lookupTable + ebx * 2]
		mov WORD PTR [decodedValues + esi * 2] , dx
		mov edi , ebx
		add edi , edi
		mov DWORD PTR [byteOffsets + esi * 4] , edi
		add eax , edx
		inc esi
		loop getTotal

	mov total , eax
	
	mov edx , OFFSET titleMsg
	call WriteString
	call Crlf
	call Crlf

	mov edx , OFFSET offsetMsg
	call WriteString

	mov ecx , 6
	mov esi , 0

	printOffset:
		mov eax , DWORD PTR [byteOffsets + esi * 4]
		call WriteDec
		mov edx , OFFSET space
		call WriteString
		INC esi
		loop printOffset

	call Crlf
	mov edx , OFFSET decodedMsg
	call WriteString

	mov ecx , 6
	mov esi , 0

	printDecoded:
		movzx eax , WORD PTR [decodedValues + esi * 2]
		call WriteDec
		mov edx , OFFSET space
		call WriteString
		INC esi
		loop printDecoded

	call Crlf
	mov edx , OFFSET totalMsg
	call WriteString
	mov eax , total
	call WriteDec
	call Crlf

	exit
main ENDP
END main