#ifndef IR_H
#define IR_H

typedef enum {
    IR_DECL,
    IR_ASSIGN,
    IR_ADD,
    IR_SUB,
    IR_MUL,
    IR_DIV,
    IR_MOD,
    IR_EQ,
    IR_NE,
    IR_LT,
    IR_LE,
    IR_GT,
    IR_GE,
    IR_IF,
    IR_ELSE,
    IR_WHILE,
    IR_FOR,
    IR_PRINT,
    IR_PRINT_STR,
    IR_FUNC,
    IR_RETURN,
    IR_CONSTANT,
    IR_VAR
} IR_Type;

typedef struct IR_Code {
    IR_Type type;
    char *name;              // Variable name or function name
    struct IR_Code *left;    // Left operand or condition
    struct IR_Code *right;   // Right operand or body
    int int_value;
    float float_value;
    char *string_value;      // String literal value
    char char_value;         // Character value
    struct IR_Code *next;
} IR_Code;

IR_Code* create_ir_node(IR_Type type, char *name, IR_Code *left, IR_Code *right, 
                        int int_val, float float_val);
IR_Code* create_ir_string_node(IR_Type type, char *str_val);
IR_Code* create_ir_char_node(IR_Type type, char char_val);
void print_ir(IR_Code *ir);
void print_ir_recursive(IR_Code *ir, int indent);
float execute_ir(IR_Code *ir);
float evaluate_expression(IR_Code *expr);

#endif
