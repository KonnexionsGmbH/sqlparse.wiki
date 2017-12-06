# sqlparse - LALR grammar based SQL Parser

[![Build Status](https://travis-ci.org/K2InformaticsGmbH/sqlparse.svg?branch=master)](https://travis-ci.org/K2InformaticsGmbH/sqlparse)

### The documentation consists of the following parts:

1. [Syntax Diagram:](https://github.com/K2InformaticsGmbH/sqlparse/wiki/Syntax-Diagram) shows the syntax diagrams fitting the implemented SQL language level.
2. [Testing:](https://github.com/K2InformaticsGmbH/sqlparse/wiki/Testing) gives a general overview of the test facility.
3. [Testing with Common Test:](https://github.com/K2InformaticsGmbH/sqlparse/wiki/Testing-with-Common-Test) gives a more detailed description of the usage of the applied Common Test environment.
4. [Testing with Eunit:](https://github.com/K2InformaticsGmbH/sqlparse/wiki/Testing-with-EUnit) gives a more detailed description of the usage of the applied Eunit test environment.
5. [Normalisation Features:](https://github.com/K2InformaticsGmbH/sqlparse/wiki/Normalisation-Features) gives a detailed description of the applied language normalisation features.
6. [Release Notes:](https://github.com/K2InformaticsGmbH/sqlparse/wiki/Release-Notes) details the corrections, changes or enhancements made to a specific version.

### Worth mentioning deviations from the Oracle SQL standard:

#### DROP INDEX

**sqlparse**

    drop_index_def ::= ( 'DROP' 'INDEX' ( index_name )? 'FROM' table )
                     | ( 'DROP' 'INDEX' index_name )
    
**Oracle**   
![](https://docs.oracle.com/database/122/SQLRF/img/drop_index.gif)



#### DROP TABLE

**sqlparse**

    drop_table_def ::= 'DROP' ( NAME )? 'TABLE' ( 'IF' 'EXISTS' )? ( table ( ',' table )* ) ( 'RESTRICT' | 'CASCADE' )?

**Oracle**   
![](https://docs.oracle.com/database/122/SQLRF/img/drop_table.gif)
