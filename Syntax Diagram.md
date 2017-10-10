## sql\_list: ##

![](diagram/sql_list.png)

<map name="sql_list.map">
<area shape="rect" coords="69,17,153,49" href="#cursor_def" title="cursor_def">
<area shape="rect" coords="69,61,233,93" href="#manipulative_statement" title="manipulative_statement">
<area shape="rect" coords="69,105,175,137" href="#procedure_call" title="procedure_call">
<area shape="rect" coords="69,149,135,181" href="#schema" title="schema">
<area shape="rect" coords="475,193,563,225" href="#name_label" title="name_label">
<area shape="rect" coords="687,49,775,81" href="#name_label" title="name_label">
</map>

````sql

    sql_list ::= ( ( cursor_def | manipulative_statement | procedure_call | schema | 'WHENEVER' ( 'NOT' 'FOUND' | 'SQLERROR' ) ( 'GOTO' name_label | 'CONTINUE' ) ) ';' ( name_label ';' )? )+

````

</p>
no references


## cursor\_def: ##

![](diagram/cursor_def.png)

<map name="cursor_def.map">
<area shape="rect" coords="131,1,229,33" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="413,1,495,33" href="#query_exp" title="query_exp">
<area shape="rect" coords="535,33,653,65" href="#order_by_clause" title="order_by_clause">
</map>

````sql

    cursor_def
             ::= 'DECLARE' name_cursor 'CURSOR' 'FOR' query_exp order_by_clause?

````

</p>
referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

## order\_by\_clause: ##

![](diagram/order_by_clause.png)

<map name="order_by_clause.map">
<area shape="rect" coords="193,45,297,77" href="#ordering_spec" title="ordering_spec">
</map>

````sql

    order_by_clause
             ::= 'ORDER' 'BY' ordering_spec ( ',' ordering_spec )*

````

</p>
referenced by:

