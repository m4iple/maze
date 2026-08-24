default rel

section .data
	; LCG Initial State
	seed dq 1

	; Prompt string
	prompt db "Walk a direction (n, s, w, e): "
	prompt_ln equ $ - prompt

	; Room strings with new line
	room0 db "A silent void stretches endlessly around you.", 10 ;[cite: 1]
	r0_len equ $ - room0

	room1 db "A dusty bank glows beneath a flickering chandelier.", 10 ;[cite: 1]
	r1_len equ $ - room1

	room2 db "A cluttered workshop hums with unfinished machines.", 10 ;[cite: 1]
	r2_len equ $ - room2

	; 64-bit pointer arrays
	rooms dq room0, room1, room2
	rooms_ln dq r0_len, r1_len, r2_len

section .bss
	; Buffer for stdin
	input resb 2

section .text
	global _start

_start:
	; read cpu time-stamp counter
	rdtsc                          ; loads the 64-bit cycle counter into EDX (upper) and EAX (lower)

	; Combine 32-bit register into one 64-bit seed
	shl rdx, 32                   ; shift the upper 32 bits into the high half of RDX
	or rax, rdx                  ; merge rdx and eax together into rax

	; store seed
	mov [seed], rax

	main_loop:
		; Print the prompt
		mov rax, 1                 ; syscall: sys_write
		mov rdi, 1                 ; stout
		mov rsi, prompt            ; pointer to prompt string
		mov rdx, prompt_ln        ; length of prompt
		syscall

		; Read user ompit
		mov rax, 0                 ; syscall: sys_read
		mov rdi, 0                 ; stdin
		mov rsi, input             ; pointer to .bss Buffer
		mov rdx, 2                 ; read 2 bytes
		syscall

		; Validate input
		mov al, byte [input]       ; load the first byte of input into AL
		cmp al, 'n'                ; check for 'n'
		je generate_room
		cmp al, 's'                ; check for 's'
		je generate_room
		cmp al, 'w'                ; check for 'w'
		je generate_room
		cmp al, 'e'                ; check for 'e'
		je generate_room

	exit:
		mov rax, 60                ; syscall: sys_exit
		xor rdi, rdi               ; exit code 0
		syscall

	generate_room:
		; LCG
		mov rax, [seed]
		mov rcx, 1103515245
		mul rcx                    ; RDX:RAX = RAX * RCX
		add rax, 12345
		mov [seed], rax            ; save new seed

		; Modulo 3
		xor rdx, rdx               ; clear register
		mov rcx, 3
		div rcx                    ; divide RDX:RAX by 3. Remainder goes to RDX

		; output rooms
		mov r8, rdx                 ; move remainder to r8 to clear rdx

		mov rax, 1                 ; syscall: sys_write
		mov rdi, 1                 ; stout
		mov rsi, [rooms + r8*8]    ; difference array element (base address + index * 8 bytes)
		mov rdx, [rooms_ln + r8*8] ; fetch matching length
		syscall

		; repeat
		jmp main_loop
