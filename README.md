# C-Minus Lexical Analyzer (FLEX) - adapted from the TINY project

CS352 Compiler Design, Misr University for Science & Technology.

The TINY scanner (`tiny.flex`) was changed so it recognizes the C-Minus language.
The scanner reads `tiny.txt` (a C-Minus sample program) and writes the stream of
tokens to `result.txt`, one token per line with its line number.

## Files
- `tiny.flex`  : lex specification for C-Minus (the main file)
- `GLOBALS.H`  : TokenType with the C-Minus tokens
- `UTIL.C`, `UTIL.H` : printToken and the other TINY utilities
- `SCAN.H`     : scanner interface (unchanged)
- `tiny.txt`   : input, an example C-Minus program
- `result.txt` : output, the token stream for `tiny.txt`

## C-Minus tokens
- Reserved words: `if else int return void while`
- `ID` = letters, `NUM` = digits
- Symbols: `+ - * / < <= > >= == != = ; , ( ) [ ] { }`
- Comments `/* ... */` are skipped (line numbers still count). An unterminated
  comment is skipped up to the end of the file, like in TINY.
- Any other character gives an `ERROR` token.

## Build and run
`UTIL.C` is included inside `tiny.flex`, so only `lex.yy.c` is compiled.
Keep all files in one folder, with `tiny.txt` next to the executable.

With win_flex:

    win_flex tiny.flex          (creates lex.yy.c)
    gcc lex.yy.c -o scanner     (or compile lex.yy.c in Visual Studio / cl)
    scanner.exe                 (creates result.txt)

With plain flex (Linux/MinGW): `flex tiny.flex`, then `gcc lex.yy.c -o scanner`, then `./scanner`.

On Linux the include names are lowercase, so copy `GLOBALS.H`, `UTIL.H`,
`SCAN.H`, `UTIL.C` to `globals.h`, `util.h`, `scan.h`, `util.c` first.

## Expected output
Running on the included `tiny.txt` gives the `result.txt` in this folder,
ending with `31: EOF`.
