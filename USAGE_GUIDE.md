# Multi-Language Unified IR Compiler - Usage Guide

## 📋 Overview
This is a **Compiler Design Project** that implements a unified Intermediate Representation (IR) compiler capable of processing both **C** and **Python** code fragments in the same source file (`.mix` files).

## 🔧 Tools Used
- **Flex (lex)** - Lexical analyzer generator
- **Bison (yacc)** - Parser generator
- **GCC** - C compiler

## 🏗️ Project Structure
```
cdgroupp/
├── scanner.l          # Flex lexical analyzer specification
├── parser.y           # Bison parser grammar
├── symtab.c/h        # Symbol table implementation
├── ir.c/h            # Intermediate representation & code generation
├── Makefile          # Build automation
├── *.mix             # Mixed C/Python source files
└── compiler          # Generated executable (after build)
```

## 🚀 How to Build and Run

### Step 1: Clean Previous Builds
```bash
make clean
```

### Step 2: Build the Compiler
```bash
make
```

This will:
1. Run Bison to generate parser (`parser.tab.c`, `parser.tab.h`)
2. Run Flex to generate lexer (`lex.yy.c`)
3. Compile all source files
4. Link to create the `compiler` executable

### Step 3: Run the Compiler
```bash
./compiler <filename.mix>
```

**Example:**
```bash
./compiler working.mix
./compiler simple.mix
```

## 📝 Supported Features

### Data Types
- `int` - Integer type
- `float` - Floating-point type
- Variables with implicit typing (Python-style)

### Operations
- **Arithmetic**: `+`, `-`, `*`, `/`, `%`
- **Relational**: `==`, `!=`, `<`, `<=`, `>`, `>=`
- **Logical**: `&&`, `||`, `!`

### Control Structures

#### If-Else Statements (C-style)
```c
if (condition) {
    statements;
}

if (condition) {
    statements;
} else {
    statements;
}
```

#### While Loops
```c
while (condition) {
    statements;
}
```

### Variable Declarations

#### C-style (explicit typing)
```c
int x = 10;
float pi = 3.14;
```

#### Python-style (implicit typing)
```python
x = 5;
y = 15;
```

### Print Statements
```python
print(variable);
print(expression);
```

⚠️ **Important**: All statements must end with semicolons (`;`)

## 📄 Example Code

### simple.mix
```c
// Simple test file
int a = 10;
int b = 20;
int sum = a + b;
x = 5;
y = 15;
result = x + y;
```

### working.mix
```c
// Working demo - Mixed C and Python code
int a = 10;
int b = 20;
float pi = 3.14;

x = 5;
y = 15;

sum = a + b;
diff = b - a;
prod = a * 2;

print(sum);
print(diff);
print(prod);

if (a < b) {
    print(1);
}

counter = 0;
while (counter < 3) {
    print(counter);
    counter = counter + 1;
}
```

## 🔄 Compiler Phases

The compiler implements all major phases:

### 1️⃣ **Lexical Analysis** (Scanner)
- Tokenizes the input source code
- Recognizes keywords, identifiers, operators, literals
- Implemented using **Flex**

### 2️⃣ **Syntax Analysis** (Parser)
- Checks grammatical structure
- Builds parse tree
- Implemented using **Bison**

### 3️⃣ **Semantic Analysis**
- Type checking
- Symbol table management
- Variable declaration validation

### 4️⃣ **Intermediate Representation (IR) Generation**
- Generates Three-Address Code (TAC)
- Platform-independent representation
- Shows operations in simplified form

### 5️⃣ **Code Execution** (Interpretation)
- Executes the IR code
- Produces output

## 📊 Sample Output

```
╔════════════════════════════════════════════════════════════╗
║   MULTI-LANGUAGE UNIFIED IR COMPILER (C + Python)         ║
║   Compiler Design Project                                 ║
╚════════════════════════════════════════════════════════════╝

=== PHASE 1: LEXICAL ANALYSIS ===
Scanning input file: working.mix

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
20
1
0
1
2
----------------------------------------

✓ Compilation and execution completed successfully!
```

## 🎯 Quick Commands Summary

```bash
# Clean build
make clean

# Build compiler
make

# Run on a file
./compiler filename.mix

# One-line build and run
make clean && make && ./compiler working.mix
```

## ⚠️ Important Notes

1. **All statements must end with semicolons** - even print statements
2. **Variable names** must start with a letter or underscore
3. **Mixed syntax** - You can use both C and Python style in the same file
4. **Implicit declarations** - Variables can be declared implicitly (Python-style) or explicitly (C-style)

## 🐛 Common Issues

**Problem**: `library 'fl' not found`  
**Solution**: The Makefile has been updated to use `-ll` instead of `-lfl` for macOS

**Problem**: Syntax errors  
**Solution**: Make sure all statements end with semicolons

## 📚 Files Included

- `simple.mix` - Basic variable declarations and operations
- `working.mix` - Complete example with all features
- `test1.mix`, `test2.mix`, `test3.mix` - Additional test files

## 🎓 Compiler Design Concepts Demonstrated

✅ Lexical Analysis with Flex  
✅ Syntax Analysis with Bison  
✅ Symbol Table Management  
✅ Semantic Analysis  
✅ Intermediate Representation (Three-Address Code)  
✅ Type Checking  
✅ Code Generation (IR)  
✅ Basic Code Execution/Interpretation  
✅ Multi-language Support  
✅ Scope Management  

---

**Project by**: Compiler Design Group  
**Date**: November 2025
