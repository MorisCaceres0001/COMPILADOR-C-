%{
#include "tabsim.h"
#include "y.tab.h"
#include <string.h>
simbolo *t;
//int yylineno = 1;
%}
com   ("//")((.)*)([\n])
%%
"#include"	{return INCLUDE;}
"<iostream>"	{return IOSTREAM;}
"using"		{return USING;}
"namespace"	{return NAMESPACE;}
"std"		{return STD;}
"cout"		{return COUT;}
"endl"		{return ENDL;}
"<<"		{return DIAM;}	
"exit"		{return EXIT_COMMAND;} 
"{"		{entrarBloque();return INICIO;}  
"}"		{salirBloque();eliminarBloque(&t);return FINAL;} 
"int"		{return INTEGER;}
"string"	{return STRING;}
"float"		{return FLOAT;}
"bool"		{return BOOLEAN;}
"main"		{return RESERVADA;}
"return"	{return RETURN;}
"if"		{return IF;}
"else"		{return ELSE;}
"while"		{return WHILE;}
"=="		{return COMP;}
{com}		;
[0-9]+		{
		yylval.numero = atoi(yytext);
		return NUMERO;
		}
[-+()=/*;,]	{ return *yytext; }	/* operadores */ 
[a-zA-Z][a-zA-Z0-9]*	{				
				yylval.ptr_simbolo=(simbolo *) malloc(sizeof(simbolo));
				strcpy(yylval.ptr_simbolo->nombre,yytext); 
				yylval.ptr_simbolo->scope=level;				     
				return ID;
			}
[ \t]       	; /* espacios en blanco */
[\n]		{yylineno++;}
.		yyerror("caracter no valido");
%%
int yywrap(void) {
    return 1;
}
