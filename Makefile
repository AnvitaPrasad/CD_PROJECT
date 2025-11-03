# Compiler and flags
CC = gcc
FLEX = flex
BISON = bison
CFLAGS = -Wall -g
LIBS = -ll -lm

# Target executable
TARGET = compiler

# Source files
LEX_FILE = scanner.l
YACC_FILE = parser.y
C_FILES = symtab.c ir.c
GENERATED_C = lex.yy.c parser.tab.c
GENERATED_H = parser.tab.h

# Object files
OBJS = parser.tab.o lex.yy.o symtab.o ir.o

# Default target
all: $(TARGET)

# Generate parser from bison file
parser.tab.c parser.tab.h: $(YACC_FILE)
	$(BISON) -d $(YACC_FILE)

# Generate lexer from flex file
lex.yy.c: $(LEX_FILE) parser.tab.h
	$(FLEX) $(LEX_FILE)

# Compile object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Link the final executable
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS) $(LIBS)
	@echo ""
	@echo "╔════════════════════════════════════════════════════════════╗"
	@echo "║  Compilation successful!                                   ║"
	@echo "║  Run: ./compiler <filename.mix>                            ║"
	@echo "╚════════════════════════════════════════════════════════════╝"
	@echo ""

# Clean generated files
clean:
	rm -f $(OBJS) $(GENERATED_C) $(GENERATED_H) $(TARGET)
	@echo "Cleaned all generated files."

# Run a test
test: $(TARGET)
	@echo "Running test1.mix..."
	@./$(TARGET) test1.mix
	@echo ""
	@echo "Running test2.mix..."
	@./$(TARGET) test2.mix

.PHONY: all clean test
