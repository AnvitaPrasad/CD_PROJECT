#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ir.h"
#include "symtab.h"

const char* ir_type_to_string(IR_Type type) {
    switch(type) {
        case IR_DECL: return "DECL";
        case IR_ASSIGN: return "ASSIGN";
        case IR_ADD: return "ADD";
        case IR_SUB: return "SUB";
        case IR_MUL: return "MUL";
        case IR_DIV: return "DIV";
        case IR_MOD: return "MOD";
        case IR_EQ: return "EQ";
        case IR_NE: return "NE";
        case IR_LT: return "LT";
        case IR_LE: return "LE";
        case IR_GT: return "GT";
        case IR_GE: return "GE";
        case IR_IF: return "IF";
        case IR_ELSE: return "ELSE";
        case IR_WHILE: return "WHILE";
        case IR_FOR: return "FOR";
        case IR_PRINT: return "PRINT";
        case IR_PRINT_STR: return "PRINT_STR";
        case IR_FUNC: return "FUNC";
        case IR_RETURN: return "RETURN";
        case IR_CONSTANT: return "CONST";
        case IR_VAR: return "VAR";
        default: return "UNKNOWN";
    }
}

IR_Code* create_ir_node(IR_Type type, char *name, IR_Code *left, IR_Code *right, 
                        int int_val, float float_val) {
    IR_Code *node = (IR_Code *)malloc(sizeof(IR_Code));
    node->type = type;
    node->name = name ? strdup(name) : NULL;
    node->left = left;
    node->right = right;
    node->int_value = int_val;
    node->float_value = float_val;
    node->string_value = NULL;
    node->char_value = '\0';
    node->next = NULL;
    return node;
}

IR_Code* create_ir_string_node(IR_Type type, char *str_val) {
    IR_Code *node = (IR_Code *)malloc(sizeof(IR_Code));
    node->type = type;
    node->name = NULL;
    node->left = NULL;
    node->right = NULL;
    node->int_value = 0;
    node->float_value = 0.0;
    node->string_value = str_val ? strdup(str_val) : NULL;
    node->char_value = '\0';
    node->next = NULL;
    return node;
}

IR_Code* create_ir_char_node(IR_Type type, char char_val) {
    IR_Code *node = (IR_Code *)malloc(sizeof(IR_Code));
    node->type = type;
    node->name = NULL;
    node->left = NULL;
    node->right = NULL;
    node->int_value = 0;
    node->float_value = 0.0;
    node->string_value = NULL;
    node->char_value = char_val;
    node->next = NULL;
    return node;
}

void print_ir_recursive(IR_Code *ir, int indent) {
    if (!ir) return;
    
    for (int i = 0; i < indent; i++) printf("  ");
    
    printf("%s", ir_type_to_string(ir->type));
    
    if (ir->name) {
        printf(" [%s]", ir->name);
    }
    if (ir->type == IR_CONSTANT) {
        if (ir->float_value != 0.0) {
            printf(" = %.2f", ir->float_value);
        } else {
            printf(" = %d", ir->int_value);
        }
    }
    if (ir->string_value) {
        printf(" = %s", ir->string_value);
    }
    if (ir->char_value != '\0') {
        printf(" = '%c'", ir->char_value);
    }
    printf("\n");
    
    if (ir->left) {
        print_ir_recursive(ir->left, indent + 1);
    }
    if (ir->right) {
        print_ir_recursive(ir->right, indent + 1);
    }
}

void print_ir(IR_Code *ir) {
    printf("Three-Address Code (IR):\n");
    printf("----------------------------------------\n");
    
    IR_Code *current = ir;
    while (current) {
        print_ir_recursive(current, 0);
        current = current->next;
    }
    printf("----------------------------------------\n");
}

