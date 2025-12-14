%{
#include <stdio.h>
#include <stdlib.h>

int symbols[26]; 
int val(char c) { return symbols[c - 'a']; }
void set_val(char c, int v) { symbols[c - 'a'] = v; }
void yyerror(const char *s);
int yylex();
%}

%union {
    int num;
    char id;
}

%token <num> NUMBER
%token <id> VAR
%token ASSIGN SEMICOLON SUBTRACT ADD MULTIPLY INCREMENT FROM OF_VAL IF ELSE KEEP

%type <num> expression

%%

program:
    | program statement
    ;

statement:
    assignment
    | operation
    | if_block
    ;

assignment:
    VAR ASSIGN expression SEMICOLON 
    { 
        set_val($1, $3); 
        printf("Assigned %d to %c\n", $3, $1); 
    }
    | VAR ASSIGN VAR KEEP SEMICOLON
    {
        set_val($1, val($3));
        printf("Assigned value of %c (%d) to %c\n", $3, val($3), $1);
    }
    ;

operation:
    VAR FROM expression SUBTRACT SEMICOLON
    {
        set_val($1, val($1) - $3);
        printf("%c = %c - %d (Result: %d)\n", $1, $1, $3, val($1));
    }
    | VAR FROM expression ADD SEMICOLON
    {
        set_val($1, val($1) + $3);
        printf("%c = %c + %d (Result: %d)\n", $1, $1, $3, val($1));
    }
    | VAR FROM VAR MULTIPLY SEMICOLON
    {
        set_val($1, val($1) * val($3));
        printf("%c = %c * %c (Result: %d)\n", $1, $1, $3, val($1));
    }
    | VAR OF_VAL expression INCREMENT SEMICOLON
    {
        set_val($1, val($1) + $3);
        printf("Incremented %c by %d (Result: %d)\n", $1, $3, val($1));
    }
    ;

if_block:
    '(' condition ')' IF '{' program '}' ELSE '{' program '}'
    ;

condition:
    VAR ASSIGN expression SEMICOLON 
    { 
        if(val($1) == $3) {
            printf("\nCondition True: %c == %d\n", $1, $3);
        } else {
            printf("\nCondition Check: %c == %d\n", $1, $3);
        }
    }
    ;

expression:
    NUMBER { $$ = $1; }
    | VAR    { $$ = val($1); }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    set_val('x', 4); 
    set_val('y', 0);
    set_val('i', 10);
    
    printf("--- Output Start ---\n");
    yyparse();
    printf("--- Output End ---\n");
    return 0;
}
