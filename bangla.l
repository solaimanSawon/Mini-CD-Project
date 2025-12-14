%{
#include "bangla.tab.h"
#include <string.h>
%}

%%

"soman"         { return ASSIGN; }
"ni"|";"        { return SEMICOLON; }  /* FIX: Matches BOTH 'ni' and ';' */
"bad dao"       { return SUBTRACT; }
"jug dao"       { return ADD; }
"gun dao"       { return MULTIPLY; }
"barai dao"     { return INCREMENT; }
"the"           { return FROM; }
"er man"        { return OF_VAL; }
"holi"          { return IF; }
"na holi"       { return ELSE; }
"rakho"         { return KEEP; }

[a-zA-Z]        { yylval.id = yytext[0]; return VAR; }
[0-9]+          { yylval.num = atoi(yytext); return NUMBER; }
[ \t\n]         ; 
.               { return yytext[0]; }

%%

int yywrap() { return 1; }
