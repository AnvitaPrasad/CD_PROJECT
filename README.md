# 🚀 Multi-Language Unified IR Compiler# Multi-Language Unified IR Compiler

## Compiler Design Project

**Compiler Design Project** - A unified Intermediate Representation (IR) compiler that accepts both **C** and **Python** code fragments in the same source file.

A compiler that accepts code written in **both Python and C** fragments in the same file (`.mix` extension) and executes them together. Built using **Flex (Lex)** and **Bison (Yacc)**.

---

---

## ✨ Features

## 🎯 Features

✅ **Multi-language support** - Mix C and Python syntax in one file  

✅ **All compiler phases** - Lexical, Syntax, Semantic, IR Generation, Execution  ### Supported Language Features:

✅ **Data types** - int, float, char, strings  - ✅ **Data Types**: `int`, `float`, `char`, strings

✅ **Arithmetic operations** - +, -, *, /, %  - ✅ **Operations**: `+`, `-`, `*`, `/`, `%` (arithmetic)

✅ **Relational operators** - ==, !=, <, <=, >, >=  - ✅ **Comparison**: `==`, `!=`, `<`, `<=`, `>`, `>=`

✅ **Control structures** - if, if-else, while loops  - ✅ **Conditional Statements**: `if`, `if-else`

✅ **String handling** - String literals and printing  - ✅ **Loops**: 

✅ **Character support** - Character literals    - C-style: `while`, `for`

✅ **Print statements** - Output variables and strings    - Python-style: `for in range()`

✅ **Symbol table** - Variable tracking and type checking  - ✅ **Function Calls**: `print()`, `range()`

✅ **Three-Address Code** - Intermediate representation  - ✅ **Comments**: C-style (`//`) and Python-style (`#`)

✅ **Uses Flex (lex)** - Lexical analysis  

✅ **Uses Bison (yacc)** - Syntax analysis  ### Compiler Phases Implemented:

1. **Lexical Analysis** (using Flex/Lex)

---2. **Syntax Analysis** (using Bison/Yacc)

3. **Semantic Analysis** (Symbol Table)

## 🛠️ Build & Run4. **Intermediate Representation (IR)** Generation

5. **Code Execution** (IR Interpreter)

### Build Steps

```bash---

# Step 1: Clean previous builds

make clean## 📋 Prerequisites



# Step 2: Build the compilerBefore building the compiler, ensure you have:

make

- **GCC** (GNU Compiler Collection)

# Step 3: Run on a test file- **Flex** (Fast Lexical Analyzer)

./compiler <filename.mix>- **Bison** (GNU Parser Generator)

```- **Make** utility



### Quick Test### Installation on macOS:

```bash

./compiler simple.mix              # Basic operations```bash

./compiler working.mix             # Complete features# Install Xcode Command Line Tools (includes gcc and make)

./compiler comprehensive_test.mix  # All featuresxcode-select --install

./compiler string_test.mix         # Strings & characters

```# Install Flex and Bison using Homebrew

brew install flex bison

---

# Add bison to PATH (if needed)

## 📝 What Worksecho 'export PATH="/opt/homebrew/opt/bison/bin:$PATH"' >> ~/.zshrc

source ~/.zshrc

### ✅ Supported Features```



**1. Data Types:**### Installation on Linux (Ubuntu/Debian):

- `int` - Integer numbers

- `float` - Decimal numbers  ```bash

- `char` - Single characters ('A', 'B', etc.)sudo apt update

- `string` - Text in quotes ("Hello", etc.)sudo apt install build-essential flex bison

```

**2. Operations:**

- Arithmetic: `+`, `-`, `*`, `/`, `%`---

- Relational: `==`, `!=`, `<`, `<=`, `>`, `>=`

## 🔨 Building the Compiler

**3. Variables:**

```cNavigate to the project directory and run:

int x = 10;        // C-style with type

y = 20;            // Python-style (auto type)```bash

```make

```

**4. Print:**

```pythonThis will:

print(x);          // Print variable1. Generate the lexer from `scanner.l`

print(100);        // Print number2. Generate the parser from `parser.y`

print("Hello");    // Print string3. Compile all source files

```4. Link them into the executable `compiler`



**5. Conditionals:**### Output:

```c```

if (x < y) {╔════════════════════════════════════════════════════════════╗

    print(1);║  Compilation successful!                                   ║

} else {║  Run: ./compiler <filename.mix>                            ║

    print(2);╚════════════════════════════════════════════════════════════╝

}```

```

---

**6. Loops:**

```c## 🚀 Running the Compiler

counter = 0;

while (counter < 5) {### Basic Usage:

    print(counter);

    counter = counter + 1;```bash

}./compiler <input_file.mix>

``````



**7. Strings & Characters:**### Examples:

```c

print("Hello World");```bash

ch = 'A';# Run test file 1

print(ch);  // Prints 65 (ASCII value)./compiler test1.mix

```

# Run test file 2

---./compiler test2.mix



## 🎯 Compiler Phases Implemented# Run test file 3

./compiler test3.mix

1. **Lexical Analysis** (Flex) → Tokenization```

2. **Syntax Analysis** (Bison) → Grammar checking

3. **Semantic Analysis** → Type & scope checking### Run all tests at once:

4. **IR Generation** → Three-address code

5. **Execution** → Interpret & run```bash

make test

---```



## 📁 Files---



| File | Purpose |## 📝 Example Code

|------|---------|

