# simple-compiler2

Simple Compiler 2
A compiler written in Python that translates a simple procedural language into a stack-based intermediate language (IL) and then into machine code. This version extends the basic compiler with procedures, while loops, and if conditions.
مترجم (Compiler) مكتوب بلغة Python يحوّل لغة إجرائية بسيطة إلى كود وسيط (IL) ثم إلى كود آلة. هذه النسخة تدعم الإجراءات وحلقات while والشرط if.
Features
Lexical analysis (Lexer)
Syntax analysis (recursive-descent Parser)
Symbol table
Error reporting
Procedure declarations and calls (void B() begin ... end; and B();)
while ... do loops
if ... then conditions
Arithmetic expressions
Intermediate code generation (file.il) and machine code output (file.obj)
Project Structure
File Purpose
main.py Entry point: opens the output files and runs the front end
lexer.py Splits the source code into tokens
parser.py Checks the grammar and drives code generation
symbol.py Symbol table (procedures and variables)
emitter.py Writes the IL and machine code to the output files
error.py Reports compilation errors
How It Works
Source (file.exp) → Lexer → Parser → Emitter → file.il (IL) + file.obj (machine code)
Code generation happens during parsing (syntax-directed translation). Expressions use stack operations (push / pop) with the temporary registers r1 and r2. Control flow is compiled to labels and branches (cmp, be, b, call, ret).
Example
Input (file.exp):
void B() begin
  while (Y) do
    Y = Y - 1;
  end;
void main() begin
  if (X-2) then
    B();
end.
Output (file.il):
B:
while:
push Y
pop r2
cmp r2,0
be endwhile
push Y
push 1
pop r1
pop r2
sub r2, r1
push r2
pop Y
b while
endwhile
ret
main:
push X
push 2
pop r1
pop r2
sub r2, r1
push r2
pop r2
cmp r2,0
be else
call B
else:
exit
How to Run
Write your source code in file.exp.
Run:
python main.py
The output files file.il and file.obj are generated in the project folder. Compilation errors, if any, are written to file.err.
Requirements
Python 3.x
Author
Madhawi — Qassim University, Computer Science
