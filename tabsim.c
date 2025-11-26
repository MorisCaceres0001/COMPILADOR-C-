 #include "tabsim.h"
 
 int level = 0;
 int numBucle = 0;
 
 simbolo * crear() {
	return NULL;
 };
 void insertar(simbolo **pT, simbolo *s) {
	s->sig = (*pT);	//el siguiente de "s" apunta al actual(top)
	(*pT) = s;	//el actual ahora es "s"(simbolo insertado)
 };
 
 void eliminar(simbolo **pT) {
	simbolo *s = (*pT);	//guardamos el actual en s
	(*pT) = s->sig;		//ahora el actual es el siguiente
	free(s);		//liberamos s
 };
 
 void eliminarBloque(simbolo **pT) {
	if (*pT == NULL) return;  // Tabla vacía, no hay nada que eliminar
	
	simbolo *s = (*pT);
	int l = s->scope;
	while (s != NULL && s->scope == l) {	//elimina mientras este en el mismo nivel
		simbolo *temp = s;
		(*pT) = s->sig;
		s = s->sig;
		free(temp);  // Liberar la memoria
	}	
 };
 
 simbolo *buscar(simbolo *t, char nombre[20]){
	if (t == NULL || nombre == NULL) return NULL;
	while ( (t != NULL) && (strcmp(nombre, t->nombre)) )
		t = t->sig;
	return (t);
 };
 
 simbolo *buscarEnBloque(simbolo *t, char nombre[20], int scope){
	if (t == NULL || nombre == NULL) return NULL;
	
	while (t != NULL){
		if (strcmp(nombre, t->nombre)==0){
			if (t->scope==scope)
				return t;
			else
				return NULL;
		}
		else{t=t->sig;}			
		}
	return (t);
 };
 
 void entrarBloque(){
	level++;
 }
 
 void salirBloque(){
	level--;
 }
 
 void imprimir(simbolo * t) {
	while (t != NULL) {
		printf("%s: ", t->nombre);
		switch(t->tipo) {
			case TIPO_INT:
				printf("int = %d", t->valor.valor_int);
				break;
			case TIPO_STRING:
				printf("string = \"%s\"", t->valor.valor_string);
				break;
			case TIPO_BOOL:
				printf("bool = %s", t->valor.valor_bool ? "true" : "false");
				break;
			case TIPO_FLOAT:
				printf("float = %f", t->valor.valor_float);
				break;
		}
		printf(", scope=%d\n", t->scope);
		t = t->sig;
	}
};
