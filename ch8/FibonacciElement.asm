@256
D=A
@SP
M=D
// push returnAddress
@$ret.1 // 呼び出す側の関数名が必要
D=A
@SP
AM=M+1
A=A-1
M=D
// push LCL
@LCL
D=M
@SP
AM=M+1
A=A-1
M=D
// push ARG
@ARG
D=M
@SP
AM=M+1
A=A-1
M=D
// push THIS
@THIS
D=M
@SP
AM=M+1
A=A-1
M=D
// push THAT
@THAT
D=M
@SP
AM=M+1
A=A-1
M=D
// ARG = SP-5-nArgs
@SP
D=M
@5
D=D-A
@0
D=D-A
@ARG
M=D
// LCL = SP
@SP
D=M
@LCL
M=D
// goto f
@Sys.init
0;JMP
($ret.1)
(Main.fibonacci)
@LCL
A=M
A=A-1
@0
D=A
@ARG
A=D+M
D=M
@SP
AM=M+1
A=A-1
M=D
@2
D=A
@SP
AM=M+1
A=A-1
M=D
@SP
AM=M-1
D=M
A=A-1
D=M-D
@COMPARISON_TRUE1
D;JLT
D=0
@COMPARISON_END1
0;JMP
(COMPARISON_TRUE1)
D=-1
(COMPARISON_END1)
@SP
A=M-1
M=D
@SP
AM=M-1
D=M
@IF_TRUE
D;JNE
@IF_FALSE
0;JMP
(IF_TRUE)
@0
D=A
@ARG
A=D+M
D=M
@SP
AM=M+1
A=A-1
M=D
// return
// frame = LCL
// R13にLCLを退避
@LCL
D=M
@R13
M=D
// retAddr = *(frame-5)
// R14にretAddrを退避
@5
D=A
@R13
A=M-D // frame-5
D=M // *(frame-5)
@R14
M=D
// *ARG = pop()
@SP
A=M-1
D=M
@ARG
A=M
M=D
// SP = ARG+1
@ARG
D=M+1
@SP
M=D
// THAT = *(frame-1)
@R13
AM=M-1 // 316
D=M // Dに316番地の値が入る
@THAT
M=D
// THIS = *(frame-2)
@R13
AM=M-1
D=M
@THIS
M=D
// ARG = *(frame-3)
@R13
AM=M-1
D=M
@ARG
M=D
// LCL = *(frame-4)
@R13
AM=M-1
D=M
@LCL
M=D
// goto retAddr
@R14
A=M
0;JMP
(IF_FALSE)
@0
D=A
@ARG
A=D+M
D=M
@SP
AM=M+1
A=A-1
M=D
@2
D=A
@SP
AM=M+1
A=A-1
M=D
@SP
AM=M-1
D=M
A=A-1
M=M-D
// push returnAddress
@Main.fibonacci$ret.2 // 呼び出す側の関数名が必要
D=A
@SP
AM=M+1
A=A-1
M=D
// push LCL
@LCL
D=M
@SP
AM=M+1
A=A-1
M=D
// push ARG
@ARG
D=M
@SP
AM=M+1
A=A-1
M=D
// push THIS
@THIS
D=M
@SP
AM=M+1
A=A-1
M=D
// push THAT
@THAT
D=M
@SP
AM=M+1
A=A-1
M=D
// ARG = SP-5-nArgs
@SP
D=M
@5
D=D-A
@1
D=D-A
@ARG
M=D
// LCL = SP
@SP
D=M
@LCL
M=D
// goto f
@Main.fibonacci
0;JMP
(Main.fibonacci$ret.2)
@0
D=A
@ARG
A=D+M
D=M
@SP
AM=M+1
A=A-1
M=D
@1
D=A
@SP
AM=M+1
A=A-1
M=D
@SP
AM=M-1
D=M
A=A-1
M=M-D
// push returnAddress
@Main.fibonacci$ret.3 // 呼び出す側の関数名が必要
D=A
@SP
AM=M+1
A=A-1
M=D
// push LCL
@LCL
D=M
@SP
AM=M+1
A=A-1
M=D
// push ARG
@ARG
D=M
@SP
AM=M+1
A=A-1
M=D
// push THIS
@THIS
D=M
@SP
AM=M+1
A=A-1
M=D
// push THAT
@THAT
D=M
@SP
AM=M+1
A=A-1
M=D
// ARG = SP-5-nArgs
@SP
D=M
@5
D=D-A
@1
D=D-A
@ARG
M=D
// LCL = SP
@SP
D=M
@LCL
M=D
// goto f
@Main.fibonacci
0;JMP
(Main.fibonacci$ret.3)
@SP
AM=M-1
D=M
A=A-1
M=D+M
// return
// frame = LCL
// R13にLCLを退避
@LCL
D=M
@R13
M=D
// retAddr = *(frame-5)
// R14にretAddrを退避
@5
D=A
@R13
A=M-D // frame-5
D=M // *(frame-5)
@R14
M=D
// *ARG = pop()
@SP
A=M-1
D=M
@ARG
A=M
M=D
// SP = ARG+1
@ARG
D=M+1
@SP
M=D
// THAT = *(frame-1)
@R13
AM=M-1 // 316
D=M // Dに316番地の値が入る
@THAT
M=D
// THIS = *(frame-2)
@R13
AM=M-1
D=M
@THIS
M=D
// ARG = *(frame-3)
@R13
AM=M-1
D=M
@ARG
M=D
// LCL = *(frame-4)
@R13
AM=M-1
D=M
@LCL
M=D
// goto retAddr
@R14
A=M
0;JMP
(Sys.init)
@LCL
A=M
A=A-1
@4
D=A
@SP
AM=M+1
A=A-1
M=D
// push returnAddress
@Sys.init$ret.4 // 呼び出す側の関数名が必要
D=A
@SP
AM=M+1
A=A-1
M=D
// push LCL
@LCL
D=M
@SP
AM=M+1
A=A-1
M=D
// push ARG
@ARG
D=M
@SP
AM=M+1
A=A-1
M=D
// push THIS
@THIS
D=M
@SP
AM=M+1
A=A-1
M=D
// push THAT
@THAT
D=M
@SP
AM=M+1
A=A-1
M=D
// ARG = SP-5-nArgs
@SP
D=M
@5
D=D-A
@1
D=D-A
@ARG
M=D
// LCL = SP
@SP
D=M
@LCL
M=D
// goto f
@Main.fibonacci
0;JMP
(Sys.init$ret.4)
(WHILE)
@WHILE
0;JMP
(END)
@END
0;JMP
