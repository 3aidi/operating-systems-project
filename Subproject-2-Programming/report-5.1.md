5.1 Interpreted vs Compiled Languages

A compiled language is translated by a compiler into machine code (an
executable file) before it runs. Errors are caught at compile time and
the resulting program usually runs faster. Examples: C and C++.

An interpreted language is read and executed line by line by an
interpreter at run time, without producing a separate executable file.
Examples: Python and Bash.

Java is a hybrid: javac compiles the source code into bytecode
(Main.class), and the Java Virtual Machine (JVM) then executes that
bytecode.

| Language | Type                  | Compiler / Runtime | Version  | Commands                         |
|----------|-----------------------|--------------------|----------|----------------------------------|
| Python   | Interpreted           | python3            | 3.12.3   | python3 main.py                  |
| C        | Compiled              | gcc                | 13.3.0   | gcc main.c -o main && ./main     |
| C++      | Compiled              | g++                | 13.3.0   | g++ main.cpp -o main && ./main   |
| Java     | Compiled to bytecode  | javac + JVM (java) | 21.0.13  | javac Main.java && java Main     |
| Bash     | Interpreted           | bash               | 5.2.21   | bash script.sh                   |
