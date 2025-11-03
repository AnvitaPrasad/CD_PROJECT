%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symtab.h"
#include "ir.h"

extern int yylex();
extern int line_num;
extern FILE *yyin;

void yyerror(const char *s);

IR_Code *ir_head = NULL;
IR_Code *ir_tail = NULL;
%}

%union {
    int int_val;
    float float_val;
    char *str_val;
    struct IR_Code *ir_node;
}

/* Token declarations */
%token INT FLOAT_TYPE CHAR VOID RETURN
%token IF ELSE WHILE FOR
%token DEF PRINT RANGE IN
%token PLUS MINUS MULTIPLY DIVIDE MODULO
%token ASSIGN EQ NE LT LE GT GE AND OR NOT
%token LPAREN RPAREN LBRACE RBRACE LBRACKET RBRACKET
%token COMMA SEMICOLON COLON

%token <int_val> INT_LITERAL CHAR_LITERAL
%token <float_val> FLOAT_LITERAL
%token <str_val> STRING_LITERAL IDENTIFIER

%type <ir_node> program statement_list statement expression
%type <ir_node> declaration assignment if_statement while_statement for_statement
%type <ir_node> print_statement function_def return_statement
%type <ir_node> c_style_statement python_style_statement
%type <str_val> type
%type <int_val> relop

%left OR
%left AND
%left EQ NE
%left LT LE GT GE
%left PLUS MINUS
%left MULTIPLY DIVIDE MODULO
%right NOT

%%

program:
    statement_list { 
        ir_head = $1; 
        printf("\n=== LEXICAL & SYNTAX ANALYSIS: SUCCESS ===\n");
        printf("=== SEMANTIC ANALYSIS: SUCCESS ===\n");
        printf("=== IR GENERATION: SUCCESS ===\n");
    }
    ;

statement_list:
    statement { $$ = $1; }
    | statement_list statement { 
        if ($1) {
            IR_Code *temp = $1;
            while (temp->next) temp = temp->next;
            temp->next = $2;
            $$ = $1;
        } else {
            $$ = $2;
        }
    }
    | /* empty */ { $$ = NULL; }
    ;

statement:
    c_style_statement { $$ = $1; }
    | python_style_statement { $$ = $1; }
    ;

c_style_statement:
    declaration SEMICOLON { $$ = $1; }
    | assignment SEMICOLON { $$ = $1; }
    | print_statement SEMICOLON { $$ = $1; }
    | if_statement { $$ = $1; }
    | while_statement { $$ = $1; }
    | for_statement { $$ = $1; }
    | return_statement SEMICOLON { $$ = $1; }
    | LBRACE statement_list RBRACE { $$ = $2; }
    ;

python_style_statement:
    assignment SEMICOLON { $$ = $1; }
    | print_statement SEMICOLON { $$ = $1; }
    | function_def { $$ = $1; }
    | if_statement { $$ = $1; }
    | while_statement { $$ = $1; }
    | for_statement { $$ = $1; }
    ;

type:
    INT { $$ = strdup("int"); }
    | FLOAT_TYPE { $$ = strdup("float"); }
    | CHAR { $$ = strdup("char"); }
    | VOID { $$ = strdup("void"); }
    ;

declaration:
    type IDENTIFIER {
        Symbol *sym = lookup_symbol($2);
        if (sym && sym->scope == current_scope) {
            char msg[100];
            sprintf(msg, "Variable '%s' already declared", $2);
            yyerror(msg);
        }
        insert_symbol($2, $1, 0, 0.0);
        $$ = create_ir_node(IR_DECL, $2, NULL, NULL, 0, 0.0);
    }
    | type IDENTIFIER ASSIGN expression {
        Symbol *sym = lookup_symbol($2);
        if (sym && sym->scope == current_scope) {
            char msg[100];
            sprintf(msg, "Variable '%s' already declared", $2);
            yyerror(msg);
        }
        insert_symbol($2, $1, 0, 0.0);
        
        IR_Code *decl = create_ir_node(IR_DECL, $2, NULL, NULL, 0, 0.0);
        IR_Code *assign = create_ir_node(IR_ASSIGN, $2, NULL, $4, 0, 0.0);
        decl->next = assign;
        $$ = decl;
    }
    ;

