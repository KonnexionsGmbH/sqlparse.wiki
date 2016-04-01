@ECHO OFF

REM Parameters: sqlparse.wiki_home sed_home pandoc_home

SET sqlparse.wiki_home=%1
SET sed_home=%2
SET pandoc_home=%3

IF "%1" == "" (
   SET sqlparse.wiki_home=%HOME_SQLPARSE.WIKI%
)

IF "%2" == "" (
   SET sed_home=%HOME_SED%
)

IF "%3" == "" (
   SET pandoc_home=%HOME_PANDOC%
)

REM HTML ---> MD converting options
ECHO ------------------------------------------
ECHO Starting converting HTML to MD
ECHO ------------------------------------------
ECHO Pandoc home        : %pandoc_home%
ECHO sed home           : %sed_home%
ECHO sqlparse.wiki home : %sqlparse.wiki_home%
ECHO ------------------------------------------

REM Converting the HTML document to MD format
%pandoc_home%\pandoc.exe "%HOME_SQLPARSE.WIKI%\Railroad Diagram.html" -o "%HOME_SQLPARSE.WIKI%\Railroad Diagram.md" --parse-raw

REM Replacing HTML specific features by Markup features
%sed_home%\sed.exe --in-place -f "%HOME_SQLPARSE.WIKI%\diagram.sed" "%HOME_SQLPARSE.WIKI%\Railroad Diagram.md"
del sed*
