#ifndef SYMTAB_H
#define SYMTAB_H

#define MAX_SYMBOLS 100

typedef struct Symbol {
    char *name;
    char *type;
    int int_value;
    float float_value;
    int scope;
    struct Symbol *next;
} Symbol;

extern Symbol *symbol_table[MAX_SYMBOLS];
extern int current_scope;

void init_symbol_table();
unsigned int hash(const char *str);
void insert_symbol(const char *name, const char *type, int int_val, float float_val);
Symbol* lookup_symbol(const char *name);
void update_symbol(const char *name, int int_val, float float_val);
void print_symbol_table();

#endif