assignment:
    IDENTIFIER ASSIGN expression {
        Symbol *sym = lookup_symbol($1);
        if (!sym) {
            // Python-style implicit declaration
            insert_symbol($1, "int", 0, 0.0);
        }
        $$ = create_ir_node(IR_ASSIGN, $1, NULL, $3, 0, 0.0);
    }
    ;

expression:
    INT_LITERAL { 
        $$ = create_ir_node(IR_CONSTANT, NULL, NULL, NULL, $1, 0.0); 
    }
    | FLOAT_LITERAL { 
        $$ = create_ir_node(IR_CONSTANT, NULL, NULL, NULL, 0, $1); 
    }
    | CHAR_LITERAL {
        $$ = create_ir_node(IR_CONSTANT, NULL, NULL, NULL, $1, 0.0);
    }
    | STRING_LITERAL {
        $$ = create_ir_string_node(IR_CONSTANT, $1);
    }
    | IDENTIFIER {
        Symbol *sym = lookup_symbol($1);
        if (!sym) {
            char msg[100];
            sprintf(msg, "Variable '%s' not declared", $1);
            yyerror(msg);
        }
        $$ = create_ir_node(IR_VAR, $1, NULL, NULL, 0, 0.0);
    }
    | expression PLUS expression { 
        $$ = create_ir_node(IR_ADD, NULL, $1, $3, 0, 0.0); 
    }
    | expression MINUS expression { 
        $$ = create_ir_node(IR_SUB, NULL, $1, $3, 0, 0.0); 
    }
    | expression MULTIPLY expression { 
        $$ = create_ir_node(IR_MUL, NULL, $1, $3, 0, 0.0); 
    }
    | expression DIVIDE expression { 
        $$ = create_ir_node(IR_DIV, NULL, $1, $3, 0, 0.0); 
    }
    | expression MODULO expression { 
        $$ = create_ir_node(IR_MOD, NULL, $1, $3, 0, 0.0); 
    }
    | expression relop expression {
        $$ = create_ir_node($2, NULL, $1, $3, 0, 0.0);
    }
    | LPAREN expression RPAREN { $$ = $2; }
    | MINUS expression %prec NOT { 
        IR_Code *zero = create_ir_node(IR_CONSTANT, NULL, NULL, NULL, 0, 0.0);
        $$ = create_ir_node(IR_SUB, NULL, zero, $2, 0, 0.0); 
    }
    ;

relop:
    EQ { $$ = IR_EQ; }
    | NE { $$ = IR_NE; }
    | LT { $$ = IR_LT; }
    | LE { $$ = IR_LE; }
    | GT { $$ = IR_GT; }
    | GE { $$ = IR_GE; }
    ;

if_statement:
    IF LPAREN expression RPAREN LBRACE statement_list RBRACE {
        $$ = create_ir_node(IR_IF, NULL, $3, $6, 0, 0.0);
    }
    | IF LPAREN expression RPAREN LBRACE statement_list RBRACE ELSE LBRACE statement_list RBRACE {
        IR_Code *if_node = create_ir_node(IR_IF, NULL, $3, $6, 0, 0.0);
        IR_Code *else_node = create_ir_node(IR_ELSE, NULL, NULL, $10, 0, 0.0);
        if_node->next = else_node;
        $$ = if_node;
    }
    | IF expression COLON statement_list {
        $$ = create_ir_node(IR_IF, NULL, $2, $4, 0, 0.0);
    }
    ;

while_statement:
    WHILE LPAREN expression RPAREN LBRACE statement_list RBRACE {
        $$ = create_ir_node(IR_WHILE, NULL, $3, $6, 0, 0.0);
    }
    | WHILE expression COLON statement_list {
        $$ = create_ir_node(IR_WHILE, NULL, $2, $4, 0, 0.0);
    }
    ;

