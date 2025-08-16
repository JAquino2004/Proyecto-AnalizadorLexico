package proyecto;
import static proyecto.Tokens.*;

%%
%class Lexer
%type Tokens

L         = [a-zA-Z_]+
D         = [0-9]+
espacio   = [ \t\r\n]+
STRING   = \"([^\"\\]|\\.)*\"

%{
    public String lexeme;
%}

%%
"int"       { lexeme = yytext(); return Reservadas; }
"float"     { lexeme = yytext(); return Reservadas; }
"double"    { lexeme = yytext(); return Reservadas; }
"char"      { lexeme = yytext(); return Reservadas; }
"void"      { lexeme = yytext(); return Reservadas; }
"if"        { lexeme = yytext(); return Reservadas; }
"else"      { lexeme = yytext(); return Reservadas; }
"while"     { lexeme = yytext(); return Reservadas; }
"for"       { lexeme = yytext(); return Reservadas; }
"return"    { lexeme = yytext(); return Reservadas; }
"class"     { lexeme = yytext(); return Reservadas; }
"struct"    { lexeme = yytext(); return Reservadas; }
"namespace" { lexeme = yytext(); return Reservadas; }
"using"     { lexeme = yytext(); return Reservadas; }
"public"    { lexeme = yytext(); return Reservadas; }
"private"   { lexeme = yytext(); return Reservadas; }
"protected" { lexeme = yytext(); return Reservadas; }


{espacio} { /* Ignorar */ }
"//".*    { /* Ignorar */ }
"#include".* { /* Ignorar */ }

"="       { lexeme = yytext(); return Igual; }
"+"       { lexeme = yytext(); return Suma; }
"-"       { lexeme = yytext(); return Resta; }
"*"       { lexeme = yytext(); return Multiplicacion; }
"/"       { lexeme = yytext(); return Division; }
"^"       { lexeme = yytext(); return Potencia; }

";"       { lexeme = yytext(); return PuntoComa; }
"("       { lexeme = yytext(); return ParIzq; }
")"       { lexeme = yytext(); return ParDer; }
"<<"  { lexeme = yytext(); return Insercion; }
">>"  { lexeme = yytext(); return Extraccion; }
"::"  { lexeme = yytext(); return OperadorScope; }
":"  { lexeme = yytext(); return DosPuntos; }
"{"  { lexeme = yytext(); return LlaveIzquierda; }
"}"  { lexeme = yytext(); return LlaveDerecha; }
","  { lexeme = yytext(); return Coma; }

-?{D}+(\.{D}+)?   { lexeme = yytext(); return Numero; }
{L}({L}|{D})*    { lexeme = yytext(); return Identificador; }
{STRING} { lexeme = yytext(); return Literal; }


.                { return ERROR; }