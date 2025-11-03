#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symtab.h"

Symbol *symbol_table[MAX_SYMBOLS];
int current_scope = 0;

void init_symbol_table() {
    for (int i = 0; i < MAX_SYMBOLS; i++) {
        symbol_table[i] = NULL;
    }
}

unsigned int hash(const char *str) {
    unsigned int hash = 5381;
    int c;
    while ((c = *str++)) {
        hash = ((hash << 5) + hash) + c;
    }
    return hash % MAX_SYMBOLS;
}

void insert_symbol(const char *name, const char *type, int int_val, float float_val) {
    unsigned int index = hash(name);
    
    Symbol *new_symbol = (Symbol *)malloc(sizeof(Symbol));
    new_symbol->name = strdup(name);
    new_symbol->type = strdup(type);
    new_symbol->int_value = int_val;
    new_symbol->float_value = float_val;
    new_symbol->scope = current_scope;
    new_symbol->next = symbol_table[index];
    
    symbol_table[index] = new_symbol;
}

Symbol* lookup_symbol(const char *name) {
    unsigned int index = hash(name);
    Symbol *current = symbol_table[index];
    
    while (current != NULL) {
        if (strcmp(current->name, name) == 0) {
            return current;
        }
        current = current->next;
    }
    
    return NULL;
}

void update_symbol(const char *name, int int_val, float float_val) {
    Symbol *sym = lookup_symbol(name);
    if (sym) {
        sym->int_value = int_val;
        sym->float_value = float_val;
    }
}

void print_symbol_table() {
    printf("\n=== SYMBOL TABLE ===\n");
    printf("%-15s %-10s %-10s %-10s\n", "Name", "Type", "Int Val", "Float Val");
    printf("-------------------------------------------------------\n");
    
    for (int i = 0; i < MAX_SYMBOLS; i++) {
        Symbol *current = symbol_table[i];
        while (current != NULL) {
            printf("%-15s %-10s %-10d %-10.2f\n", 
                   current->name, current->type, 
                   current->int_value, current->float_value);
            current = current->next;
        }
    }
    printf("\n");
}