for_statement:
    FOR LPAREN assignment SEMICOLON expression SEMICOLON assignment RPAREN LBRACE statement_list RBRACE {
        // C-style for loop converted to while loop in IR
        IR_Code *init = $3;
        IR_Code *body = $10;
        IR_Code *update = $7;
        
        // Append update to body
        if (body) {
            IR_Code *temp = body;
            while (temp->next) temp = temp->next;
            temp->next = update;
        } else {
            body = update;
        }
        
        IR_Code *while_node = create_ir_node(IR_WHILE, NULL, $5, body, 0, 0.0);
        init->next = while_node;
        $$ = init;
    }
    | FOR IDENTIFIER { insert_symbol($2, "int", 0, 0.0); } IN RANGE LPAREN expression RPAREN COLON statement_list {
        // Python-style for loop - variable declared in mid-rule action
        IR_Code *init = create_ir_node(IR_ASSIGN, $2, NULL, 
                                       create_ir_node(IR_CONSTANT, NULL, NULL, NULL, 0, 0.0), 0, 0.0);
        IR_Code *cond = create_ir_node(IR_LT, NULL, 
                                       create_ir_node(IR_VAR, $2, NULL, NULL, 0, 0.0), $7, 0, 0.0);
        IR_Code *incr = create_ir_node(IR_ASSIGN, $2, NULL,
                                       create_ir_node(IR_ADD, NULL,
                                                     create_ir_node(IR_VAR, strdup($2), NULL, NULL, 0, 0.0),
                                                     create_ir_node(IR_CONSTANT, NULL, NULL, NULL, 1, 0.0),
                                                     0, 0.0), 0, 0.0);
        
        if ($10) {
            IR_Code *temp = $10;
            while (temp->next) temp = temp->next;
            temp->next = incr;
        } else {
            $10 = incr;
        }
        
        IR_Code *while_node = create_ir_node(IR_WHILE, NULL, cond, $10, 0, 0.0);
        init->next = while_node;
        $$ = init;
    }
    ;

print_statement:
    PRINT LPAREN expression RPAREN {
        // Check if expression is a string literal
        if ($3 && $3->type == IR_CONSTANT && $3->string_value) {
            $$ = create_ir_node(IR_PRINT_STR, $3->string_value, NULL, NULL, 0, 0.0);
        } else {
            $$ = create_ir_node(IR_PRINT, NULL, $3, NULL, 0, 0.0);
        }
    }
    ;

function_def:
    DEF IDENTIFIER LPAREN RPAREN COLON statement_list {
        $$ = create_ir_node(IR_FUNC, $2, NULL, $6, 0, 0.0);
    }
    | type IDENTIFIER LPAREN RPAREN LBRACE statement_list RBRACE {
        $$ = create_ir_node(IR_FUNC, $2, NULL, $6, 0, 0.0);
    }
    ;

return_statement:
    RETURN expression {
        $$ = create_ir_node(IR_RETURN, NULL, $2, NULL, 0, 0.0);
    }
    | RETURN {
        $$ = create_ir_node(IR_RETURN, NULL, NULL, NULL, 0, 0.0);
    }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error at line %d: %s\n", line_num, s);
    exit(1);
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <input_file.mix>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        fprintf(stderr, "Error: Cannot open file %s\n", argv[1]);
        return 1;
    }

    printf("\n");
    printf("╔════════════════════════════════════════════════════════════╗\n");
    printf("║   MULTI-LANGUAGE UNIFIED IR COMPILER (C + Python)         ║\n");
    printf("║   Compiler Design Project                                 ║\n");
    printf("╚════════════════════════════════════════════════════════════╝\n\n");

    printf("=== PHASE 1: LEXICAL ANALYSIS ===\n");
    printf("Scanning input file: %s\n", argv[1]);

    printf("\n=== PHASE 2: SYNTAX ANALYSIS ===\n");
    printf("Parsing grammar rules...\n");

    init_symbol_table();

    if (yyparse() == 0) {
        printf("\n=== PHASE 3: INTERMEDIATE REPRESENTATION ===\n");
        print_ir(ir_head);
        
        printf("\n=== PHASE 4: CODE EXECUTION ===\n");
        printf("Output:\n");
        printf("----------------------------------------\n");
        execute_ir(ir_head);
        printf("----------------------------------------\n");
        
        printf("\n✓ Compilation and execution completed successfully!\n\n");
    }

    fclose(yyin);
    return 0;
}
