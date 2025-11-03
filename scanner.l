%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"

int line_num = 1;
extern void yyerror(const char *s);
%}

%option noyywrap

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INTEGER     {DIGIT}+
FLOAT       {DIGIT}+\.{DIGIT}+
STRING      \"[^\"]*\"
CHAR        \'[^\']\' 

%%

    /* Comments */
"//".*          { /* C++ style comment */ }
"#".*           { /* Python style comment */ }

    /* Keywords - C */
"int"           { return INT; }
"float"         { return FLOAT_TYPE; }
"char"          { return CHAR; }
"void"          { return VOID; }
"return"        { return RETURN; }

    /* Keywords - Common */
"if"            { return IF; }
"else"          { return ELSE; }
"while"         { return WHILE; }
"for"           { return FOR; }

    /* Keywords - Python specific */
"def"           { return DEF; }
"print"         { return PRINT; }
"range"         { return RANGE; }
"in"            { return IN; }

    /* Operators */
"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MULTIPLY; }
"/"             { return DIVIDE; }
"%"             { return MODULO; }
"="             { return ASSIGN; }
"=="            { return EQ; }
"!="            { return NE; }
"<"             { return LT; }
"<="            { return LE; }
">"             { return GT; }
">="            { return GE; }
"&&"            { return AND; }
"||"            { return OR; }
"!"             { return NOT; }

    /* Delimiters */
"("             { return LPAREN; }
")"             { return RPAREN; }
"{"             { return LBRACE; }
"}"             { return RBRACE; }
"["             { return LBRACKET; }
"]"             { return RBRACKET; }
","             { return COMMA; }
";"             { return SEMICOLON; }
":"             { return COLON; }

    /* Literals */
{INTEGER}       { yylval.int_val = atoi(yytext); return INT_LITERAL; }
{FLOAT}         { yylval.float_val = atof(yytext); return FLOAT_LITERAL; }
{STRING}        { 
                    yylval.str_val = strdup(yytext); 
                    return STRING_LITERAL; 
                }
{CHAR}          {
                    yylval.int_val = yytext[1]; // Get character between quotes
                    return CHAR_LITERAL;
                }

    /* Identifiers */
{ID}            { yylval.str_val = strdup(yytext); return IDENTIFIER; }

    /* Whitespace and newlines */
[ \t]+          { /* skip whitespace */ }
\n              { line_num++; }

    /* Anything else is an error */
.               { 
                    char msg[100];
                    sprintf(msg, "Unexpected character: %s", yytext);
                    yyerror(msg);
                }

%%