float evaluate_expression(IR_Code *expr) {
    if (!expr) return 0.0;
    
    switch(expr->type) {
        case IR_CONSTANT:
            if (expr->float_value != 0.0)
                return expr->float_value;
            return (float)expr->int_value;
            
        case IR_VAR: {
            Symbol *sym = lookup_symbol(expr->name);
            if (sym) {
                if (strcmp(sym->type, "float") == 0)
                    return sym->float_value;
                return (float)sym->int_value;
            }
            return 0.0;
        }
            
        case IR_ADD:
            return evaluate_expression(expr->left) + evaluate_expression(expr->right);
            
        case IR_SUB:
            return evaluate_expression(expr->left) - evaluate_expression(expr->right);
            
        case IR_MUL:
            return evaluate_expression(expr->left) * evaluate_expression(expr->right);
            
        case IR_DIV: {
            float divisor = evaluate_expression(expr->right);
            if (divisor == 0.0) {
                fprintf(stderr, "Runtime Error: Division by zero\n");
                exit(1);
            }
            return evaluate_expression(expr->left) / divisor;
        }
            
        case IR_MOD: {
            int left = (int)evaluate_expression(expr->left);
            int right = (int)evaluate_expression(expr->right);
            if (right == 0) {
                fprintf(stderr, "Runtime Error: Modulo by zero\n");
                exit(1);
            }
            return (float)(left % right);
        }
            
        case IR_EQ:
            return evaluate_expression(expr->left) == evaluate_expression(expr->right) ? 1.0 : 0.0;
            
        case IR_NE:
            return evaluate_expression(expr->left) != evaluate_expression(expr->right) ? 1.0 : 0.0;
            
        case IR_LT:
            return evaluate_expression(expr->left) < evaluate_expression(expr->right) ? 1.0 : 0.0;
            
        case IR_LE:
            return evaluate_expression(expr->left) <= evaluate_expression(expr->right) ? 1.0 : 0.0;
            
        case IR_GT:
            return evaluate_expression(expr->left) > evaluate_expression(expr->right) ? 1.0 : 0.0;
            
        case IR_GE:
            return evaluate_expression(expr->left) >= evaluate_expression(expr->right) ? 1.0 : 0.0;
            
        default:
            return 0.0;
    }
}

float execute_ir(IR_Code *ir) {
    if (!ir) return 0.0;
    
    IR_Code *current = ir;
    float result = 0.0;
    
    while (current) {
        switch(current->type) {
            case IR_DECL:
                // Variable already declared in symbol table
                break;
                
            case IR_ASSIGN: {
                float value = evaluate_expression(current->right);
                Symbol *sym = lookup_symbol(current->name);
                if (sym) {
                    if (strcmp(sym->type, "float") == 0) {
                        update_symbol(current->name, 0, value);
                    } else {
                        update_symbol(current->name, (int)value, 0.0);
                    }
                }
                break;
            }
                
            case IR_PRINT: {
                float value = evaluate_expression(current->left);
                if (value == (int)value) {
                    printf("%d\n", (int)value);
                } else {
                    printf("%.2f\n", value);
                }
                break;
            }
                
            case IR_PRINT_STR: {
                // Remove quotes from string
                char *str = current->name;
                if (str[0] == '"') str++;
                int len = strlen(str);
                if (str[len-1] == '"') str[len-1] = '\0';
                printf("%s\n", str);
                break;
            }
                
            case IR_IF: {
                float condition = evaluate_expression(current->left);
                if (condition != 0.0) {
                    execute_ir(current->right);
                } else {
                    // Check if there's an else clause
                    if (current->next && current->next->type == IR_ELSE) {
                        execute_ir(current->next->right);
                        current = current->next; // Skip else in main loop
                    }
                }
                break;
            }
                
            case IR_WHILE: {
                while (evaluate_expression(current->left) != 0.0) {
                    execute_ir(current->right);
                }
                break;
            }
                
            case IR_RETURN:
                if (current->left) {
                    result = evaluate_expression(current->left);
                }
                return result;
                
            default:
                break;
        }
        
        current = current->next;
    }
    
    return result;
}
