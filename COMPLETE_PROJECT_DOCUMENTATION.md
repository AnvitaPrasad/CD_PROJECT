# 📘 COMPLETE COMPILER DESIGN PROJECT DOCUMENTATION
## Multi-Language Unified Intermediate Representation (IR) Compiler

**Project Date:** November 2025  
**Course:** Compiler Design  
**Language Support:** C and Python (Mixed in same file)

---

## 📋 TABLE OF CONTENTS

1. [Project Overview](#project-overview)
2. [Project Scope](#project-scope)
3. [What's Allowed & What's Not](#whats-allowed--whats-not)
4. [Technical Architecture](#technical-architecture)
5. [Compiler Phases Implementation](#compiler-phases-implementation)
6. [Tools & Technologies](#tools--technologies)
7. [Syntax Support](#syntax-support)
8. [Limitations & Constraints](#limitations--constraints)
9. [Challenges Faced & Solutions](#challenges-faced--solutions)
10. [Design Decisions & Rationale](#design-decisions--rationale)
11. [How to Build & Run](#how-to-build--run)
12. [Test Files & Examples](#test-files--examples)
13. [Project Files Structure](#project-files-structure)

---

## 1. PROJECT OVERVIEW

### 1.1 What is This Project?

This is a **multi-language unified intermediate representation (IR) compiler** that can process source code written in **both C and Python** syntax within the **same source file**. The compiler performs all major compilation phases and generates an intermediate representation (Three-Address Code) which is then interpreted and executed.

### 1.2 Why This Project?

**Primary Goals:**
1. **Demonstrate compiler design principles** - Implement all phases of compilation
2. **Multi-language support** - Show how different syntax styles can be unified
3. **Educational purpose** - Understand lexical analysis, parsing, semantic analysis, IR generation
4. **Tool usage** - Learn industry-standard tools (Flex/Lex and Bison/Yacc)

**Key Innovation:**
Unlike traditional compilers that support only one language, this compiler can parse and execute **mixed C and Python code in the same file**, converting both to a common intermediate representation.

---

## 2. PROJECT SCOPE

### 2.1 What the Compiler Does

✅ **Accepts:** `.mix` files containing mixed C and Python code  
✅ **Processes:** Performs lexical analysis, syntax analysis, semantic analysis  
✅ **Generates:** Three-Address Code (TAC) intermediate representation  
✅ **Executes:** Interprets the IR and produces output  
✅ **Supports:** Both C-style and Python-style syntax for most constructs  

### 2.2 Supported Features

#### Data Types
- `int` - Integer numbers
- `float` - Floating-point numbers
- `char` - Single characters (stored as ASCII values)
- `string` - String literals (for printing only)

#### Operations
- **Arithmetic:** `+`, `-`, `*`, `/`, `%`
- **Relational:** `==`, `!=`, `<`, `<=`, `>`, `>=`
- **Assignment:** `=`

#### Control Structures
- **If statements** (C-style and Python-style)
- **If-else statements** (C-style only)
- **While loops** (C-style and Python-style)
- **For loops** (C-style and Python-style with `range()`)

#### I/O Operations
- **Print:** `print(variable)`, `print(number)`, `print("string")`

#### Other Features
- Variable declarations (explicit and implicit)
- Complex expressions with parentheses
- Nested control structures
- Symbol table management
- Type checking

---

## 3. WHAT'S ALLOWED & WHAT'S NOT

### 3.1 ✅ ALLOWED FEATURES

#### Variable Declarations

**C-Style (Explicit Type):**
```c
int x = 10;
float pi = 3.14;
char ch = 'A';
```

**Python-Style (Implicit Type):**
```python
x = 10;
y = 20;
name = "Hello";
```

**WHY:** Demonstrates both static typing (C) and dynamic typing (Python) approaches.

#### Conditional Statements

**C-Style:**
```c
if (x < y) {
    print(1);
}

if (x > y) {
    print(2);
} else {
    print(3);
}
```

**Python-Style:**
```python
if x < y: {
    print(1);
}
```

**WHY:** Shows how different syntax styles can map to the same IR.

#### Loops

**C-Style While:**
```c
while (i < 5) {
    print(i);
    i = i + 1;
}
```

**Python-Style While:**
```python
while i < 5: {
    print(i);
    i = i + 1;
}
```

**C-Style For:**
```c
for (i = 0; i < 10; i = i + 1) {
    print(i);
}
```

**Python-Style For with Range:**
```python
for i in range(10): {
    print(i);
}
```

**WHY:** Demonstrates loop translation to IR (for loops are converted to while loops in IR).

#### Arithmetic & Expressions

```c
sum = a + b;
product = (a + b) * (c - d);
result = ((x + 10) * y) / 2;
```

**WHY:** Shows expression parsing and evaluation in IR.

#### String & Character Handling

```c
print("Hello World");
ch = 'A';  // Stored as ASCII 65
print(ch);
```

**WHY:** Demonstrates literal handling and ASCII conversion.

---

### 3.2 ❌ NOT ALLOWED / LIMITATIONS

#### 1. Arrays
```c
int arr[10];  // NOT SUPPORTED
```
**REASON:** Array implementation requires complex memory management and pointer arithmetic in IR, which is beyond the scope of this basic compiler.

#### 2. Pointers
```c
int *ptr;  // NOT SUPPORTED
```
**REASON:** Pointer operations require memory addressing which is not implemented in our simple IR interpreter.

#### 3. Functions (Definitions & Calls)
```c
int add(int a, int b) {  // NOT SUPPORTED
    return a + b;
}
```
**REASON:** Function calls require stack management, parameter passing, and return value handling - complex features not in current scope.

#### 4. Logical Operators
```c
if (x > 5 && y < 10) {  // NOT SUPPORTED
    print(1);
}
```
**REASON:** `&&`, `||`, `!` operators are tokenized but not implemented in the grammar due to complexity in boolean expression evaluation.

#### 5. Python-Style If-Else
```python
if x > y: {
    print(1);
} else: {  // NOT SUPPORTED for Python-style
    print(2);
}
```
**REASON:** The grammar conflict between Python-style colon syntax and C-style else blocks. Only C-style if-else is supported.

#### 6. Increment/Decrement Operators
```c
i++;  // NOT SUPPORTED
++i;  // NOT SUPPORTED
```
**REASON:** These are syntactic sugar. We require explicit `i = i + 1` for clarity in IR generation.

#### 7. Multiple Variable Declarations in One Line
```c
int a = 10, b = 20, c = 30;  // NOT SUPPORTED
```
**REASON:** Simplifies parser grammar. Each declaration must be on separate line.

#### 8. String Variables
```c
string name = "Hello";  // NOT SUPPORTED
name = "World";  // NOT SUPPORTED
```
**REASON:** Strings are supported only as literals in print statements. String variable storage requires dynamic memory management.

#### 9. Type Casting
```c
float x = (float)10;  // NOT SUPPORTED
```
**REASON:** Implicit type handling is done in IR evaluation. Explicit casting not implemented.

#### 10. Break/Continue in Loops
```c
while (1) {
    if (x > 10) break;  // NOT SUPPORTED
}
```
**REASON:** Control flow modification requires complex IR jump instructions not in current implementation.

---

## 4. TECHNICAL ARCHITECTURE

### 4.1 Compiler Pipeline

```
┌─────────────┐
│ Source File │  (.mix file with C and Python code)
│  (*.mix)    │
└──────┬──────┘
       │
       ▼
┌─────────────────────┐
│ PHASE 1:            │  Tool: Flex (scanner.l)
│ LEXICAL ANALYSIS    │  → Tokenization
│ (Scanner/Lexer)     │  → Recognizes keywords, identifiers, operators
└──────┬──────────────┘
       │ (Token Stream)
       ▼
┌─────────────────────┐
│ PHASE 2:            │  Tool: Bison (parser.y)
│ SYNTAX ANALYSIS     │  → Grammar checking
│ (Parser)            │  → Builds parse tree
└──────┬──────────────┘
       │ (Parse Tree)
       ▼
┌─────────────────────┐
│ PHASE 3:            │  Files: symtab.c/h
│ SEMANTIC ANALYSIS   │  → Symbol table management
│                     │  → Type checking
└──────┬──────────────┘
       │ (Validated AST)
       ▼
┌─────────────────────┐
│ PHASE 4:            │  Files: ir.c/h
│ IR GENERATION       │  → Three-Address Code (TAC)
│                     │  → Platform-independent representation
└──────┬──────────────┘
       │ (IR Code)
       ▼
┌─────────────────────┐
│ PHASE 5:            │  Files: ir.c (execute_ir function)
│ CODE EXECUTION      │  → Interpret IR
│ (Interpreter)       │  → Produce output
└──────┬──────────────┘
       │
       ▼
┌─────────────┐
│   OUTPUT    │  Results printed to console
└─────────────┘
```

### 4.2 Why This Architecture?

**Separation of Concerns:**
- Each phase has a distinct responsibility
- Easier to debug and modify
- Follows standard compiler design

**Intermediate Representation Benefits:**
- Platform-independent
- Easier optimization opportunities
- Can support multiple source languages (C and Python in our case)
- Simplifies back-end implementation

---

## 5. COMPILER PHASES IMPLEMENTATION

### 5.1 PHASE 1: Lexical Analysis (Scanner)

**File:** `scanner.l`  
**Tool:** Flex (Fast Lexical Analyzer Generator)  
**Purpose:** Convert source code into tokens

**What It Does:**
```
Input:  int x = 10;
Output: INT IDENTIFIER(x) ASSIGN INT_LITERAL(10) SEMICOLON
```

**Token Categories:**
1. **Keywords:** `int`, `float`, `char`, `if`, `else`, `while`, `for`, `print`, `range`, `in`
2. **Identifiers:** Variable names (e.g., `myVar`, `count123`)
3. **Literals:** 
   - Integer: `123`, `456`
   - Float: `3.14`, `2.718`
   - String: `"Hello"`, `"World"`
   - Character: `'A'`, `'Z'`
4. **Operators:** `+`, `-`, `*`, `/`, `%`, `=`, `==`, `!=`, `<`, `<=`, `>`, `>=`
5. **Delimiters:** `(`, `)`, `{`, `}`, `[`, `]`, `,`, `;`, `:`
6. **Comments:** `//` (C-style), `#` (Python-style)

**Why Flex?**
- Industry-standard tool
- Generates efficient C code
- Regular expression-based pattern matching
- Handles complex tokenization rules automatically

**Design Decision - Comment Support:**
We support BOTH `//` (C++) and `#` (Python) comment styles because:
- Allows natural commenting in both language styles
- Users can comment code in their preferred syntax
- Minimal implementation cost (just two regex patterns)

---

### 5.2 PHASE 2: Syntax Analysis (Parser)

**File:** `parser.y`  
**Tool:** Bison (GNU Parser Generator, compatible with Yacc)  
**Purpose:** Check grammatical structure and build parse tree

**What It Does:**
```
Input Tokens: INT IDENTIFIER ASSIGN INT_LITERAL SEMICOLON
Check: Does this match grammar rule "declaration"?
Output: Valid parse tree / Syntax error with line number
```

**Grammar Structure:**

```
program → statement_list

statement_list → statement
               | statement_list statement
               | ε (empty)

statement → c_style_statement
          | python_style_statement

c_style_statement → declaration SEMICOLON
                  | assignment SEMICOLON
                  | if_statement
                  | while_statement
                  | for_statement
                  | print_statement SEMICOLON

python_style_statement → assignment SEMICOLON
                       | print_statement SEMICOLON
                       | if_statement (with colon)
                       | while_statement (with colon)
                       | for_statement (with range)
```

**Why Bison/Yacc?**
- Standard parser generator for C
- LALR(1) parsing algorithm (efficient)
- Integrates seamlessly with Flex
- Handles operator precedence automatically
- Provides detailed error reporting

**Design Decision - Semicolons Required:**
```python
x = 10;  # Semicolon REQUIRED even in Python-style
```

**WHY:**
- Simplifies grammar significantly
- Avoids ambiguity in statement termination
- Python-style indentation-based parsing is extremely complex
- Our focus is on multi-language syntax support, not exact Python semantics
- Statement termination must be explicit for reliable parsing

**Design Decision - Braces After Python Colons:**
```python
if x < y: {  # Braces still required
    print(1);
}
```

**WHY:**
- Python's indentation-based blocks require complex lexer state management
- Bison works best with explicit delimiters
- Allows us to reuse C-style statement block parsing
- Simplifies nested structure handling
- Trade-off: Not pure Python syntax, but supports Python-style conditionals

---

### 5.3 PHASE 3: Semantic Analysis

**Files:** `symtab.c`, `symtab.h`  
**Purpose:** Symbol table management and type checking

**Symbol Table Structure:**
```c
typedef struct Symbol {
    char *name;          // Variable name
    char *type;          // "int", "float", "char"
    int int_value;       // Value if integer
    float float_value;   // Value if float
    int scope;           // Scope level (0 = global)
    struct Symbol *next; // Linked list
} Symbol;
```

**What It Does:**

1. **Variable Declaration Tracking:**
   ```c
   int x = 10;  // Insert 'x' into symbol table
   y = x + 5;   // Check: Is 'x' declared? Yes ✓
   z = w + 1;   // Check: Is 'w' declared? No ✗ Error!
   ```

2. **Type Management:**
   - C-style: Explicit type from declaration
   - Python-style: Implicit type (defaults to `int`)

3. **Duplicate Declaration Check:**
   ```c
   int x = 10;
   int x = 20;  // Error: 'x' already declared
   ```

4. **Scope Management:**
   - Currently single global scope
   - Framework supports multiple scopes (future enhancement)

**Why Symbol Table?**
- Essential for semantic analysis
- Prevents use of undeclared variables
- Tracks variable types for type checking
- Foundation for scope management

**Design Decision - Implicit Declaration for Python-style:**
```python
x = 10;  // Automatically creates 'x' as int in symbol table
```

**WHY:**
- Mimics Python's dynamic typing
- Allows Python-style variables without explicit type
- Default to `int` type (simplest, covers most cases)
- User can override with explicit C-style declaration if needed

---

### 5.4 PHASE 4: IR Generation

**Files:** `ir.c`, `ir.h`  
**Purpose:** Generate Three-Address Code (TAC)

**IR Node Structure:**
```c
typedef struct IR_Code {
    IR_Type type;              // Operation type
    char *name;                // Variable name
    struct IR_Code *left;      // Left operand
    struct IR_Code *right;     // Right operand
    int int_value;             // Integer value
    float float_value;         // Float value
    char *string_value;        // String literal
    char char_value;           // Character value
    struct IR_Code *next;      // Next instruction
} IR_Code;
```

**IR Operation Types:**
```c
IR_DECL      // Variable declaration
IR_ASSIGN    // Assignment
IR_ADD       // Addition
IR_SUB       // Subtraction
IR_MUL       // Multiplication
IR_DIV       // Division
IR_MOD       // Modulus
IR_EQ        // Equal comparison
IR_NE        // Not equal
IR_LT        // Less than
IR_LE        // Less or equal
IR_GT        // Greater than
IR_GE        // Greater or equal
IR_IF        // If statement
IR_ELSE      // Else clause
IR_WHILE     // While loop
IR_FOR       // For loop (converted to while)
IR_PRINT     // Print expression
IR_PRINT_STR // Print string
IR_CONSTANT  // Constant value
IR_VAR       // Variable reference
```

**Example Translation:**

**Source Code:**
```c
int x = 10;
int y = 20;
sum = x + y;
print(sum);
```

**Generated IR:**
```
DECL [x]
ASSIGN [x]
  CONST = 10
DECL [y]
ASSIGN [y]
  CONST = 20
ASSIGN [sum]
  ADD
    VAR [x]
    VAR [y]
PRINT
  VAR [sum]
```

**Why Three-Address Code?**

1. **Simplicity:** Each instruction has at most one operator
2. **Platform Independence:** Not tied to specific CPU architecture
3. **Optimization Ready:** Easy to apply optimizations
4. **Debugging:** Human-readable intermediate form
5. **Multiple Frontends:** Both C and Python convert to same IR

**Design Decision - For Loops to While Loops:**

**Python-style:**
```python
for i in range(5): {
    print(i);
}
```

**Converts to IR equivalent of:**
```c
i = 0;
while (i < 5) {
    print(i);
    i = i + 1;
}
```

**WHY:**
- Simplifies IR (only need WHILE, not separate FOR)
- All loops use same execution mechanism
- Easier to implement and maintain
- Standard compiler technique (loop normalization)

---

### 5.5 PHASE 5: Code Execution (Interpretation)

**Files:** `ir.c` (execute_ir and evaluate_expression functions)  
**Purpose:** Execute the IR code and produce output

**How It Works:**

1. **Traverse IR linked list**
2. **For each IR instruction:**
   - If ASSIGN: Evaluate right side, update symbol table
   - If PRINT: Evaluate expression, output result
   - If IF: Evaluate condition, execute body if true
   - If WHILE: Loop while condition is true
   - If arithmetic: Recursively evaluate operands

**Expression Evaluation (Recursive):**
```c
float evaluate_expression(IR_Code *expr) {
    if (expr->type == IR_CONSTANT)
        return expr->int_value or expr->float_value;
    
    if (expr->type == IR_VAR)
        return lookup_symbol(expr->name)->value;
    
    if (expr->type == IR_ADD)
        return evaluate_expression(expr->left) + 
               evaluate_expression(expr->right);
    
    // ... similar for other operators
}
```

**Why Interpretation Instead of Code Generation?**

**Pros of Interpretation:**
- Simpler to implement
- Immediate execution (no assembly code generation needed)
- Platform-independent
- Good for educational purposes
- Easier debugging

**Cons (Why Not Full Compilation):**
- Slower execution than compiled code
- No machine code optimization
- Not suitable for production use

**For this project:** Interpretation is perfect because:
- Focus is on compiler phases, not backend optimization
- Demonstrates all major compilation concepts
- Keeps implementation manageable
- Allows immediate feedback

---

## 6. TOOLS & TECHNOLOGIES

### 6.1 Flex (Lexical Analyzer Generator)

**Version:** Any modern Flex version  
**Purpose:** Generate lexical analyzer from `scanner.l`  
**Language:** Generates C code

**Why Flex?**
- Industry standard for lexical analysis
- Efficient DFA-based pattern matching
- Well-documented and widely used
- Integrates perfectly with Bison
- Supports complex regex patterns

**Installation:**
```bash
# macOS
brew install flex

# Linux (Ubuntu/Debian)
sudo apt-get install flex

# Linux (Fedora/RHEL)
sudo yum install flex
```

### 6.2 Bison (Parser Generator)

**Version:** GNU Bison 3.x or higher  
**Purpose:** Generate parser from `parser.y`  
**Language:** Generates C code  
**Compatibility:** Yacc-compatible

**Why Bison?**
- GNU's implementation of Yacc
- More features than original Yacc
- Excellent error reporting
- LALR(1) parsing (efficient)
- Free and open source

**Installation:**
```bash
# macOS
brew install bison

# Linux (Ubuntu/Debian)
sudo apt-get install bison

# Linux (Fedora/RHEL)
sudo yum install bison
```

### 6.3 GCC (GNU Compiler Collection)

**Purpose:** Compile generated C code  
**Language:** C

**Why GCC?**
- Free and widely available
- Excellent optimization
- Good error messages
- Cross-platform

**Installation:**
```bash
# macOS (via Xcode Command Line Tools)
xcode-select --install

# Linux (Ubuntu/Debian)
sudo apt-get install build-essential

# Linux (Fedora/RHEL)
sudo yum groupinstall "Development Tools"
```

### 6.4 Make

**Purpose:** Build automation  
**File:** `Makefile`

**Why Make?**
- Automates multi-step build process
- Only rebuilds changed files (efficient)
- Standard tool for C projects
- Simple, declarative syntax

---

## 7. SYNTAX SUPPORT

### 7.1 Complete Syntax Reference

#### Variables

| Feature | C-Style | Python-Style | Status |
|---------|---------|--------------|--------|
| Integer declaration | `int x = 10;` | `x = 10;` | ✅ Both |
| Float declaration | `float pi = 3.14;` | `pi = 3.14;` | ✅ Both |
| Character | `char ch = 'A';` | `ch = 'A';` | ✅ Both |
| Assignment | `x = value;` | `x = value;` | ✅ Both |

#### Arithmetic Operations

| Operator | Example | Description | Status |
|----------|---------|-------------|--------|
| `+` | `a + b` | Addition | ✅ Works |
| `-` | `a - b` | Subtraction | ✅ Works |
| `*` | `a * b` | Multiplication | ✅ Works |
| `/` | `a / b` | Division | ✅ Works |
| `%` | `a % b` | Modulus | ✅ Works |

#### Relational Operators

| Operator | Example | Description | Status |
|----------|---------|-------------|--------|
| `==` | `a == b` | Equal to | ✅ Works |
| `!=` | `a != b` | Not equal | ✅ Works |
| `<` | `a < b` | Less than | ✅ Works |
| `<=` | `a <= b` | Less or equal | ✅ Works |
| `>` | `a > b` | Greater than | ✅ Works |
| `>=` | `a >= b` | Greater or equal | ✅ Works |

#### Control Structures

| Structure | C-Style | Python-Style | Status |
|-----------|---------|--------------|--------|
| If | `if (cond) { }` | `if cond: { }` | ✅ Both |
| If-else | `if () {} else {}` | ❌ | ✅ C-only |
| While | `while (cond) { }` | `while cond: { }` | ✅ Both |
| For | `for (i=0; i<n; i++) {}` | ❌ | ✅ C-only |
| For-range | ❌ | `for i in range(n): {}` | ✅ Python |

#### I/O Operations

| Operation | Syntax | Example | Status |
|-----------|--------|---------|--------|
| Print number | `print(expr);` | `print(42);` | ✅ Works |
| Print variable | `print(var);` | `print(x);` | ✅ Works |
| Print string | `print("text");` | `print("Hello");` | ✅ Works |

---

## 8. LIMITATIONS & CONSTRAINTS

### 8.1 Technical Limitations

#### 1. Memory Management
**What:** No dynamic memory allocation for variables  
**Impact:** Cannot create variables at runtime  
**Reason:** Simple symbol table with fixed entries  
**Workaround:** Declare all variables upfront

#### 2. Type System
**What:** Limited type checking (int/float only meaningful distinction)  
**Impact:** Implicit type conversions may occur  
**Reason:** Focus on syntax support, not robust type system  
**Workaround:** Use explicit C-style declarations for type control

#### 3. Scope Management
**What:** Single global scope only  
**Impact:** All variables are global, no local variables  
**Reason:** Symbol table doesn't track scope blocks  
**Workaround:** Use unique variable names

#### 4. Error Recovery
**What:** Parser stops at first syntax error  
**Impact:** Must fix errors one at a time  
**Reason:** Bison default behavior, error recovery not implemented  
**Workaround:** Careful syntax checking before running

#### 5. Floating Point Precision
**What:** Float stored as C `float` (32-bit)  
**Impact:** Limited precision (~7 decimal digits)  
**Reason:** Using C's native float type  
**Workaround:** Aware of precision limitations

#### 6. String Handling
**What:** Strings only as literals in print statements  
**Impact:** Cannot store or manipulate strings in variables  
**Reason:** Would require dynamic string memory management  
**Workaround:** Use strings only for output messages

### 8.2 Design Limitations

#### 1. Python Syntax Not Complete
**What:** Not full Python compatibility  
**Impact:** Some Python code won't work  
**Examples:**
- No list comprehensions
- No dictionaries
- No classes
- No lambda functions
- No tuple unpacking

**Why:** This is not a Python compiler, it's a multi-language compiler with Python-style syntax support for basic constructs.

#### 2. C Syntax Not Complete
**What:** Not full C compatibility  
**Impact:** Some C code won't work  
**Examples:**
- No structs
- No enums
- No unions
- No preprocessor directives
- No header files

**Why:** This is an educational compiler focusing on core concepts, not a production C compiler.

#### 3. Optimization
**What:** No code optimization  
**Impact:** IR code may be inefficient  
**Reason:** Focus is on correctness, not performance  
**Example:**
```c
x = 2 + 3;  // Generates ADD operation, not optimized to constant 5
```

---

## 9. CHALLENGES FACED & SOLUTIONS

### 9.1 Challenge: For Loop Variable Declaration

**Problem:**
```python
for i in range(5): {
    print(i);
}
// Error: Variable 'i' not declared
```

**Why It Happened:**
- Parser checks variable existence during parsing
- `for` loop variable `i` is used in statement_list BEFORE for_statement action runs
- Symbol table insertion happened too late

**Solution:**
Used **mid-rule action** in Bison grammar:
```yacc
FOR IDENTIFIER { insert_symbol($2, "int", 0, 0.0); } IN RANGE ...
```

**Why This Works:**
- Mid-rule action executes BEFORE parsing statement_list
- Variable is in symbol table when statement_list references it
- Bison supports this pattern for exactly this type of problem

**Learning:** Semantic actions timing is crucial in parser design.

---

### 9.2 Challenge: Python-Style Statement Termination

**Problem:**
How to know when a Python-style statement block ends without indentation?

**Original Idea:**
```python
if x < y:
    print(1)
    print(2)
```

**Why It Failed:**
- Indentation-based parsing requires lexer state management
- Lexer would need to track indentation levels
- Generate INDENT/DEDENT tokens
- Extremely complex for mixed C/Python

**Solution:**
Require braces even with colon:
```python
if x < y: {
    print(1);
    print(2);
}
```

**Rationale:**
- Explicit delimiters work with standard Bison parsing
- Allows reuse of C-style block parsing
- Keeps lexer simple (stateless)
- Trade-off: Not pure Python syntax, but supports Python conditionals
- Users get Python-style `if x < y:` without parentheses

**Learning:** Sometimes practical solutions require syntax compromises.

---

### 9.3 Challenge: Semicolon Requirements

**Problem:**
Python doesn't use semicolons. Should we require them?

**Debate:**
```python
# Option 1: No semicolons (pure Python)
x = 10
y = 20

# Option 2: Require semicolons (our choice)
x = 10;
y = 20;
```

**Why We Require Semicolons:**

1. **Parser Simplicity:**
   - Clear statement termination
   - No ambiguity in grammar
   - Prevents reduce/reduce conflicts

2. **Mixed Syntax:**
   - C requires semicolons
   - Consistency across both styles
   - Less confusing for users

3. **Newline Complexity:**
   - Newlines as terminators require lookahead
   - Must handle line continuations (`\`)
   - Must distinguish significant vs non-significant newlines

**Decision:** Require semicolons for ALL statements, even Python-style.

**Learning:** Consistency and simplicity sometimes trump language purity.

---

### 9.4 Challenge: Type Handling in IR

**Problem:**
C has static types, Python has dynamic types. How to handle in IR?

**Source:**
```c
int x = 10;      // C-style: explicit int
y = 10.5;        // Python-style: what type?
```

**Solution:**
1. **Symbol Table Stores Type:**
   - C-style: Use declared type
   - Python-style: Default to `int`, but store actual value type

2. **IR Stores Both int and float:**
   ```c
   IR_Code has both:
   - int int_value
   - float float_value
   ```

3. **Runtime Evaluation:**
   - Check which field is non-zero
   - Use appropriate value

**Why This Works:**
- Simple implementation
- Handles both static and dynamic typing
- No complex type inference needed

**Limitation:**
- Not true dynamic typing (type set at assignment)
- Once `int`, always treated as `int` in symbol table

**Learning:** Hybrid approach can bridge different type systems.

---

### 9.5 Challenge: macOS Linker Library

**Problem:**
```
ld: library 'fl' not found
```

**Why:**
- Generated code uses `-lfl` flag
- macOS uses `-ll` for lex library instead

**Solution:**
Updated Makefile:
```makefile
# Changed from:
LIBS = -lfl -lm

# To:
LIBS = -ll -lm
```

**Why This Matters:**
- Different systems have different library naming
- Must test on target platform
- Makefile must be platform-aware

**Learning:** Cross-platform compatibility requires testing and adaptation.

---

### 9.6 Challenge: Print Statement Syntax

**Problem:**
Should `print` be a statement or function call?

**Options:**
```python
# Option 1: Statement (Python 2)
print "Hello"

# Option 2: Function (Python 3)
print("Hello")

# Option 3: Both?
```

**Decision:** Function-style `print(expr)` only

**Reasons:**
1. **Consistency:** Both C and Python use `print()`
2. **Grammar Simplicity:** Easier to parse as function
3. **Parentheses Required:** Reduces ambiguity
4. **Modern Python:** Aligns with Python 3

**Implementation:**
```yacc
print_statement:
    PRINT LPAREN expression RPAREN
```

**Learning:** Choose syntax that simplifies parsing while meeting user expectations.

---

## 10. DESIGN DECISIONS & RATIONALE

### 10.1 Why Interpretation Instead of Compilation?

**Decision:** Execute IR directly instead of generating assembly/machine code

**Rationale:**

**Educational Value:**
- Focus on frontend (lexing, parsing, semantic analysis)
- Backend complexity would overshadow learning objectives
- Students understand compilation phases better

**Simplicity:**
- No target architecture dependencies
- No assembly code generation complexity
- No linking phase needed

**Immediate Feedback:**
- Run code immediately after parsing
- Easier debugging of IR generation
- Better for interactive development

**Platform Independence:**
- Same IR runs on any platform
- No architecture-specific code
- Portable across systems

**Trade-off:**
- Performance: Slower than compiled code
- Acceptable: This is educational, not production

---

### 10.2 Why Three-Address Code?

**Decision:** Use TAC as intermediate representation

**Alternatives Considered:**
1. **Abstract Syntax Tree (AST):** Too high-level, hard to execute
2. **Stack-based IR:** Complex stack management
3. **SSA (Static Single Assignment):** Overkill for this project
4. **Direct execution from parse tree:** No optimization opportunity

**Why TAC:**

**Simplicity:**
```
x = a + b * c;

Becomes:
t1 = b * c
t2 = a + t1
x = t2
```
- One operator per instruction
- Easy to understand and debug
- Clear data flow

**Standard:**
- Used in many compilers (GCC, LLVM uses similar)
- Well-documented
- Students will see it in textbooks

**Optimization-Friendly:**
- Easy to apply optimizations later
- Common subexpression elimination
- Dead code elimination
- Constant folding

**Implementation:**
- Straightforward in C (linked list of structs)
- Recursive traversal for execution
- Natural mapping from parse tree

---

### 10.3 Why Linked List for IR?

**Decision:** IR nodes in singly-linked list

**Code:**
```c
struct IR_Code {
    // ... fields ...
    struct IR_Code *next;  // Link to next instruction
};
```

**Rationale:**

**Sequential Execution:**
- Instructions execute in order
- Natural for imperative programming
- Matches source code flow

**Simple Traversal:**
```c
IR_Code *current = ir_head;
while (current) {
    execute(current);
    current = current->next;
}
```

**Easy Insertion:**
- Append new instructions easily
- Concatenate instruction sequences
- Build IR incrementally during parsing

**Memory Efficiency:**
- Only allocate what's needed
- No pre-allocated array size
- Dynamic growth

**Alternative (Array):**
- Would need to know size upfront
- Resizing complexity
- Less flexible for our use case

---

### 10.4 Why Symbol Table as Hash Table?

**Decision:** Actually NOT hash table - simple linked list

**Current Implementation:**
```c
Symbol *symbol_table = NULL;  // Linked list head
```

**Why Linked List (Not Hash):**

**Simplicity:**
- Easy to implement
- Easy to debug
- Sufficient for small programs

**Small Scale:**
- Educational programs typically < 100 variables
- Linear search O(n) acceptable
- No performance issues in practice

**Sequential Access:**
- Often need to traverse all symbols (for debugging)
- Linked list is natural for this

**Future Enhancement:**
- Could add hash table later
- Current design doesn't prevent it
- Start simple, optimize if needed

**Trade-off:**
- Performance: O(n) lookup vs O(1) with hash
- Acceptable: n is small, code clarity more important

---

### 10.5 Why Mixed Syntax Support?

**Decision:** Support both C and Python in same file

**Rationale:**

**Educational:**
- Shows how different languages can share IR
- Demonstrates frontend vs backend separation
- Teaches language design principles

**Practical:**
- Users can choose style they prefer
- Gradual learning (start with Python-style, add C types later)
- Flexibility in coding style

**Technical Demonstration:**
- Proves IR is language-agnostic
- Shows parser can handle multiple grammars
- Illustrates frontend design choices

**Innovation:**
- Unique feature for educational compiler
- Interesting project demonstration
- Real-world compilers often support language extensions

**Challenge:**
- Requires careful grammar design
- Must avoid syntax conflicts
- More complex than single-language

**Conclusion:** Educational value and uniqueness outweigh complexity.

---

## 11. HOW TO BUILD & RUN

### 11.1 Prerequisites

**Required Software:**
```bash
# Check if installed:
flex --version      # Should show Flex version
bison --version     # Should show Bison version
gcc --version       # Should show GCC version
make --version      # Should show GNU Make version
```

**If not installed:**
```bash
# macOS
brew install flex bison gcc make

# Ubuntu/Debian Linux
sudo apt-get update
sudo apt-get install flex bison gcc make

# Fedora/RHEL Linux
sudo yum install flex bison gcc make
```

### 11.2 Build Steps

**Step 1: Navigate to Project Directory**
```bash
cd /Users/anvitaprasad/Desktop/cdgroupp
```

**Step 2: Clean Previous Build (Optional)**
```bash
make clean
```
This removes:
- Object files (`.o`)
- Generated source files (`lex.yy.c`, `parser.tab.c/h`)
- Executable (`compiler`)

**Step 3: Build Compiler**
```bash
make
```

**What Happens:**
```
1. bison -d parser.y
   → Generates parser.tab.c and parser.tab.h

2. flex scanner.l
   → Generates lex.yy.c

3. gcc -c parser.tab.c
   → Compiles parser to parser.tab.o

4. gcc -c lex.yy.c
   → Compiles lexer to lex.yy.o

5. gcc -c symtab.c
   → Compiles symbol table to symtab.o

6. gcc -c ir.c
   → Compiles IR to ir.o

7. gcc -o compiler parser.tab.o lex.yy.o symtab.o ir.o -ll -lm
   → Links all together to create 'compiler' executable
```

**Step 4: Verify Build**
```bash
ls -lh compiler
```
Should show executable file (~74KB)

### 11.3 Running the Compiler

**Basic Usage:**
```bash
./compiler <filename.mix>
```

**Examples:**
```bash
# Run basic test
./compiler simple.mix

# Run comprehensive test
./compiler VERIFICATION_TEST.mix

# Run final test with all features
./compiler final_test.mix
```

**Output Structure:**
```
╔════════════════════════════════════════╗
║   MULTI-LANGUAGE UNIFIED IR COMPILER   ║
╚════════════════════════════════════════╝

=== PHASE 1: LEXICAL ANALYSIS ===
Scanning input file: test.mix

=== PHASE 2: SYNTAX ANALYSIS ===
Parsing grammar rules...

=== LEXICAL & SYNTAX ANALYSIS: SUCCESS ===
=== SEMANTIC ANALYSIS: SUCCESS ===
=== IR GENERATION: SUCCESS ===

=== PHASE 3: INTERMEDIATE REPRESENTATION ===
Three-Address Code (IR):
----------------------------------------
[Generated IR code shown here]
----------------------------------------

=== PHASE 4: CODE EXECUTION ===
Output:
----------------------------------------
[Program output shown here]
----------------------------------------

✓ Compilation and execution completed successfully!
```

### 11.4 Troubleshooting

**Problem 1: Command not found**
```
bash: ./compiler: No such file or directory
```
**Solution:** Build the compiler first with `make`

**Problem 2: Permission denied**
```
bash: ./compiler: Permission denied
```
**Solution:** 
```bash
chmod +x compiler
./compiler test.mix
```

**Problem 3: Syntax errors**
```
Error at line 5: syntax error
```
**Solution:** 
- Check line 5 in your .mix file
- Ensure all statements end with semicolons
- Verify brackets match
- Check for typos

**Problem 4: Variable not declared**
```
Error at line 10: Variable 'x' not declared
```
**Solution:**
- Declare variable before use
- Either `int x = value;` or use it in assignment first

---

## 12. TEST FILES & EXAMPLES

### 12.1 Available Test Files

| File | Purpose | Features Tested |
|------|---------|----------------|
| `simple.mix` | Basic operations | Variables, arithmetic, IR |
| `working.mix` | Core features | If, while, print, both styles |
| `comprehensive_test.mix` | All arithmetic | All operators, complex expressions |
| `string_test.mix` | Strings & chars | String literals, character ASCII |
| `final_test.mix` | Complete demo | All features, both syntaxes |
| `VERIFICATION_TEST.mix` | Full verification | Every feature systematically tested |

### 12.2 Example Programs

#### Example 1: Hello World
```c
// hello.mix
print("Hello, World!");
print("Compiler Design Project");
```

**Output:**
```
Hello, World!
Compiler Design Project
```

#### Example 2: Basic Arithmetic
```c
// arithmetic.mix
int a = 10;
int b = 20;
sum = a + b;
product = a * b;
print("Sum:");
print(sum);
print("Product:");
print(product);
```

**Output:**
```
Sum:
30
Product:
200
```

#### Example 3: Conditionals (Both Styles)
```c
// conditionals.mix
// C-style
x = 15;
if (x > 10) {
    print("C-style: x is large");
}

// Python-style
y = 25;
if y > 20: {
    print("Python-style: y is large");
}
```

**Output:**
```
C-style: x is large
Python-style: y is large
```

#### Example 4: Loops (Both Styles)
```c
// loops.mix
// C-style while
print("C while:");
i = 0;
while (i < 3) {
    print(i);
    i = i + 1;
}

// Python for-range
print("Python for:");
for j in range(3): {
    print(j);
}
```

**Output:**
```
C while:
0
1
2
Python for:
0
1
2
```

### 12.3 Creating Your Own Test

**Template:**
```c
// my_test.mix
print("My Test Program");

// Declare variables
int x = value;
float y = value;

// Arithmetic
result = expression;

// Conditionals
if (condition) {
    statements;
}

// Loops
while (condition) {
    statements;
}

// Output
print(result);
```

**Rules:**
1. ✅ All statements end with semicolons
2. ✅ Variables declared before use (or implicit declaration)
3. ✅ Matching brackets `{ }`
4. ✅ Valid operators: `+`, `-`, `*`, `/`, `%`, `==`, `!=`, `<`, `<=`, `>`, `>=`
5. ✅ Comments: `//` or `#`

---

## 13. PROJECT FILES STRUCTURE

### 13.1 Directory Layout

```
cdgroupp/
│
├── Source Files (Core Implementation)
│   ├── scanner.l                 # Flex lexical analyzer specification
│   ├── parser.y                  # Bison parser grammar
│   ├── symtab.c                  # Symbol table implementation
│   ├── symtab.h                  # Symbol table header
│   ├── ir.c                      # IR generation & execution
│   └── ir.h                      # IR header
│
├── Build Files (Generated by make)
│   ├── lex.yy.c                  # Generated lexer (by Flex)
│   ├── parser.tab.c              # Generated parser (by Bison)
│   ├── parser.tab.h              # Parser header (by Bison)
│   ├── *.o                       # Object files
│   └── compiler                  # Final executable
│
├── Test Files (.mix programs)
│   ├── simple.mix                # Basic test
│   ├── working.mix               # Core features
│   ├── comprehensive_test.mix    # All arithmetic
│   ├── string_test.mix           # Strings & characters
│   ├── final_test.mix            # Complete demonstration
│   ├── complete_test.mix         # Mixed syntax demo
│   └── VERIFICATION_TEST.mix     # Full feature verification
│
├── Documentation
│   ├── README.md                 # Main project documentation
│   ├── QUICKSTART.md             # Quick reference guide
│   ├── USAGE_GUIDE.md            # Detailed usage instructions
│   ├── PROJECT_SUMMARY.md        # Project summary
│   ├── BOTH_SYNTAXES_WORKING.md  # Syntax verification doc
│   └── [THIS FILE]               # Complete documentation
│
└── Build Configuration
    └── Makefile                  # Build automation script
```

### 13.2 File Descriptions

#### Core Source Files

**scanner.l** (Lexical Analyzer)
- Lines: ~100
- Purpose: Token recognition
- Tool: Flex input
- Output: lex.yy.c
- Language: Flex specification

**parser.y** (Parser)
- Lines: ~350
- Purpose: Syntax analysis, IR generation
- Tool: Bison input
- Output: parser.tab.c, parser.tab.h
- Language: Bison/Yacc specification

**symtab.c/h** (Symbol Table)
- Lines: ~60 (C), ~20 (H)
- Purpose: Variable tracking, type management
- Functions:
  - `init_symbol_table()` - Initialize
  - `insert_symbol()` - Add variable
  - `lookup_symbol()` - Find variable
  - `update_symbol()` - Modify value
- Data Structure: Linked list

**ir.c/h** (Intermediate Representation)
- Lines: ~270 (C), ~30 (H)
- Purpose: IR generation and execution
- Key Functions:
  - `create_ir_node()` - Create IR instruction
  - `print_ir()` - Display IR code
  - `execute_ir()` - Interpret IR
  - `evaluate_expression()` - Recursive expression evaluation
- Data Structure: Linked list of IR nodes

#### Generated Files (Don't Edit!)

**lex.yy.c** (~1400 lines)
- Auto-generated by Flex
- Contains lexer implementation
- Never edit manually
- Regenerated on every build

**parser.tab.c** (~2500 lines)
- Auto-generated by Bison
- Contains parser implementation
- Never edit manually
- Regenerated on every build

**parser.tab.h** (~100 lines)
- Auto-generated by Bison
- Token definitions
- Shared between lexer and parser
- Never edit manually

#### Build Configuration

**Makefile**
- Purpose: Automate build process
- Targets:
  - `all` - Build compiler (default)
  - `clean` - Remove generated files
  - `test` - Run test files
- Key Variables:
  - `CC` - Compiler (gcc)
  - `FLEX` - Flex command
  - `BISON` - Bison command
  - `LIBS` - Libraries (-ll -lm)

### 13.3 File Dependencies

```
scanner.l ──────────┐
                    │
                    ├──> Flex ──> lex.yy.c ─────┐
                    │                            │
parser.tab.h <──────┘                            │
                                                 ├──> GCC ──> compiler
parser.y ────┐                                   │      (executable)
             ├──> Bison ──> parser.tab.c ────────┤
             │              parser.tab.h         │
             │                                   │
symtab.c ────┼───────────────────────────────────┤
symtab.h ────┤                                   │
             │                                   │
ir.c ────────┼───────────────────────────────────┤
ir.h ────────┘                                   │
                                                 │
Makefile ────────────────────────────────────────┘
(orchestrates entire build)
```

---

## 📊 SUMMARY

### What We Built
A **multi-language compiler** supporting C and Python syntax, implementing all major compilation phases, generating Three-Address Code IR, and interpreting the result.

### Key Achievements
✅ **Full compilation pipeline** (5 phases)  
✅ **Dual syntax support** (C and Python styles)  
✅ **Industry-standard tools** (Flex, Bison)  
✅ **Working implementation** (verified with comprehensive tests)  
✅ **Educational value** (demonstrates compiler design principles)  

### Scope
- Data types: int, float, char, string
- Operations: arithmetic, relational
- Control flow: if/else, while, for loops
- Mixed C/Python syntax in same file

### Limitations
❌ No arrays, pointers, functions  
❌ No logical operators (&&, ||, !)  
❌ Single global scope  
❌ No optimization  
❌ Semicolons required (even Python-style)  

### Why These Choices?
Every limitation and design decision serves the **educational purpose**: teaching compiler fundamentals while keeping implementation manageable.

---

## 🎓 LEARNING OUTCOMES

By studying this project, you will understand:

1. **Lexical Analysis** - How source code becomes tokens
2. **Syntax Analysis** - How grammars define language structure
3. **Semantic Analysis** - How compilers track and validate symbol information
4. **Intermediate Representation** - Why and how IR abstracts source language
5. **Code Generation** - How high-level constructs map to lower-level operations
6. **Tool Usage** - Practical experience with Flex and Bison
7. **Language Design** - Trade-offs in supporting multiple syntaxes
8. **Compiler Architecture** - Separation of phases, data structures, algorithms

---

## 📚 REFERENCES & FURTHER READING

**Textbooks:**
- "Compilers: Principles, Techniques, and Tools" (Dragon Book) - Aho, Sethi, Ullman
- "Modern Compiler Implementation in C" - Andrew Appel
- "Engineering a Compiler" - Cooper & Torczon

**Online Resources:**
- Flex Manual: https://westes.github.io/flex/manual/
- Bison Manual: https://www.gnu.org/software/bison/manual/
- Compiler Design Course Notes (various universities)

**Similar Projects:**
- TinyC Compiler
- MiniJava Compiler
- Educational compiler implementations on GitHub

---

## 👥 PROJECT INFORMATION

**Authors:** Compiler Design Group  
**Institution:** [Your University]  
**Course:** Compiler Design  
**Date:** November 2025  
**Version:** 1.0  

**Contact:** [Your contact info if needed]

---

**END OF DOCUMENTATION**

This documentation is comprehensive and covers every aspect of the project. Refer to specific sections as needed for understanding implementation details, design rationale, or usage instructions.
