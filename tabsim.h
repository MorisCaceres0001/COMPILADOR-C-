#include <stdlib.h> /* for atoi */
#include <stdio.h>
#include <string.h>

extern int level;
extern int numBucle; 

// Tipos de datos soportados
typedef enum {
	TIPO_INT,
	TIPO_STRING,
	TIPO_BOOL,
	TIPO_FLOAT
} TipoDato;

// Union para almacenar diferentes tipos de valores
typedef union {
	int valor_int;
	char valor_string[100];
	int valor_bool;  // 0 o 1
	float valor_float;
} ValorSimbolo;

typedef struct _simbolo {
	struct _simbolo * sig;
	char nombre [20];
	TipoDato tipo;
	ValorSimbolo valor;
	int scope;
} simbolo;


 simbolo * crear();
 void insertar(simbolo **, simbolo *);
 void eliminar(simbolo **);
 void eliminarBloque(simbolo **);
 simbolo *buscar(simbolo *, char[]);
 simbolo *buscarEnBloque(simbolo *, char[], int);
 void entrarBloque();
 void salirBloque();
 void imprimir(simbolo * );
