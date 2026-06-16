import java_cup.runtime.Symbol;

%%

%class Scanner
%cupsym sym
%cup
%unicode
%line
%column
%public

%{
  private ListaErros listaErros;

  public Scanner(java.io.FileReader in, ListaErros listaErros) {
    this(in);
    this.listaErros = listaErros;
  }

  public ListaErros getListaErros() { return listaErros; }

  public void defineErro(int linha, int coluna, String texto) {
    listaErros.defineErro(linha, coluna, texto);
  }

  private Symbol criaSimbolo(int code, Object value) {
    return new Symbol(code, yyline, yycolumn, value);
  }

  private Symbol criaSimbolo(int code) {
    return new Symbol(code, yyline, yycolumn, null);
  }
%}

FimdeLinha = \r|\n|\r\n
Espaco     = {FimdeLinha} | [ \t]
Inteiro    = 0 | [1-9][0-9]*
OpMais     = "+"
OpMenos    = "-"
OpMult     = "*"
OpDiv      = "/"
PtoVirg    = ";"
OpMaior    = ">"
OpMenor    = "<"
OpMaiorIgual = ">="
OpMenorIgual = "<="
OpIgualIgual = "=="
OpDiferente  = "!="
KwIf       = "if"
KwElse     = "else"
KwWhile    = "while"
abrePar    = "("
fechaPar   = ")"
abreChave  = "{"
fechaChave = "}"

%%

{Espaco}       { /* despreza */ }
{Inteiro}      { double aux = Double.parseDouble(yytext());
                 return criaSimbolo(sym.NUMBER, Double.valueOf(aux)); }
{OpMais}       { return criaSimbolo(sym.MAIS); }
{OpMenos}      { return criaSimbolo(sym.MENOS); }
{PtoVirg}      { return criaSimbolo(sym.PTVIRG); }
{OpMult}       { return criaSimbolo(sym.MULT); }
{OpDiv}        { return criaSimbolo(sym.DIV); }
{OpMaior}      { return criaSimbolo(sym.MAIOR); }
{OpMenor}      { return criaSimbolo(sym.MENOR); }
{OpMaiorIgual} { return criaSimbolo(sym.MAIORIGUAL); }
{OpMenorIgual} { return criaSimbolo(sym.MENORIGUAL); }
{OpIgualIgual} { return criaSimbolo(sym.IGUALIGUAL); }
{OpDiferente}  { return criaSimbolo(sym.DIF); }
{KwIf}         { return criaSimbolo(sym.KW_IF); }
{KwElse}       { return criaSimbolo(sym.KW_ELSE); }
{KwWhile}      { return criaSimbolo(sym.KW_WHILE); }
{abrePar}      { return criaSimbolo(sym.ABREPAR); }
{fechaPar}     { return criaSimbolo(sym.FECHAPAR); }
{abreChave}    { return criaSimbolo(sym.ABRECHAVE); }
{fechaChave}   { return criaSimbolo(sym.FECHACHAVE); }
.|\n           { /* erro */
                 this.defineErro(yyline, yycolumn, "Lexico - Simbolo desconhecido:" + yytext()); }
