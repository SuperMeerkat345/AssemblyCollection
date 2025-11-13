.intel_syntax noprefix
.global _start
_start:
	push 0x3736  # Push 0x3736 (ASCII for 67) onto stack for easy access later 

	mov rax, 1   # Syscall write
	mov rdi, 1   # arg1 = fd (stdout)
	mov rsi, rsp # arg2 = pointer (address of last thing pushed to stack which is our buffer)
	mov rdx, 8   # arg3 = size (8 bytes since that is how much is pushed)
	syscall

	mov rax, 60  # Syscall exit
	syscall
