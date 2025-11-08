%{
#include <stdio.h>
int line_number = 1;
%}

%option noyywrap

%%

"SE"|"ALT"|"MEN"|"RIT"|"VER"|"FAL"|"E"|"O"|"IN"|"PRIN"|"OMPI"|"CON"|"NO"|"FL"|"CR" {
    printf("Line %d: KEYWORD %s\n",line_number,yytext);
}

[0-9]+(\.[0-9]+)?([eE][+-]?[0-9]+)? {
    printf("Line %d: Number %s\n",line_number,yytext);
}

[a-zA-Z_][a-zA-Z0-9_]* {
    printf("Line %d: Identifier %s\n",line_number,yytext);
}

"=="|"+"|"-"|"*" {
    printf("Line %d: Operator %s\n",line_number,yytext);
}

"("|")"|"{"|"}"|";" {
    printf("Line %d: Punctuation %s\n",line_number,yytext);
}

"[$@#]" {
    printf("Line %d: Special %s\n", line_number,yytext);
}

\"([^\"\\]|\\.)*\" {
    printf("Line %d: String %s\n",line_number,yytext);
}

\n { line_number++; }

. {
    printf("Line %d: ERROR %s\n",line_number,yytext);
}

%%

int main() {
    yylex();
    return 0;
}
