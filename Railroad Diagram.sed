@ECHO OFF

REM Parameters: sqlparse.wiki_home gnuwin32_home pandoc_home

SET sqlparse.wiki_home=%1
SET gnuwin32_home=%2
SET pandoc_home=%3

IF "%1" == "" (
   SET sqlparse.wiki_home=%HOME_SQLPARSE.WIKI%
)

IF "%2" == "" (
   SET gnuwin32_home=%HOME_GNUWIN32%
)

IF "%3" == "" (
   SET pandoc_home=%HOME_PANDOC%
)

REM HTML ---> MD converting options
ECHO ------------------------------------------
ECHO Starting converting HTML to MD
ECHO ------------------------------------------
ECHO GnuWin32 home      : %gnuwin32_home%
ECHO Pandoc home        : %pandoc_home%
ECHO sqlparse.wiki home : %sqlparse.wiki_home%
ECHO ------------------------------------------

REM Converting the HTML document to MD format
%pandoc_home%/pandoc.exe "%HOME_SQLPARSE.WIKI%\Railroad Diagram.html" -o "%HOME_SQLPARSE.WIKI%\Railroad Diagram.md" --parse-raw

REM Converting the HTML document to MD format
%gnuwin32_home&/bin/sed.exe
