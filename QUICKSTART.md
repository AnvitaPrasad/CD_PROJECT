# 🚀 Quick Start Guide - Multi-Language Unified IR Compiler

## ⚡ Build & Run (3 Steps)

### 1. Build the Compiler
```bash
cd /Users/anvitaprasad/Desktop/cdgroupp
make clean && make
```

### 2. Run on a Test File
```bash
./compiler working.mix
```

### 3. Try All Examples
```bash
./compiler simple.mix              # Basic example
./compiler working.mix             # Complete features
./compiler comprehensive_test.mix  # All features demo
```

---

## 📝 Quick Syntax Reference

### Variables
```c
int x = 10;        // C-style (explicit type)
y = 20;            // Python-style (implicit type)
```

### Operations
```c
sum = a + b;       // Addition
diff = a - b;      // Subtraction
prod = a * b;      // Multiplication
quot = a / b;      // Division
```

### Print
```python
print(x);          // Print variable
print(123);        // Print number
```

### If-Else
```c
if (x < y) {
    print(1);
} else {
    print(2);
}
```

### While Loop
```c
counter = 0;
while (counter < 5) {
    print(counter);
    counter = counter + 1;
}
```

---

## ✅ What Works

✅ **Data Types**: `int`, `float`  
✅ **Operations**: `+`, `-`, `*`, `/`, `%`  
✅ **Comparisons**: `==`, `!=`, `<`, `<=`, `>`, `>=`  
✅ **Control**: `if`, `if-else`, `while`  
✅ **Print**: `print(variable)`, `print(number)`  
✅ **Mixed C & Python syntax**  
✅ **All compiler phases**  

---

## 🎯 Expected Output

```
╔════════════════════════════════════════════════════════════╗
║   MULTI-LANGUAGE UNIFIED IR COMPILER (C + Python)         ║
╚════════════════════════════════════════════════════════════╝

=== PHASE 1: LEXICAL ANALYSIS ===
=== PHASE 2: SYNTAX ANALYSIS ===
=== PHASE 3: INTERMEDIATE REPRESENTATION ===
=== PHASE 4: CODE EXECUTION ===

Output:
----------------------------------------
30
10
20
...
----------------------------------------

✓ Compilation and execution completed successfully!
```

---

## 🔧 Troubleshooting

**Error**: `make: bison: No such file or directory`  
**Fix**: Install bison: `brew install bison flex`

**Error**: `syntax error`  
**Fix**: Make sure ALL statements end with semicolon `;`

**Error**: `library 'fl' not found`  
**Fix**: Already fixed in Makefile (uses `-ll`)

---

## 📊 Project Files

| File | Purpose |
|------|---------|
| `scanner.l` | Lexical analyzer (Flex) |
| `parser.y` | Parser grammar (Bison) |
| `symtab.c/h` | Symbol table |
| `ir.c/h` | IR generation & execution |
| `Makefile` | Build automation |
| `*.mix` | Test programs |

---

## 🎓 Compiler Phases Implemented

1. **Lexical Analysis** → Tokenization
2. **Syntax Analysis** → Grammar checking
3. **Semantic Analysis** → Type & scope checking
4. **IR Generation** → Three-address code
5. **Execution** → Interpret & run

---

**✨ Your compiler is ready to use!**