-   [cursor\_def](#cursor_def "cursor_def")
-   [table\_exp](#table_exp "table_exp")

</p>

## ordering\_spec: ##

![](diagram/ordering_spec.png)

<map name="ordering_spec.map">
<area shape="rect" coords="49,45,133,77" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    ordering_spec
             ::= scalar_exp ( 'ASC' | 'DESC' )? ( ',' scalar_exp ( 'ASC' | 'DESC' )? )*

````

</p>
referenced by:

-   [order\_by\_clause](#order_by_clause "order_by_clause")

</p>

## query\_exp: ##

![](diagram/query_exp.png)

<map name="query_exp.map">
<area shape="rect" coords="49,165,139,197" href="#query_term" title="query_term">
</map>

````sql

    query_exp
             ::= query_term ( ( 'ALL'? 'UNION' | 'INTERSECT' | 'MINUS' ) query_term )*

````

</p>
referenced by:

-   [all\_or\_anyin\_predicate](#all_or_anyin_predicate "all_or_anyin_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [cursor\_def](#cursor_def "cursor_def")
-   [existence\_test](#existence_test "existence_test")
-   [fun\_arg](#fun_arg "fun_arg")
-   [in\_predicate](#in_predicate "in_predicate")
-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")
-   [query\_term](#query_term "query_term")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [select\_statement](#select_statement "select_statement")
-   [table\_ref](#table_ref "table_ref")

</p>

## query\_term: ##

![](diagram/query_term.png)

<map name="query_term.map">
<area shape="rect" coords="49,1,137,33" href="#query_spec" title="query_spec">
<area shape="rect" coords="95,45,177,77" href="#query_exp" title="query_exp">
</map>

````sql

    query_term
             ::= query_spec
               | '(' query_exp ')'

````

</p>
referenced by:

-   [query\_exp](#query_exp "query_exp")

</p>

## scalar\_exp: ##

![](diagram/scalar_exp.png)

<map name="scalar_exp.map">
<area shape="rect" coords="69,17,181,49" href="#scalar_sub_exp" title="scalar_sub_exp">
</map>

````sql

    scalar_exp
             ::= ( scalar_sub_exp '||' )*

````

</p>
referenced by:

-   [all\_or\_anyin\_predicate](#all_or_anyin_predicate "all_or_anyin_predicate")
-   [between\_predicate](#between_predicate "between_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [function\_ref](#function_ref "function_ref")
-   [in\_predicate](#in_predicate "in_predicate")
-   [like\_predicate](#like_predicate "like_predicate")
-   [ordering\_spec](#ordering_spec "ordering_spec")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")
-   [test\_for\_null](#test_for_null "test_for_null")

</p>

## query\_spec: ##

![](diagram/query_spec.png)

<map name="query_spec.map">
<area shape="rect" coords="379,1,533,33" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="647,33,773,65" href="#target_commalist" title="target_commalist">
<area shape="rect" coords="883,143,961,175" href="#table_exp" title="table_exp">
</map>

````sql

    query_spec
             ::= 'SELECT' 'HINT'? ( 'ALL' | 'DISTINCT' )? select_field_commalist ( 'INTO' target_commalist ( 'IN' 'NAME' )? )? table_exp

````

</p>
referenced by:

-   [insert\_statement](#insert_statement "insert_statement")
-   [query\_term](#query_term "query_term")
-   [view\_def](#view_def "view_def")

</p>

## target\_commalist: ##

![](diagram/target_commalist.png)

<map name="target_commalist.map">
<area shape="rect" coords="69,45,173,77" href="#name_column" title="name_column">
<area shape="rect" coords="69,89,211,121" href="#name_host_variable" title="name_host_variable">
<area shape="rect" coords="409,121,575,153" href="#name_indicator_variable" title="name_indicator_variable">
</map>

````sql

    target_commalist
             ::= ( name_column | name_host_variable ( 'INDICATOR'? name_indicator_variable )? ) ( ',' ( name_column | name_host_variable ( 'INDICATOR'? name_indicator_variable )? ) )*

````

</p>
referenced by:

-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [query\_spec](#query_spec "query_spec")

</p>

## scalar\_sub\_exp: ##

![](diagram/scalar_sub_exp.png)

<map name="scalar_sub_exp.map">
<area shape="rect" coords="49,1,101,33" href="#atom" title="atom">
<area shape="rect" coords="49,45,135,77" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,89,139,121" href="#function_ref" title="function_ref">
<area shape="rect" coords="159,133,209,165" href="#literal" title="literal">
<area shape="rect" coords="159,177,271,209" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="49,265,131,297" href="#query_exp" title="query_exp">
<area shape="rect" coords="95,309,207,341" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="49,353,161,385" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="279,353,391,385" href="#scalar_sub_exp" title="scalar_sub_exp">
</map>

````sql

    scalar_sub_exp
             ::= atom
               | column_ref
               | function_ref
               | ( '+' | '-' ) ( literal | scalar_sub_exp )
               | 'NULLX'
               | query_exp
               | '(' scalar_sub_exp ')'
               | scalar_sub_exp ( '+' | '-' | '*' | '/' | 'div' ) scalar_sub_exp

````

</p>
referenced by:

-   [scalar\_exp](#scalar_exp "scalar_exp")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## literal: ##

![](diagram/literal.png)

````sql

    literal  ::= '%STRING%'
               | '%INTNUMN%'
               | '%APPROXNUM%'

````

</p>
referenced by:

-   [atom](#atom "atom")
-   [column\_def](#column_def "column_def")
-   [fun\_arg](#fun_arg "fun_arg")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## atom: ##

![](diagram/atom.png)

<map name="atom.map">
<area shape="rect" coords="49,1,191,33" href="#name_host_variable" title="name_host_variable">
<area shape="rect" coords="389,33,555,65" href="#name_indicator_variable" title="name_indicator_variable">
<area shape="rect" coords="49,109,99,141" href="#literal" title="literal">
</map>

````sql

    atom     ::= name_host_variable ( 'INDICATOR'? name_indicator_variable )?
               | literal
               | 'USER'

````

</p>
referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [like\_predicate](#like_predicate "like_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## column\_ref: ##

![](diagram/column_ref.png)

<map name="column_ref.map">
<area shape="rect" coords="49,45,153,77" href="#name_column" title="name_column">
<area shape="rect" coords="257,209,361,241" href="#name_column" title="name_column">
<area shape="rect" coords="465,373,569,405" href="#name_column" title="name_column">
</map>

````sql

    column_ref
             ::= '%JSON%'
               | name_column ( '(' '+' ')' | '.' ( '*' | '%JSON%' | name_column ( '(' '+' ')' | '.' ( '*' | '%JSON%' | name_column ) )? ) )?

````

</p>
referenced by:

-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## function\_ref: ##

![](diagram/function_ref.png)

<map name="function_ref.map">
<area shape="rect" coords="335,177,419,209" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="503,1,587,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="367,1057,451,1089" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="89,1253,197,1285" href="#name_schema" title="name_schema">
<area shape="rect" coords="301,1253,411,1285" href="#name_package" title="name_package">
<area shape="rect" coords="495,1221,603,1253" href="#name_function" title="name_function">
<area shape="rect" coords="689,1221,755,1253" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="211,1341,277,1373" href="#fun_arg" title="fun_arg">
</map>

````sql

    function_ref
             ::= ( ( ( 'MEDIAN' | 'STDDEV_POP' | 'STDDEV_SAMP' | 'VAR_SAMP' ) '(' | ( 'CORR' | 'COVAR_POP' | 'COVAR_SAMP' | 'REGR_AVGX' | 'REGR_AVGY' | 'REGR_COUNT' | 'REGR_INTERCEPT' | 'REGR_R2' | 'REGR_SLOPE' | 'REGR_SXX' | 'REGR_SXY' | 'REGR_SYY' ) '(' scalar_exp ',' | ( 'AVG' | 'MAX' | 'MIN' | 'STDDEV' | 'SUM' | 'VAR_POP' | 'VARIANCE' ) '(' ( 'ALL' | 'DISTINCT' )? ) scalar_exp | 'COUNT' '(' ( '*' | ( 'ALL' | 'DISTINCT' )? scalar_exp ) | ( name_schema '.' )? ( name_package '.' )? name_function '(' fun_arg ( ',' fun_arg )* ) ')'
               | 'FUNS' ( '(' fun_arg ( ',' fun_arg )* ')' )?

````

</p>
referenced by:

-   [column\_def](#column_def "column_def")
-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [procedure\_call](#procedure_call "procedure_call")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## select\_field\_commalist: ##

![](diagram/select_field_commalist.png)

<map name="select_field_commalist.map">
<area shape="rect" coords="69,89,185,121" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="323,121,409,153" href="#name_alias" title="name_alias">
<area shape="rect" coords="69,197,203,229" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="69,241,189,273" href="#search_condition" title="search_condition">
</map>

````sql

    select_field_commalist
             ::= ( '*' | case_when_exp ( 'AS'? name_alias )? | scalar_opt_as_exp | search_condition ) ( ',' ( '*' | case_when_exp ( 'AS'? name_alias )? | scalar_opt_as_exp | search_condition ) )*

````

</p>
referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [insert\_statement](#insert_statement "insert_statement")
-   [outer\_join](#outer_join "outer_join")
-   [query\_spec](#query_spec "query_spec")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</p>

## case\_when\_exp: ##

![](diagram/case_when_exp.png)

<map name="case_when_exp.map">
<area shape="rect" coords="95,1,211,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="143,99,277,131" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="417,67,537,99" href="#search_condition" title="search_condition">
<area shape="rect" coords="631,67,765,99" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="897,99,1031,131" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

````sql

    case_when_exp
             ::= '(' case_when_exp ')'
               | 'CASE' scalar_opt_as_exp? ( 'WHEN' search_condition 'THEN' scalar_opt_as_exp )+ ( 'ELSE' scalar_opt_as_exp )? 'END'

````

</p>
referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")

</p>

## scalar\_opt\_as\_exp: ##

![](diagram/scalar_opt_as_exp.png)

<map name="scalar_opt_as_exp.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="251,33,337,65" href="#name_alias" title="name_alias">
<area shape="rect" coords="561,33,645,65" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="783,65,869,97" href="#name_alias" title="name_alias">
</map>

````sql

    scalar_opt_as_exp
             ::= scalar_exp ( 'AS'? name_alias )? ( '%COMPARISON%' scalar_exp ( 'AS'? name_alias )? )?

````

</p>
referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [insert\_statement](#insert_statement "insert_statement")
-   [scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</p>

## table\_exp: ##

![](diagram/table_exp.png)

<map name="table_exp.map">
<area shape="rect" coords="147,45,219,77" href="#table_ref" title="table_ref">
<area shape="rect" coords="147,89,233,121" href="#join_clause" title="join_clause">
<area shape="rect" coords="193,133,279,165" href="#join_clause" title="join_clause">
<area shape="rect" coords="493,77,613,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="673,77,845,109" href="#hierarchical_query_clause" title="hierarchical_query_clause">
<area shape="rect" coords="231,219,387,251" href="#column_ref_commalist" title="column_ref_commalist">
<area shape="rect" coords="541,219,661,251" href="#search_condition" title="search_condition">
<area shape="rect" coords="721,219,839,251" href="#order_by_clause" title="order_by_clause">
</map>

````sql

    table_exp
             ::= 'FROM' ( table_ref | join_clause | '(' join_clause ')' ) ( ',' ( table_ref | join_clause | '(' join_clause ')' ) )* ( 'WHERE' search_condition )? hierarchical_query_clause? ( 'GROUP' 'BY' column_ref_commalist )? ( 'HAVING' search_condition )? order_by_clause?

````

</p>
referenced by:

-   [query\_spec](#query_spec "query_spec")

</p>

## from\_commalist: ##

![](diagram/from_commalist.png)

<map name="from_commalist.map">
<area shape="rect" coords="69,45,141,77" href="#table_ref" title="table_ref">
<area shape="rect" coords="69,89,155,121" href="#join_clause" title="join_clause">
<area shape="rect" coords="115,133,201,165" href="#join_clause" title="join_clause">
</map>

````sql

    from_commalist
             ::= ( table_ref | join_clause | '(' join_clause ')' ) ( ',' ( table_ref | join_clause | '(' join_clause ')' ) )*

````

</p>
no references


## hierarchical\_query\_clause: ##

![](diagram/hierarchical_query_clause.png)

<map name="hierarchical_query_clause.map">
<area shape="rect" coords="209,1,329,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="351,77,471,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="671,1,791,33" href="#search_condition" title="search_condition">
</map>

````sql

    hierarchical_query_clause
             ::= ( 'START' 'WITH' search_condition 'CONNECT' 'BY' 'NOCYCLE'? | 'CONNECT' 'BY' 'NOCYCLE'? search_condition 'START' 'WITH' ) search_condition

````

</p>
referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

## search\_condition: ##

![](diagram/search_condition.png)

<map name="search_condition.map">
<area shape="rect" coords="69,1,189,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="337,1,457,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="95,133,215,165" href="#search_condition" title="search_condition">
<area shape="rect" coords="49,177,123,209" href="#predicate" title="predicate">
</map>

````sql

    search_condition
             ::= ( search_condition ( 'OR' | 'AND' ) | 'NOT' ) search_condition
               | '(' search_condition ')'
               | predicate

````

</p>
referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [column\_def](#column_def "column_def")
-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")
-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")
-   [search\_condition](#search_condition "search_condition")
-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_exp](#table_exp "table_exp")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</p>

## column\_ref\_commalist: ##

![](diagram/column_ref_commalist.png)

<map name="column_ref_commalist.map">
<area shape="rect" coords="69,45,155,77" href="#column_ref" title="column_ref">
<area shape="rect" coords="69,89,159,121" href="#function_ref" title="function_ref">
</map>

````sql

    column_ref_commalist
             ::= ( column_ref | function_ref ) ( ',' ( column_ref | function_ref ) )*

````

</p>
referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

## fun\_arg: ##

![](diagram/fun_arg.png)

<map name="fun_arg.map">
<area shape="rect" coords="95,1,161,33" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="49,45,139,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="49,89,135,121" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,133,115,165" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="329,133,395,165" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="213,441,299,473" href="#name_alias" title="name_alias">
<area shape="rect" coords="159,485,225,517" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="159,529,209,561" href="#literal" title="literal">
<area shape="rect" coords="49,617,101,649" href="#atom" title="atom">
<area shape="rect" coords="49,661,131,693" href="#query_exp" title="query_exp">
</map>

````sql

    fun_arg  ::= '(' fun_arg ')'
               | function_ref
               | column_ref
               | fun_arg ( ( '+' | '-' | '*' | '/' | 'div' | '||' | 'COMPARISON' ) fun_arg | 'AS' name_alias )
               | ( '+' | '-' ) ( fun_arg | literal )
               | 'NULLX'
               | atom
               | query_exp

````

</p>
referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [function\_ref](#function_ref "function_ref")

</p>

## table\_ref: ##

![](diagram/table_ref.png)

<map name="table_ref.map">
<area shape="rect" coords="49,1,97,33" href="#table" title="table">
<area shape="rect" coords="137,33,243,65" href="#range_variable" title="range_variable">
<area shape="rect" coords="95,77,177,109" href="#query_exp" title="query_exp">
<area shape="rect" coords="361,109,447,141" href="#name_alias" title="name_alias">
</map>

````sql

    table_ref
             ::= table range_variable?
               | '(' query_exp ')' ( 'AS'? name_alias )?

````

</p>
referenced by:

-   [from\_commalist](#from_commalist "from_commalist")
-   [join\_clause](#join_clause "join_clause")
-   [table\_exp](#table_exp "table_exp")

</p>

## table: ##

![](diagram/table.png)

<map name="table.map">
<area shape="rect" coords="69,33,177,65" href="#name_schema" title="name_schema">
<area shape="rect" coords="261,1,351,33" href="#name_table" title="name_table">
<area shape="rect" coords="489,33,575,65" href="#name_alias" title="name_alias">
</map>

````sql

    table    ::= ( name_schema '.' )? name_table ( 'AS'? name_alias )?
               | 'STRING'

````

</p>
referenced by:

-   [column\_def](#column_def "column_def")
-   [create\_index\_def](#create_index_def "create_index_def")
-   [create\_table\_def](#create_table_def "create_table_def")
-   [create\_user\_def](#create_user_def "create_user_def")
-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [drop\_index\_def](#drop_index_def "drop_index_def")
-   [drop\_table\_def](#drop_table_def "drop_table_def")
-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [insert\_statement](#insert_statement "insert_statement")
-   [obj\_clause](#obj_clause "obj_clause")
-   [outer\_join](#outer_join "outer_join")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_ref](#table_ref "table_ref")
-   [truncate\_table](#truncate_table "truncate_table")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [view\_def](#view_def "view_def")

</p>

## join\_clause: ##

![](diagram/join_clause.png)

<map name="join_clause.map">
<area shape="rect" coords="29,79,101,111" href="#table_ref" title="table_ref">
<area shape="rect" coords="141,45,259,77" href="#inner_cross_join" title="inner_cross_join">
<area shape="rect" coords="141,1,223,33" href="#outer_join" title="outer_join">
</map>

````sql

    join_clause
             ::= table_ref ( inner_cross_join | outer_join )*

````

</p>
referenced by:

-   [from\_commalist](#from_commalist "from_commalist")
-   [table\_exp](#table_exp "table_exp")

</p>

## inner\_cross\_join: ##

![](diagram/inner_cross_join.png)

<map name="inner_cross_join.map">
<area shape="rect" coords="243,1,291,33" href="#table" title="table">
<area shape="rect" coords="289,45,371,77" href="#query_exp" title="query_exp">
<area shape="rect" coords="555,77,641,109" href="#name_alias" title="name_alias">
<area shape="rect" coords="385,175,505,207" href="#search_condition" title="search_condition">
<area shape="rect" coords="455,219,609,251" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    inner_cross_join
             ::= 'INNER'? 'JOIN' ( table | '(' query_exp ')' ( 'AS'? name_alias )? ) ( 'ON' search_condition | 'USING' '(' select_field_commalist ')' )

````

</p>
referenced by:

-   [join\_clause](#join_clause "join_clause")

</p>

## outer\_join: ##

![](diagram/outer_join.png)

<map name="outer_join.map">
<area shape="rect" coords="49,33,203,65" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="727,1,775,33" href="#table" title="table">
<area shape="rect" coords="773,45,855,77" href="#query_exp" title="query_exp">
<area shape="rect" coords="205,175,291,207" href="#name_alias" title="name_alias">
<area shape="rect" coords="351,175,505,207" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="625,175,745,207" href="#search_condition" title="search_condition">
<area shape="rect" coords="695,219,849,251" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    outer_join
             ::= query_partition_clause? 'NATURAL'? ( 'FULL' | 'LEFT' | 'RIGHT' ) 'OUTER'? 'JOIN' ( table | '(' query_exp ')' ) ( 'AS'? name_alias )? query_partition_clause? ( 'ON' search_condition | 'USING' '(' select_field_commalist ')' )?

````

</p>
referenced by:

-   [join\_clause](#join_clause "join_clause")

</p>

## query\_partition\_clause: ##

![](diagram/query_partition_clause.png)

<map name="query_partition_clause.map">
<area shape="rect" coords="223,1,377,33" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="269,45,423,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
</map>

````sql

    query_partition_clause
             ::= 'PARTITION' 'BY' ( scalar_exp_commalist | '(' scalar_exp_commalist ')' )

````

</p>
referenced by:

-   [outer\_join](#outer_join "outer_join")

</p>

## predicate: ##

![](diagram/predicate.png)

<map name="predicate.map">
<area shape="rect" coords="49,1,201,33" href="#comparison_predicate" title="comparison_predicate">
<area shape="rect" coords="49,45,183,77" href="#between_predicate" title="between_predicate">
<area shape="rect" coords="49,89,151,121" href="#like_predicate" title="like_predicate">
<area shape="rect" coords="49,133,143,165" href="#test_for_null" title="test_for_null">
<area shape="rect" coords="49,177,141,209" href="#in_predicate" title="in_predicate">
<area shape="rect" coords="49,221,203,253" href="#all_or_anyin_predicate" title="all_or_anyin_predicate">
<area shape="rect" coords="49,265,155,297" href="#existence_test" title="existence_test">
</map>

````sql

    predicate
             ::= comparison_predicate
               | between_predicate
               | like_predicate
               | test_for_null
               | in_predicate
               | all_or_anyin_predicate
               | existence_test

````

</p>
referenced by:

-   [search\_condition](#search_condition "search_condition")

</p>

## comparison\_predicate: ##

![](diagram/comparison_predicate.png)

<map name="comparison_predicate.map">
<area shape="rect" coords="49,1,183,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="133,45,217,77" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="371,45,455,77" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="49,89,133,121" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="391,89,475,121" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="307,133,389,165" href="#query_exp" title="query_exp">
</map>

````sql

    comparison_predicate
             ::= scalar_opt_as_exp
               | 'PRIOR' scalar_exp 'COMPARISON' scalar_exp
               | scalar_exp 'COMPARISON' ( 'PRIOR' scalar_exp | query_exp )

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## between\_predicate: ##

![](diagram/between_predicate.png)

<map name="between_predicate.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="343,1,427,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="515,1,599,33" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    between_predicate
             ::= scalar_exp 'NOT'? 'BETWEEN' scalar_exp 'AND' scalar_exp

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## like\_predicate: ##

![](diagram/like_predicate.png)

<map name="like_predicate.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="313,1,397,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="529,33,581,65" href="#atom" title="atom">
</map>

````sql

    like_predicate
             ::= scalar_exp 'NOT'? 'LIKE' scalar_exp ( 'ESCAPE' atom )?

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## test\_for\_null: ##

![](diagram/test_for_null.png)

<map name="test_for_null.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    test_for_null
             ::= scalar_exp 'IS' 'NOT'? 'NULLX'

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## in\_predicate: ##

![](diagram/in_predicate.png)

<map name="in_predicate.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="383,1,465,33" href="#query_exp" title="query_exp">
<area shape="rect" coords="383,45,537,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="209,89,363,121" href="#scalar_exp_commalist" title="scalar_exp_commalist">
</map>

````sql

    in_predicate
             ::= scalar_exp ( 'NOT'? 'IN' '(' ( query_exp | scalar_exp_commalist ) ')' | 'IN' scalar_exp_commalist )

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## scalar\_exp\_commalist: ##

![](diagram/scalar_exp_commalist.png)

<map name="scalar_exp_commalist.map">
<area shape="rect" coords="49,45,183,77" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

````sql

    scalar_exp_commalist
             ::= scalar_opt_as_exp ( ',' scalar_opt_as_exp )*

````

</p>
referenced by:

-   [in\_predicate](#in_predicate "in_predicate")
-   [query\_partition\_clause](#query_partition_clause "query_partition_clause")

</p>

## all\_or\_anyin\_predicate: ##

![](diagram/all_or_anyin_predicate.png)

<map name="all_or_anyin_predicate.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="385,1,467,33" href="#query_exp" title="query_exp">
</map>

````sql

    all_or_anyin_predicate
             ::= scalar_exp 'COMPARISON' ( 'ANY' | 'ALL' | 'SOME' ) query_exp

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## existence\_test: ##

![](diagram/existence_test.png)

<map name="existence_test.map">
<area shape="rect" coords="117,1,199,33" href="#query_exp" title="query_exp">
</map>

````sql

    existence_test
             ::= 'EXISTS' query_exp

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## manipulative\_statement: ##

![](diagram/manipulative_statement.png)

<map name="manipulative_statement.map">
<area shape="rect" coords="49,1,169,33" href="#close_statement" title="close_statement">
<area shape="rect" coords="49,45,183,77" href="#commit_statement" title="commit_statement">
<area shape="rect" coords="49,89,243,121" href="#delete_statement_positioned" title="delete_statement_positioned">
<area shape="rect" coords="49,133,235,165" href="#delete_statement_searched" title="delete_statement_searched">
<area shape="rect" coords="49,177,167,209" href="#fetch_statement" title="fetch_statement">
<area shape="rect" coords="49,221,171,253" href="#insert_statement" title="insert_statement">
<area shape="rect" coords="49,265,167,297" href="#open_statement" title="open_statement">
<area shape="rect" coords="49,309,183,341" href="#rollback_statement" title="rollback_statement">
<area shape="rect" coords="49,353,173,385" href="#select_statement" title="select_statement">
<area shape="rect" coords="49,397,247,429" href="#update_statement_positioned" title="update_statement_positioned">
<area shape="rect" coords="49,441,241,473" href="#update_statement_searched" title="update_statement_searched">
<area shape="rect" coords="49,485,169,517" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="49,529,163,561" href="#create_role_def" title="create_role_def">
<area shape="rect" coords="49,573,171,605" href="#create_index_def" title="create_index_def">
<area shape="rect" coords="49,617,167,649" href="#create_user_def" title="create_user_def">
<area shape="rect" coords="49,661,153,693" href="#drop_role_def" title="drop_role_def">
<area shape="rect" coords="49,705,159,737" href="#drop_table_def" title="drop_table_def">
<area shape="rect" coords="49,749,161,781" href="#drop_index_def" title="drop_index_def">
<area shape="rect" coords="49,793,155,825" href="#alter_user_def" title="alter_user_def">
<area shape="rect" coords="49,837,155,869" href="#drop_user_def" title="drop_user_def">
<area shape="rect" coords="49,881,123,913" href="#view_def" title="view_def">
<area shape="rect" coords="49,925,155,957" href="#truncate_table" title="truncate_table">
<area shape="rect" coords="49,969,127,1001" href="#grant_def" title="grant_def">
<area shape="rect" coords="49,1013,137,1045" href="#revoke_def" title="revoke_def">
</map>

````sql

    manipulative_statement
             ::= close_statement
               | commit_statement
               | delete_statement_positioned
               | delete_statement_searched
               | fetch_statement
               | insert_statement
               | open_statement
               | rollback_statement
               | select_statement
               | update_statement_positioned
               | update_statement_searched
               | create_table_def
               | create_role_def
               | create_index_def
               | create_user_def
               | drop_role_def
               | drop_table_def
               | drop_index_def
               | alter_user_def
               | drop_user_def
               | view_def
               | truncate_table
               | grant_def
               | revoke_def

````

</p>
referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

## close\_statement: ##

![](diagram/close_statement.png)

<map name="close_statement.map">
<area shape="rect" coords="29,1,89,33" href="#CLOSE" title="CLOSE">
<area shape="rect" coords="109,1,207,33" href="#name_cursor" title="name_cursor">
</map>

````sql

    close_statement
             ::= CLOSE name_cursor

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## commit\_statement: ##

![](diagram/commit_statement.png)

````sql

    commit_statement
             ::= 'COMMIT' 'WORK'?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## delete\_statement\_positioned: ##

![](diagram/delete_statement_positioned.png)

<map name="delete_statement_positioned.map">
<area shape="rect" coords="197,1,245,33" href="#table" title="table">
<area shape="rect" coords="553,33,651,65" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="393,77,513,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="263,163,417,195" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="511,163,665,195" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    delete_statement_positioned
             ::= 'DELETE' 'FROM' table ( 'WHERE' ( 'CURRENT' 'OF' name_cursor | search_condition ) )? ( ( 'RETURNING' | 'RETURN' ) select_field_commalist 'INTO' select_field_commalist )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## fetch\_statement: ##

![](diagram/fetch_statement.png)

<map name="fetch_statement.map">
<area shape="rect" coords="111,1,209,33" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="303,1,429,33" href="#target_commalist" title="target_commalist">
</map>

````sql

    fetch_statement
             ::= 'FETCH' name_cursor 'INTO' target_commalist

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## insert\_statement: ##

![](diagram/insert_statement.png)

<map name="insert_statement.map">
<area shape="rect" coords="195,45,243,77" href="#table" title="table">
<area shape="rect" coords="369,45,473,77" href="#name_column" title="name_column">
<area shape="rect" coords="307,215,441,247" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="149,259,237,291" href="#query_spec" title="query_spec">
<area shape="rect" coords="203,345,357,377" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="451,345,605,377" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    insert_statement
             ::= 'INSERT' 'INTO' table ( '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')' )? ( 'VALUES' '(' scalar_opt_as_exp ( ',' scalar_opt_as_exp )* ')' | query_spec ) ( ( 'RETURNING' | 'RETURN' ) select_field_commalist 'INTO' select_field_commalist )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## open\_statement: ##

![](diagram/open_statement.png)

<map name="open_statement.map">
<area shape="rect" coords="29,1,81,33" href="#OPEN" title="OPEN">
<area shape="rect" coords="101,1,199,33" href="#name_cursor" title="name_cursor">
</map>

````sql

    open_statement
             ::= OPEN name_cursor

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## rollback\_statement: ##

![](diagram/rollback_statement.png)

````sql

    rollback_statement
             ::= 'ROLLBACK' 'WORK'?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## select\_statement: ##

![](diagram/select_statement.png)

<map name="select_statement.map">
<area shape="rect" coords="29,1,111,33" href="#query_exp" title="query_exp">
</map>

````sql

    select_statement
             ::= query_exp

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## update\_statement\_positioned: ##

![](diagram/update_statement_positioned.png)

<map name="update_statement_positioned.map">
<area shape="rect" coords="123,45,171,77" href="#table" title="table">
<area shape="rect" coords="295,45,399,77" href="#name_column" title="name_column">
<area shape="rect" coords="573,45,707,77" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="450,171,548,203" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="290,215,410,247" href="#search_condition" title="search_condition">
<area shape="rect" coords="299,301,453,333" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="547,301,701,333" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    update_statement_positioned
             ::= 'UPDATE' table 'SET' ( name_column | 'STRING' ) 'COMPARISON' scalar_opt_as_exp ( ',' ( name_column | 'STRING' ) 'COMPARISON' scalar_opt_as_exp )* ( 'WHERE' ( 'CURRENT' 'OF' name_cursor | search_condition ) )? ( ( 'RETURNING' | 'RETURN' ) select_field_commalist 'INTO' select_field_commalist )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## create\_role\_def: ##

![](diagram/create_role_def.png)

<map name="create_role_def.map">
<area shape="rect" coords="197,1,281,33" href="#name_role" title="name_role">
</map>

````sql

    create_role_def
             ::= 'CREATE' 'ROLE' name_role

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_role\_def: ##

![](diagram/drop_role_def.png)

<map name="drop_role_def.map">
<area shape="rect" coords="183,1,267,33" href="#name_role" title="name_role">
</map>

````sql

    drop_role_def
             ::= 'DROP' 'ROLE' name_role

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_table\_def: ##

![](diagram/drop_table_def.png)

<map name="drop_table_def.map">
<area shape="rect" coords="391,45,439,77" href="#table" title="table">
</map>

````sql

    drop_table_def
             ::= 'DROP' 'TABLE' ( 'IF' 'EXISTS' )? table ( ',' table )* ( 'RESTRICT' | 'CASCADE' )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_index\_def: ##

![](diagram/drop_index_def.png)

<map name="drop_index_def.map">
<area shape="rect" coords="229,65,337,97" href="#name_schema" title="name_schema">
<area shape="rect" coords="421,33,513,65" href="#name_index" title="name_index">
<area shape="rect" coords="631,1,679,33" href="#table" title="table">
</map>

````sql

    drop_index_def
             ::= 'DROP' 'INDEX' ( ( name_schema '.' )? name_index )? 'FROM' table

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## alter\_user\_def: ##

![](diagram/alter_user_def.png)

<map name="alter_user_def.map">
<area shape="rect" coords="189,1,275,33" href="#name_user" title="name_user">
<area shape="rect" coords="127,83,213,115" href="#name_user" title="name_user">
<area shape="rect" coords="1023,247,1107,279" href="#name_role" title="name_role">
<area shape="rect" coords="281,345,359,377" href="#password" title="password">
<area shape="rect" coords="467,421,577,453" href="#name_external" title="name_external">
<area shape="rect" coords="325,641,407,673" href="#name_unit" title="name_unit">
<area shape="rect" coords="547,477,671,509" href="#name_tablespace" title="name_tablespace">
<area shape="rect" coords="181,685,279,717" href="#name_profile" title="name_profile">
<area shape="rect" coords="475,773,559,805" href="#name_role" title="name_role">
<area shape="rect" coords="299,927,383,959" href="#name_role" title="name_role">
</map>

````sql

    alter_user_def
             ::= 'ALTER' 'USER' name_user ( ( ',' name_user )* ( 'GRANT' | 'REVOKE' ) 'CONNECT' 'THROUGH' ( 'ENTERPRISE' 'USERS' | 'WITH' ( 'NO' 'ROLES' | 'ROLE' ( 'ALL' 'EXCEPT' )? name_role ( ',' name_role )* ) )? | ( 'IDENTIFIED' ( 'BY' password | ( 'EXTERNALLY' | 'GLOBALLY' ) ( 'AS' name_external )? ) | ( ( 'DEFAULT' | 'TEMPORARY' ) 'TABLESPACE' | 'QUOTA' ( 'UNLIMITED' | 'INTNUM' name_unit? ) 'ON' ) name_tablespace | 'PROFILE' name_profile | 'DEFAULT' 'ROLE' ( 'ALL' ( 'EXCEPT' name_role ( ',' name_role )* )? | 'NONE' | name_role ( ',' name_role )* ) )+ | 'ACCOUNT' ( 'LOCK' | 'UNLOCK' ) | 'PASSWORD' 'EXPIRE' )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_user\_def: ##

![](diagram/drop_user_def.png)

<map name="drop_user_def.map">
<area shape="rect" coords="183,1,269,33" href="#name_user" title="name_user">
</map>

````sql

    drop_user_def
             ::= 'DROP' 'USER' name_user 'CASCADE'?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## truncate\_table: ##

![](diagram/truncate_table.png)

<map name="truncate_table.map">
<area shape="rect" coords="405,33,513,65" href="#name_schema" title="name_schema">
<area shape="rect" coords="597,1,645,33" href="#table" title="table">
</map>

````sql

    truncate_table
             ::= 'TRUNCATE' 'TABLE' ( ( 'NAME' '.' )? name_schema '.' )? table ( ( 'PRESERVE' | 'PURGE' ) 'MATERIALIZED' 'VIEW' 'LOG' )? ( ( 'DROP' | 'REUSE' ) 'STORAGE' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## grant\_def: ##

![](diagram/grant_def.png)

<map name="grant_def.map">
<area shape="rect" coords="135,33,279,65" href="#system_privilege_list" title="system_privilege_list">
<area shape="rect" coords="399,33,483,65" href="#obj_clause" title="obj_clause">
<area shape="rect" coords="581,1,715,33" href="#grantee_commalist" title="grantee_commalist">
</map>

````sql

    grant_def
             ::= 'GRANT' system_privilege_list? ( 'ON' obj_clause )? 'TO' grantee_commalist ( 'WITH' ( 'GRANT' | 'HIERARCHY' | 'NAME' ) 'OPTION' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## system\_privilege\_list: ##

![](diagram/system_privilege_list.png)

````sql

    system_privilege_list
             ::= 'ALL' 'PRIVILEGES'?
               | ( 'DELETE' | 'DROP' | 'INSERT' | 'SELECT' | 'UPDATE' | 'name_system_privilege_token (1 bis 5)' ) ( ',' ( 'DELETE' | 'DROP' | 'INSERT' | 'SELECT' | 'UPDATE' | 'name_system_privilege_token (1 bis 5)' ) )*

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## obj\_clause: ##

![](diagram/obj_clause.png)

<map name="obj_clause.map">
<area shape="rect" coords="315,1,363,33" href="#table" title="table">
<area shape="rect" coords="167,121,281,153" href="#name_directory" title="name_directory">
</map>

````sql

    obj_clause
             ::= ( 'JAVA' ( 'SOURCE' | 'RESOURCE' ) )? table
               | 'DIRECTORY' name_directory

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## grantee\_commalist: ##

![](diagram/grantee_commalist.png)

<map name="grantee_commalist.map">
<area shape="rect" coords="89,61,175,93" href="#name_user" title="name_user">
<area shape="rect" coords="89,105,173,137" href="#name_role" title="name_role">
<area shape="rect" coords="413,93,531,125" href="#name_password" title="name_password">
</map>

````sql

    grantee_commalist
             ::= ( 'PUBLIC' | ( name_user | name_role ) ( 'IDENTIFIED' 'BY' name_password )? )+

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## revoke\_def: ##

![](diagram/revoke_def.png)

<map name="revoke_def.map">
<area shape="rect" coords="143,33,287,65" href="#system_privilege_list" title="system_privilege_list">
<area shape="rect" coords="407,33,491,65" href="#obj_clause" title="obj_clause">
<area shape="rect" coords="609,1,743,33" href="#grantee_commalist" title="grantee_commalist">
</map>

````sql

    revoke_def
             ::= 'REVOKE' system_privilege_list? ( 'ON' obj_clause )? 'FROM' grantee_commalist ( 'CASCADE' 'CONSTRAINS' | 'FORCE' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## procedure\_call: ##

![](diagram/procedure_call.png)

<map name="procedure_call.map">
<area shape="rect" coords="313,45,403,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="313,111,419,143" href="#procedure_call" title="procedure_call">
<area shape="rect" coords="503,143,591,175" href="#name_label" title="name_label">
<area shape="rect" coords="123,187,213,219" href="#function_ref" title="function_ref">
</map>

````sql

    procedure_call
             ::= 'DECLARE'? 'BEGIN' ( function_ref ( ';' function_ref )* | ( procedure_call ';' ( name_label ';' )? )+ ) 'END'
               | 'CALL' function_ref

````

</p>
referenced by:

-   [procedure\_call](#procedure_call "procedure_call")
-   [sql\_list](#sql_list "sql_list")

</p>

## schema: ##

![](diagram/schema.png)

<map name="schema.map">
<area shape="rect" coords="371,17,457,49" href="#name_user" title="name_user">
<area shape="rect" coords="705,17,789,49" href="#name_role" title="name_role">
<area shape="rect" coords="537,61,657,93" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="537,105,659,137" href="#create_index_def" title="create_index_def">
<area shape="rect" coords="537,149,655,181" href="#create_user_def" title="create_user_def">
<area shape="rect" coords="537,193,611,225" href="#view_def" title="view_def">
</map>

````sql

    schema   ::= 'CREATE' 'SCHEMA' 'AUTHORIZATION' name_user ( 'CREATE' 'ROLE' name_role | create_table_def | create_index_def | create_user_def | view_def )*

````

</p>
referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

## create\_table\_def: ##

![](diagram/create_table_def.png)

<map name="create_table_def.map">
<area shape="rect" coords="281,209,387,241" href="#name_module" title="name_module">
<area shape="rect" coords="521,45,569,77" href="#table" title="table">
<area shape="rect" coords="675,45,815,77" href="#base_table_element" title="base_table_element">
</map>

````sql

    create_table_def
             ::= 'CREATE' ( 'LOCAL' | 'CLUSTER' | 'SCHEMA' )? ( 'SET' | 'ORDERED_SET' | 'BAG' | name_module )? 'TABLE' table '(' ( base_table_element ( ',' base_table_element )* )? ')'

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema](#schema "schema")

</p>

## create\_index\_def: ##

![](diagram/create_index_def.png)

<map name="create_index_def.map">
<area shape="rect" coords="391,65,499,97" href="#name_schema" title="name_schema">
<area shape="rect" coords="583,33,675,65" href="#name_index" title="name_index">
<area shape="rect" coords="775,1,823,33" href="#table" title="table">
<area shape="rect" coords="129,275,233,307" href="#name_column" title="name_column">
</map>

````sql

    create_index_def
             ::= 'CREATE' ( 'BITMAP' | 'KEYLIST' | 'HASHMAP' | 'UNIQUE' )? 'INDEX' ( ( name_schema '.' )? name_index )? 'ON' table ( '(' ( name_column | 'JSON' ) ( '|' ( name_column | 'JSON' ) )* ')' )? ( 'NORM_WITH' 'STRING' )? ( 'FILTER_WITH' 'STRING' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema](#schema "schema")

</p>

## create\_user\_def: ##

![](diagram/create_user_def.png)

<map name="create_user_def.map">
<area shape="rect" coords="197,1,283,33" href="#name_user" title="name_user">
<area shape="rect" coords="501,1,579,33" href="#password" title="password">
<area shape="rect" coords="687,77,773,109" href="#name_user" title="name_user">
<area shape="rect" coords="565,171,689,203" href="#name_tablespace" title="name_tablespace">
<area shape="rect" coords="497,335,579,367" href="#name_unit" title="name_unit">
<area shape="rect" coords="699,259,747,291" href="#table" title="table">
<area shape="rect" coords="373,379,471,411" href="#name_profile" title="name_profile">
</map>

````sql

    create_user_def
             ::= 'CREATE' 'USER' name_user 'IDENTIFIED' ( 'BY' password | ( 'EXTERNALLY' | 'GLOBALLY' ) ( 'AS' name_user )? ) ( ( 'DEFAULT' | 'TEMPORARY' ) 'TABLESPACE' name_tablespace | 'QUOTA' ( 'UNLIMITED' | 'INTNUM' name_unit? ) 'ON' table | 'PROFILE' name_profile )*

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema](#schema "schema")

</p>

## view\_def: ##

![](diagram/view_def.png)

<map name="view_def.map">
<area shape="rect" coords="217,45,265,77" href="#table" title="table">
<area shape="rect" coords="345,45,449,77" href="#name_column" title="name_column">
<area shape="rect" coords="107,155,195,187" href="#query_spec" title="query_spec">
</map>

````sql

    view_def ::= 'CREATE' 'VIEW' table ( ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* )?
               | 'AS' query_spec ( 'WITH' 'CHECK' 'OPTION' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema](#schema "schema")

</p>

## base\_table\_element: ##

![](diagram/base_table_element.png)

<map name="base_table_element.map">
<area shape="rect" coords="49,1,139,33" href="#column_def" title="column_def">
<area shape="rect" coords="49,45,191,77" href="#table_constraint_def" title="table_constraint_def">
</map>

````sql

    base_table_element
             ::= column_def
               | table_constraint_def

````

</p>
referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")

</p>

## column\_def: ##

![](diagram/column_def.png)

<map name="column_def.map">
<area shape="rect" coords="49,1,153,33" href="#name_column" title="name_column">
<area shape="rect" coords="213,45,335,77" href="#name_data_type" title="name_data_type">
<area shape="rect" coords="475,343,565,375" href="#function_ref" title="function_ref">
<area shape="rect" coords="475,387,525,419" href="#literal" title="literal">
<area shape="rect" coords="475,431,581,463" href="#name_variable" title="name_variable">
<area shape="rect" coords="485,563,605,595" href="#search_condition" title="search_condition">
<area shape="rect" coords="481,651,529,683" href="#table" title="table">
<area shape="rect" coords="655,651,759,683" href="#name_column" title="name_column">
</map>

````sql

    column_def
             ::= ( name_column | 'STRING' ) ( 'STRING' | name_data_type ( '(' '-'? 'INTNUM' ( ',' '-'? 'INTNUM' )? ')' )? ) ( 'NOT' 'NULLX' ( 'UNIQUE' | 'PRIMARY' 'KEY' )? | 'DEFAULT' ( function_ref | literal | name_variable | 'NULLX' | 'USER' ) | 'CHECK' '(' search_condition ')' | 'REFERENCES' table ( '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')' )? )*

````

</p>
referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

## table\_constraint\_def: ##

![](diagram/table_constraint_def.png)

<map name="table_constraint_def.map">
<area shape="rect" coords="365,45,469,77" href="#name_column" title="name_column">
<area shape="rect" coords="199,133,319,165" href="#search_condition" title="search_condition">
<area shape="rect" coords="303,221,407,253" href="#name_column" title="name_column">
<area shape="rect" coords="639,221,687,253" href="#table" title="table">
<area shape="rect" coords="813,221,917,253" href="#name_column" title="name_column">
</map>

````sql

    table_constraint_def
             ::= ( ( 'UNIQUE' | 'PRIMARY' 'KEY' ) '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* | 'CHECK' '(' search_condition ) ')'
               | 'FOREIGN' 'KEY' '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')' 'REFERENCES' table ( '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')' )?

````

</p>
referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

------------------------------------------------------------------------

  --- ----------------------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------
      <nobr class="signature">... generated by [Railroad Diagram Generator](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")</nobr>   [![](diagram/rr-1.48.1593.png)](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")
  --- ----------------------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------

</p>

