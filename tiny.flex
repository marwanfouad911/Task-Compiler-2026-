/******************************/
/* File: tiny.flex            */
/* Lex specification for      */
/* C-Minus (adapted from TINY)*/
/******************************/

%{
#include "globals.h"
#include "util.h"
#include "scan.h"
#include "util.c"
/* lexeme of identifier or reserved word */
char tokenString[MAXTOKENLEN+1];
%}

digit       [0-9]
number      {digit}+
letter      [a-zA-Z]
identifier  {letter}+
newline     \n
whitespace  [ \t\r]+

/* This tells flex to read only one input file */
%option noyywrap

%%

"if"            {return IF;}
"else"          {return ELSE;}
"int"           {return INT;}
"return"        {return RETURN;}
"void"          {return VOID;}
"while"         {return WHILE;}
"=="            {return EQ;}
"!="            {return NE;}
"<="            {return LE;}
">="            {return GE;}
"<"             {return LT;}
">"             {return GT;}
"="             {return ASSIGN;}
"+"             {return PLUS;}
"-"             {return MINUS;}
"*"             {return TIMES;}
"/"             {return OVER;}
"("             {return LPAREN;}
")"             {return RPAREN;}
"["             {return LBRACKET;}
"]"             {return RBRACKET;}
"{"             {return LBRACE;}
"}"             {return RBRACE;}
";"             {return SEMI;}
","             {return COMMA;}
{number}        {return NUM;}
{identifier}    {return ID;}
{newline}       {lineno++;}
{whitespace}    {/* skip whitespace */}
"/*"            { /* skip the comment, it ends at the first */
                  int c;
                  int done = FALSE;
                  while (!done)
                  { c = input();
                    if (c == EOF || c == 0) break;  /* unterminated comment */
                    if (c == '\n') lineno++;
                    if (c == '*')
                    { while ((c = input()) == '*');
                      if (c == '/') done = TRUE;
                      else if (c == '\n') lineno++;
                      else if (c == EOF || c == 0) break;
                    }
                  }
                }
.               {return ERROR;}

%%

TokenType getToken(void)
{ static int firstTime = TRUE;
  TokenType currentToken;
  if (firstTime)
  { firstTime = FALSE;
    lineno++;
    yyin = fopen("tiny.txt", "r");
    yyout = fopen("result.txt","w+");
    listing = yyout;
  }
  currentToken = yylex();
  strncpy(tokenString,yytext,MAXTOKENLEN);
  tokenString[MAXTOKENLEN] = '\0';

  fprintf(listing,"\t%d: ",lineno);
  printToken(currentToken,tokenString);

  return currentToken;
}

int main()
{
	printf("welcome to the flex scanner: ");
	while(getToken())
	{
		printf("a new token has been detected...\n");
	}
	return 1;
}
