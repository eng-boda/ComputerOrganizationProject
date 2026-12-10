INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.386
.stack 4096

.data
lookupTable WORD 100, 200, 300, 400, 500, 600, 700, 800
encodedIndices BYTE 3, 3, 0, 7, 3, 1
totalValue DWORD 0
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

	mov totalValue , eax

	resultsReady:
		nop

	; Print title
	mov edx, OFFSET titleMsg
	call WriteString
	call Crlf
	call Crlf

	; Print relative byte offsets
	COA_PrintArray offsetMsg, byteOffsets, 6, TYPE byteOffsets, 0, 0

	; Print decoded values
	COA_PrintArray decodedMsg, decodedValues, 6, TYPE decodedValues, 0, 0

	; Print total value
	COA_PrintArray totalMsg, totalValue, 1, TYPE totalValue, 0, 0

	evidenceReady:
		nop

	exit
main ENDP
END main