| `scanner.l` | Lexical analyzer (Flex) |### test1.mix - Basic Operations and Loops

| `parser.y` | Parser grammar (Bison) |

| `symtab.c/h` | Symbol table |```c

| `ir.c/h` | IR generation & execution |// C-style variable declarations

| `Makefile` | Build automation |int a = 10;

| `*.mix` | Test programs |int b = 20;

float c = 3.14;

---

// Python-style variable assignment

## 💡 Example Outputx = 5;

y = 15;

```

╔════════════════════════════════════════════════════════════╗// Operations

║   MULTI-LANGUAGE UNIFIED IR COMPILER (C + Python)         ║int sum = a + b;

╚════════════════════════════════════════════════════════════╝print(sum);



=== PHASE 1: LEXICAL ANALYSIS ===// Conditional

=== PHASE 2: SYNTAX ANALYSIS ===if (a < b) {

=== PHASE 3: INTERMEDIATE REPRESENTATION ===    print(1);

=== PHASE 4: CODE EXECUTION ===}



Output:// While loop (C-style)

----------------------------------------int counter = 0;

Hello Worldwhile (counter < 3) {

65    print(counter);

100    counter = counter + 1;

300}

----------------------------------------

// Python-style for loop

✓ Compilation and execution completed successfully!for i in range(5): 

```    print(i);

```

---

---

## 🎓 Project Highlights

## 📂 Project Structure

✅ Works with **arithmetic operations** (all basic math)  

✅ Works with **strings** (print text messages)  ```

✅ Works with **characters** (single letters)  cdgroupp/

✅ Works with **control flow** (if/else, while)  ├── scanner.l          # Flex lexical analyzer specification

✅ Implements **all compiler phases**  ├── parser.y           # Bison parser specification

✅ Uses **Flex** and **Bison** tools  ├── symtab.h          # Symbol table header

✅ Supports **mixed C & Python syntax**  ├── symtab.c          # Symbol table implementation

├── ir.h              # Intermediate representation header

---├── ir.c              # IR generation and execution

├── Makefile          # Build automation

**Authors:** Compiler Design Group | November 2025├── test1.mix         # Test file 1 - Basic features

├── test2.mix         # Test file 2 - Advanced features
├── test3.mix         # Test file 3 - Fibonacci & complex
└── README.md         # This file
```

---

## 🔍 Compiler Output Explanation

When you run the compiler, you'll see output organized in phases:

```
╔════════════════════════════════════════════════════════════╗
║   MULTI-LANGUAGE UNIFIED IR COMPILER (C + Python)         ║
║   Compiler Design Project                                 ║
╚════════════════════════════════════════════════════════════╝

=== PHASE 1: LEXICAL ANALYSIS ===
Scanning input file: test1.mix

=== PHASE 2: SYNTAX ANALYSIS ===
Parsing grammar rules...

=== LEXICAL & SYNTAX ANALYSIS: SUCCESS ===
=== SEMANTIC ANALYSIS: SUCCESS ===
=== IR GENERATION: SUCCESS ===

=== PHASE 3: INTERMEDIATE REPRESENTATION ===
Three-Address Code (IR):
----------------------------------------
DECL [a]
ASSIGN [a]
  CONST = 10
DECL [b]
ASSIGN [b]
  CONST = 20
...
----------------------------------------

=== PHASE 4: CODE EXECUTION ===
Output:
----------------------------------------
30
10
50
...
----------------------------------------

✓ Compilation and execution completed successfully!
```

---

## 🧹 Cleaning Build Files

To remove all generated files:

```bash
make clean
```

This removes:
- Object files (`.o`)
- Generated C files (`lex.yy.c`, `parser.tab.c`)
- Generated header files (`parser.tab.h`)
- The executable (`compiler`)

---

## 🎓 Educational Value

This project demonstrates:

1. **Lexical Analysis**: Tokenization of source code
2. **Syntax Analysis**: Context-free grammar parsing
3. **Semantic Analysis**: Type checking and symbol table management
4. **Intermediate Representation**: Three-address code generation
5. **Code Generation/Interpretation**: Executing the IR

---

## 🐛 Troubleshooting

### Error: `flex: command not found` or `bison: command not found`
- Install Flex and Bison (see Prerequisites section)

### Error: `cannot open file`
- Ensure the `.mix` file exists in the current directory
- Check file permissions

### Error: `undefined reference to 'yywrap'`
- This is handled by the `-lfl` flag in the Makefile
- Ensure you're using `make` to build

### Compilation errors
- Run `make clean` and then `make` again

---

## 📊 Sample Output

### For test1.mix:
```
Output:
----------------------------------------
30
10
50
1
200
0
1
2
0
1
2
3
4
-300
15.70
----------------------------------------
```

---

## 🎯 Project Objectives Achieved

✅ Multi-language support (C + Python)  
✅ Single file execution (.mix files)  
✅ All basic data types supported  
✅ All arithmetic operations  
✅ Conditional statements (if/else)  
✅ Loops (while, for, for-in-range)  
✅ Function calls (print, range)  
✅ Uses Flex (Lex) tool  
✅ Uses Bison (Yacc) tool  
✅ Implements all compiler phases  
✅ Working without errors  

---

## 👥 Credits

Compiler Design Project - Multi-Language Unified IR Compiler

Built with Flex and Bison for academic purposes.

---

## 📄 License

This project is created for educational purposes as part of a Compiler Design course.

---

**Happy Compiling! 🚀**
