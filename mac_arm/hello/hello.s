// hello world in ARM assembler for macOS
//
// x0-x12 paramters for unix sys calls
// x16 - mach system call function number

.global _start
.align 4

_start: mov x0, #1 // literal 1 to reg 0 means stdout
    adr x1, hello_str
    mov x2, #29 // len of hello_str
    mov x16, #4 // write system call
    svc #0x80 // Call mach kernel

    // graceful exit
    mov x0, #0 // return code 0
    mov x16, #1 // syscall 1 terminates
    svc #0x80 // Call mach kernel

hello_str: .ascii "Hello macOS from assembler!\n"