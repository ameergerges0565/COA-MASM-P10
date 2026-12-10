
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    ; Lookup table: 8 WORD (2-byte) entries
    lookupTable WORD 10, 20, 30, 40, 100, 200, 300, 65535

    ; Encoded indices: 6 BYTE values referring to table indices
    encodedIndices BYTE 7, 0, 3, 7, 1, 2

    ; Output variables
    decodedValues WORD 6 DUP(?)
    byteOffsets DWORD 6 DUP(?)
    totalValue DWORD ?

    ; Labels for output
    decodedValuesLabel BYTE "Decoded values: ", 0
    byteOffsetsLabel BYTE "Relative byte offsets: ", 0
    totalValueLabel BYTE "Total value: ", 0

.code
main PROC

    ; ---------------------------------
    ; Stage 1: Initialize registers
    ; ---------------------------------
    mov ecx, 6                      ; Loop counter: 6 encoded indices
    mov esi, OFFSET encodedIndices  ; Source: encoded indices array
    mov edi, OFFSET decodedValues   ; Destination: decoded values array (WORD)
    mov edx, OFFSET byteOffsets     ; Destination: byte offsets array (DWORD)
    mov ebx, OFFSET lookupTable     ; Base address of lookup table
    mov totalValue, 0               ; Clear 32-bit accumulator

    ; ---------------------------------
    ; Stage 2: Perform core calculations
    ; ---------------------------------
    ; Process each of the 6 encoded indices
P10_Loop:
    ; 1. Get the encoded index (BYTE) from [esi]
    movzx eax, BYTE PTR [esi]       ; eax = encoded index (0-7)

    ; 2. Calculate relative byte offset = index × 2 (WORD element size)
    shl eax, 1                      ; eax = index × 2 (shift left by 1)

    ; 3. Store the relative byte offset (as DWORD) at [edx]
    mov [edx], eax                  ; Store offset
    add edx, 4                      ; Advance to next DWORD slot

    ; 4. Retrieve the table value using indexed addressing with scale factor 2
    ;    tableEntry = lookupTable[index * 2]
    ;    Since lookupTable is WORD array, we use scaled-index addressing
    movzx eax, WORD PTR [ebx + eax] ; eax = table value at index*2 offset

    ; 5. Store the decoded value at [edi]
    mov [edi], ax                   ; Store WORD value
    add edi, 2                      ; Advance to next WORD slot

    ; 6. Accumulate into total (unsigned extension, 32-bit accumulator)
    add totalValue, eax             ; Add table value to accumulator

    ; Move to next index
    inc esi                         ; Next encoded index byte
    loop P10_Loop                   ; Decrement ecx, continue if not zero

    ; ---------------------------------
    ; Stage 3: Complete result storage
    ; ---------------------------------
    ; All decoded values, byte offsets, and total are now computed

    ; ---------------------------------
    ; Stage 4: Display computed results
    ; ---------------------------------
    ; Print decoded values array (6 WORDs, unsigned decimal)
    COA_PrintArray decodedValuesLabel, decodedValues, LENGTHOF decodedValues, TYPE decodedValues, 0, 0

    ; Print byte offsets array (6 DWORDs, unsigned decimal)
    COA_PrintArray byteOffsetsLabel, byteOffsets, LENGTHOF byteOffsets, TYPE byteOffsets, 0, 0

    ; Print total value (single DWORD)
    COA_PrintArray totalValueLabel, totalValue, 1, TYPE totalValue, 0, 0

resultsReady:
    nop                             ; breakpoint: verify results

    exit
main ENDP
END main
