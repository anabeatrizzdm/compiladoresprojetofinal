import java_cup.runtime.Symbol;

%%

%class Scanner
%unicode
%cup
%line
%column
%public

%{
  public Scanner(java.io.InputStream in) {
    this(new java.io.InputStreamReader(in,
      java.nio.charset.Charset.forName("UTF-8")));
  }
%}

digito   = [0-9]
letra    = [a-zA-Z_]
digitos  = [0-9]+("."[0-9]+)?
ident    = {letra}({letra}|{digito})*

fimdeLinha = \r|\n|\r\n
espaco     = {fimdeLinha} | [ \t\f]

%%

{digitos} {
  double aux = Double.parseDouble(yytext());
  return new Symbol(sym.NUMBER, Double.valueOf(aux));
}

"program" { return new Symbol(sym.KW_PROGRAM); }
"int"     { return new Symbol(sym.KW_INT); }
"float"   { return new Symbol(sym.KW_FLOAT); }
"String"  { return new Symbol(sym.KW_STRING); }
"if"      { return new Symbol(sym.KW_IF); }
"else"    { return new Symbol(sym.KW_ELSE); }
"while"   { return new Symbol(sym.KW_WHILE); }

{ident} { return new Symbol(sym.IDENT, yytext()); }

"+"  { return new Symbol(sym.MAIS); }
"-"  { return new Symbol(sym.MENOS); }
"*"  { return new Symbol(sym.MULT); }
"/"  { return new Symbol(sym.DIV); }
"%"  { return new Symbol(sym.MOD); }
"="  { return new Symbol(sym.IGUAL); }
"("  { return new Symbol(sym.ABRE_PARENT); }
")"  { return new Symbol(sym.FECHA_PARENT); }
"{"  { return new Symbol(sym.ABRE_CHAVE); }
"}"  { return new Symbol(sym.FECHA_CHAVE); }
"["  { return new Symbol(sym.ABRE_COLCH); }
"]"  { return new Symbol(sym.FECHA_COLCH); }
","  { return new Symbol(sym.VIRG); }
"."  { return new Symbol(sym.PTO); }
";"  { return new Symbol(sym.PTVIRG); }

{espaco} { /* ignora */ }

[^] {
  System.err.println("Caractere invalido: " + yytext() + " (linha " + yyline + ")");
}
