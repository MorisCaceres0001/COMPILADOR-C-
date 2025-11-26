%{
#include "tabsim.c"
void yyerror(char *);
int yylex(void);
extern simbolo *t;
%}
%union 	{
	int numero;
	simbolo * ptr_simbolo;
	int resultado_booleano;
	int tipo_dato;
	}
%start programa		
%token <numero> NUMERO
%token <ptr_simbolo> ID
%token <tipo_dato> INTEGER STRING FLOAT BOOLEAN
%type <numero> expr sentencia sentencias
%type <resultado_booleano> compare
%type <tipo_dato> tipo
%token COUT DIAM ENDL EXIT_COMMAND FINAL INICIO RESERVADA RETURN INCLUDE USING NAMESPACE STD IOSTREAM IF ELSE COMP WHILE
%left '+' '-'
%left '*' '/'
%%
programa: 
		includes
		RESERVADA '(' ')' 
		INICIO
			sentencias  return 
		FINAL	{;}
		|error ';'	{ yyerrok;}
		;
return:		RETURN NUMERO ';'		{;}
		;
includes:
		/* cadena vacía */
    		| includes include
    		;
include:	INCLUDE IOSTREAM USING NAMESPACE STD ';' {;}
    		;

decl:
		tipo ID	{
				simbolo *s = buscarEnBloque(t, $2->nombre, level);		     
				if (s==NULL){
					$2->tipo = $1;
					switch($1) {
						case TIPO_INT:
							$2->valor.valor_int = 0;
							break;
						case TIPO_STRING:
							strcpy($2->valor.valor_string, "");
							break;
						case TIPO_BOOL:
							$2->valor.valor_bool = 0;
							break;
						case TIPO_FLOAT:
							$2->valor.valor_float = 0.0;
							break;
					}
					insertar(&t, $2);
				}
			}
		;
tipo:
		INTEGER		{ $$ = TIPO_INT; }
		|STRING		{ $$ = TIPO_STRING; }
		|FLOAT		{ $$ = TIPO_FLOAT; }
		|BOOLEAN	{ $$ = TIPO_BOOL; }
		;
sentencias: /* cadena vacia */				{;}
		| sentencias sentencia ';'		{;}
		;
sentencia: 
		expr			{ printf("%d\n", $1); }
		| EXIT_COMMAND		{ exit(EXIT_SUCCESS);}
		| decl			{;}
		| IF '(' compare ')' INICIO sentencias FINAL 
			{	
				printf("✓ IF: condicion %s\n", $3 ? "VERDADERA" : "FALSA");
			}
		| IF '(' compare ')' INICIO sentencias FINAL ELSE INICIO sentencias FINAL
			{
				printf("✓ IF-ELSE: rama %s\n", $3 ? "IF" : "ELSE");
			}
		| WHILE '(' expr ')' INICIO sentencias FINAL 
			{
				printf("✓ WHILE: iteraciones=%d\n", $3);
			}
		| ID '=' expr		{ 
						$$ = $3;
						simbolo *s = buscar(t, $1->nombre);
						if (s != NULL) {
							s->valor.valor_int = $3;
						}
					}
		| COUT DIAM expr DIAM ENDL	
						{ 
							printf("%d\n", $3); 
						}
		;

compare:
	expr COMP expr	{
				int val1 = $1;
				int val2 = $3;
				$$ = (val1 == val2) ? 1 : 0;
				printf("  [%d == %d => %s]\n", val1, val2, $$ ? "true" : "false");
			}
			;

expr:
        NUMERO	       	    { $$ = $1;}
        | ID                { 
        			simbolo *s = buscar(t, $1->nombre);
        			$$ = (s != NULL) ? s->valor.valor_int : 0;
        		}		
        | expr '+' expr     { $$ = $1 + $3; }
        | expr '-' expr     { $$ = $1 - $3; }
        | expr '*' expr     { $$ = $1 * $3; }
        | expr '/' expr     { $$ = ($3 != 0) ? ($1 / $3) : 0; }
	| '(' expr ')'      { $$ = $2; }
        ;				
		
%%
void yyerror(char *s)
{
	extern int yylineno;
	extern char *yytext;
	
	printf("ERROR: %s en simbolo \"%s\" en linea %d \n",s,yytext,yylineno); 
}
void main()
{ 
	t = crear();
	level = 0;
	yyparse();
	printf("\n=== TABLA DE SIMBOLOS ===\n");
	imprimir(t);
}
