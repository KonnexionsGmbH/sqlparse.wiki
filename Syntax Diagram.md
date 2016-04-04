## sql\_list: ##

![](diagram/sql_list.png)

<map name="sql_list.map">
<area shape="rect" coords="69,17,155,49" href="#cursor_def" title="cursor_def">
<area shape="rect" coords="69,61,241,93" href="#manipulative_statement" title="manipulative_statement">
<area shape="rect" coords="69,105,181,137" href="#procedure_call" title="procedure_call">
<area shape="rect" coords="69,149,137,181" href="#schema" title="schema">
<area shape="rect" coords="481,193,573,225" href="#name_label" title="name_label">
<area shape="rect" coords="697,49,789,81" href="#name_label" title="name_label">
</map>

````sql

    sql_list ::= ( ( cursor_def | manipulative_statement | procedure_call | schema | 'WHENEVER' ( 'NOT' 'FOUND' | 'SQLERROR' ) ( 'GOTO' name_label | 'CONTINUE' ) ) ';' ( name_label ';' )? )+

````

</p>
no references


## cursor\_def: ##

![](diagram/cursor_def.png)

<map name="cursor_def.map">
<area shape="rect" coords="129,1,231,33" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="415,1,501,33" href="#query_exp" title="query_exp">
<area shape="rect" coords="541,33,665,65" href="#order_by_clause" title="order_by_clause">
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
<area shape="rect" coords="193,45,303,77" href="#ordering_spec" title="ordering_spec">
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
<area shape="rect" coords="49,45,137,77" href="#scalar_exp" title="scalar_exp">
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
<area shape="rect" coords="49,165,141,197" href="#query_term" title="query_term">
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
<area shape="rect" coords="49,1,141,33" href="#query_spec" title="query_spec">
<area shape="rect" coords="95,45,181,77" href="#query_exp" title="query_exp">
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
<area shape="rect" coords="29,1,147,33" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="219,1,307,33" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    scalar_exp
             ::= scalar_sub_exp '||' scalar_exp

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
-   [scalar\_exp](#scalar_exp "scalar_exp")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")
-   [test\_for\_null](#test_for_null "test_for_null")

</p>

## query\_spec: ##

![](diagram/query_spec.png)

<map name="query_spec.map">
<area shape="rect" coords="381,1,541,33" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="117,175,245,207" href="#target_commalist" title="target_commalist">
<area shape="rect" coords="459,143,541,175" href="#table_exp" title="table_exp">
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
<area shape="rect" coords="69,45,175,77" href="#name_column" title="name_column">
<area shape="rect" coords="69,89,217,121" href="#name_host_variable" title="name_host_variable">
<area shape="rect" coords="415,121,589,153" href="#name_indicator_variable" title="name_indicator_variable">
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
<area shape="rect" coords="49,45,137,77" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,89,143,121" href="#function_ref" title="function_ref">
<area shape="rect" coords="159,133,213,165" href="#literal" title="literal">
<area shape="rect" coords="159,177,277,209" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="49,265,135,297" href="#query_exp" title="query_exp">
<area shape="rect" coords="95,309,213,341" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="49,353,167,385" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="287,353,405,385" href="#scalar_sub_exp" title="scalar_sub_exp">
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
<area shape="rect" coords="49,1,197,33" href="#name_host_variable" title="name_host_variable">
<area shape="rect" coords="395,33,569,65" href="#name_indicator_variable" title="name_indicator_variable">
<area shape="rect" coords="49,109,103,141" href="#literal" title="literal">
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
<area shape="rect" coords="49,45,155,77" href="#name_column" title="name_column">
<area shape="rect" coords="259,209,365,241" href="#name_column" title="name_column">
<area shape="rect" coords="469,373,575,405" href="#name_column" title="name_column">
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
-   [function\_ref](#function_ref "function_ref")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## function\_ref: ##

![](diagram/function_ref.png)

<map name="function_ref.map">
<area shape="rect" coords="309,45,397,77" href="#column_ref" title="column_ref">
<area shape="rect" coords="307,89,395,121" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="211,209,279,241" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="69,351,179,383" href="#name_schema" title="name_schema">
<area shape="rect" coords="283,351,399,383" href="#name_package" title="name_package">
<area shape="rect" coords="483,319,595,351" href="#name_function" title="name_function">
<area shape="rect" coords="681,319,749,351" href="#fun_arg" title="fun_arg">
</map>

````sql

    function_ref
             ::= 'AMMSC' '(' ( '*' | 'DISTINCT' column_ref | 'ALL'? scalar_exp ) ')'
               | 'FUNS' ( '(' fun_arg ( ',' fun_arg )* ')' )?
               | ( name_schema '.' )? ( name_package '.' )? name_function '(' fun_arg ( ',' fun_arg )* ')'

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
<area shape="rect" coords="69,89,191,121" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="329,121,421,153" href="#name_alias" title="name_alias">
<area shape="rect" coords="69,197,209,229" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="69,241,195,273" href="#search_condition" title="search_condition">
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
<area shape="rect" coords="95,1,217,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="143,99,283,131" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="425,67,551,99" href="#search_condition" title="search_condition">
<area shape="rect" coords="647,67,787,99" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="919,99,1059,131" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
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
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="255,33,347,65" href="#name_alias" title="name_alias">
<area shape="rect" coords="571,33,659,65" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="797,65,889,97" href="#name_alias" title="name_alias">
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
<area shape="rect" coords="147,45,223,77" href="#table_ref" title="table_ref">
<area shape="rect" coords="147,89,237,121" href="#join_clause" title="join_clause">
<area shape="rect" coords="193,133,283,165" href="#join_clause" title="join_clause">
<area shape="rect" coords="497,77,623,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="683,77,865,109" href="#hierarchical_query_clause" title="hierarchical_query_clause">
<area shape="rect" coords="237,219,395,251" href="#column_ref_commalist" title="column_ref_commalist">
<area shape="rect" coords="549,219,675,251" href="#search_condition" title="search_condition">
<area shape="rect" coords="735,219,859,251" href="#order_by_clause" title="order_by_clause">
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
<area shape="rect" coords="69,45,145,77" href="#table_ref" title="table_ref">
<area shape="rect" coords="69,89,159,121" href="#join_clause" title="join_clause">
<area shape="rect" coords="115,133,205,165" href="#join_clause" title="join_clause">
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
<area shape="rect" coords="209,1,335,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="661,1,787,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="355,77,481,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="661,77,787,109" href="#search_condition" title="search_condition">
</map>

````sql

    hierarchical_query_clause
             ::= 'START' 'WITH' search_condition 'CONNECT' 'BY' 'NOCYCLE'? search_condition
               | 'CONNECT' 'BY' 'NOCYCLE'? search_condition 'START' 'WITH' search_condition

````

</p>
referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

## search\_condition: ##

![](diagram/search_condition.png)

<map name="search_condition.map">
<area shape="rect" coords="49,1,175,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="303,1,429,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="117,89,243,121" href="#search_condition" title="search_condition">
<area shape="rect" coords="95,133,221,165" href="#search_condition" title="search_condition">
<area shape="rect" coords="49,177,127,209" href="#predicate" title="predicate">
</map>

````sql

    search_condition
             ::= search_condition ( 'OR' | 'AND' ) search_condition
               | 'NOT' search_condition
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
<area shape="rect" coords="69,45,157,77" href="#column_ref" title="column_ref">
<area shape="rect" coords="69,89,163,121" href="#function_ref" title="function_ref">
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
<area shape="rect" coords="95,1,163,33" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="49,45,143,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="49,89,137,121" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,133,117,165" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="311,133,379,165" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="159,441,227,473" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="159,485,213,517" href="#literal" title="literal">
<area shape="rect" coords="49,573,101,605" href="#atom" title="atom">
<area shape="rect" coords="49,617,135,649" href="#query_exp" title="query_exp">
<area shape="rect" coords="49,661,117,693" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="195,661,287,693" href="#name_alias" title="name_alias">
</map>

````sql

    fun_arg  ::= '(' fun_arg ')'
               | function_ref
               | column_ref
               | fun_arg ( '+' | '-' | '*' | '/' | 'div' | '||' | 'COMPARISON' ) fun_arg
               | ( '+' | '-' ) ( fun_arg | literal )
               | 'NULLX'
               | atom
               | query_exp
               | fun_arg 'AS' name_alias

````

</p>
referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [function\_ref](#function_ref "function_ref")

</p>

## table\_ref: ##

![](diagram/table_ref.png)

<map name="table_ref.map">
<area shape="rect" coords="49,1,101,33" href="#table" title="table">
<area shape="rect" coords="141,33,255,65" href="#range_variable" title="range_variable">
<area shape="rect" coords="95,77,181,109" href="#query_exp" title="query_exp">
<area shape="rect" coords="365,109,457,141" href="#name_alias" title="name_alias">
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
<area shape="rect" coords="69,33,179,65" href="#name_schema" title="name_schema">
<area shape="rect" coords="263,1,357,33" href="#name_table" title="name_table">
<area shape="rect" coords="495,33,587,65" href="#name_alias" title="name_alias">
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
<area shape="rect" coords="29,79,105,111" href="#table_ref" title="table_ref">
<area shape="rect" coords="145,45,269,77" href="#inner_cross_join" title="inner_cross_join">
<area shape="rect" coords="145,1,229,33" href="#outer_join" title="outer_join">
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
<area shape="rect" coords="245,1,297,33" href="#table" title="table">
<area shape="rect" coords="291,45,377,77" href="#query_exp" title="query_exp">
<area shape="rect" coords="561,77,653,109" href="#name_alias" title="name_alias">
<area shape="rect" coords="391,175,517,207" href="#search_condition" title="search_condition">
<area shape="rect" coords="461,219,621,251" href="#select_field_commalist" title="select_field_commalist">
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
<area shape="rect" coords="49,33,213,65" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="737,1,789,33" href="#table" title="table">
<area shape="rect" coords="783,45,869,77" href="#query_exp" title="query_exp">
<area shape="rect" coords="197,175,289,207" href="#name_alias" title="name_alias">
<area shape="rect" coords="349,175,513,207" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="633,175,759,207" href="#search_condition" title="search_condition">
<area shape="rect" coords="703,219,863,251" href="#select_field_commalist" title="select_field_commalist">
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
<area shape="rect" coords="223,1,381,33" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="269,45,427,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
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
<area shape="rect" coords="49,1,207,33" href="#comparison_predicate" title="comparison_predicate">
<area shape="rect" coords="49,45,191,77" href="#between_predicate" title="between_predicate">
<area shape="rect" coords="49,89,157,121" href="#like_predicate" title="like_predicate">
<area shape="rect" coords="49,133,149,165" href="#test_for_null" title="test_for_null">
<area shape="rect" coords="49,177,147,209" href="#in_predicate" title="in_predicate">
<area shape="rect" coords="49,221,213,253" href="#all_or_anyin_predicate" title="all_or_anyin_predicate">
<area shape="rect" coords="49,265,161,297" href="#existence_test" title="existence_test">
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
<area shape="rect" coords="49,1,189,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="133,45,221,77" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="375,45,463,77" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="49,89,137,121" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="375,89,463,121" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="49,133,137,165" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="291,133,377,165" href="#query_exp" title="query_exp">
</map>

````sql

    comparison_predicate
             ::= scalar_opt_as_exp
               | 'PRIOR' scalar_exp 'COMPARISON' scalar_exp
               | scalar_exp 'COMPARISON' 'PRIOR' scalar_exp
               | scalar_exp 'COMPARISON' query_exp

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## between\_predicate: ##

![](diagram/between_predicate.png)

<map name="between_predicate.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="349,1,437,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="525,1,613,33" href="#scalar_exp" title="scalar_exp">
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
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="315,1,403,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="535,33,587,65" href="#atom" title="atom">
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
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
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
<area shape="rect" coords="49,1,137,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="387,1,473,33" href="#query_exp" title="query_exp">
<area shape="rect" coords="387,45,545,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="49,89,137,121" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="213,89,371,121" href="#scalar_exp_commalist" title="scalar_exp_commalist">
</map>

````sql

    in_predicate
             ::= scalar_exp 'NOT'? 'IN' '(' ( query_exp | scalar_exp_commalist ) ')'
               | scalar_exp 'IN' scalar_exp_commalist

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## scalar\_exp\_commalist: ##

![](diagram/scalar_exp_commalist.png)

<map name="scalar_exp_commalist.map">
<area shape="rect" coords="49,45,189,77" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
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
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="389,1,475,33" href="#query_exp" title="query_exp">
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
<area shape="rect" coords="117,1,203,33" href="#query_exp" title="query_exp">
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
<area shape="rect" coords="49,1,173,33" href="#close_statement" title="close_statement">
<area shape="rect" coords="49,45,185,77" href="#commit_statement" title="commit_statement">
<area shape="rect" coords="49,89,255,121" href="#delete_statement_positioned" title="delete_statement_positioned">
<area shape="rect" coords="49,133,247,165" href="#delete_statement_searched" title="delete_statement_searched">
<area shape="rect" coords="49,177,173,209" href="#fetch_statement" title="fetch_statement">
<area shape="rect" coords="49,221,177,253" href="#insert_statement" title="insert_statement">
<area shape="rect" coords="49,265,173,297" href="#open_statement" title="open_statement">
<area shape="rect" coords="49,309,189,341" href="#rollback_statement" title="rollback_statement">
<area shape="rect" coords="49,353,179,385" href="#select_statement" title="select_statement">
<area shape="rect" coords="49,397,261,429" href="#update_statement_positioned" title="update_statement_positioned">
<area shape="rect" coords="49,441,253,473" href="#update_statement_searched" title="update_statement_searched">
<area shape="rect" coords="49,485,177,517" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="49,529,169,561" href="#create_role_def" title="create_role_def">
<area shape="rect" coords="49,573,179,605" href="#create_index_def" title="create_index_def">
<area shape="rect" coords="49,617,173,649" href="#create_user_def" title="create_user_def">
<area shape="rect" coords="49,661,157,693" href="#drop_role_def" title="drop_role_def">
<area shape="rect" coords="49,705,165,737" href="#drop_table_def" title="drop_table_def">
<area shape="rect" coords="49,749,167,781" href="#drop_index_def" title="drop_index_def">
<area shape="rect" coords="49,793,161,825" href="#alter_user_def" title="alter_user_def">
<area shape="rect" coords="49,837,161,869" href="#drop_user_def" title="drop_user_def">
<area shape="rect" coords="49,881,125,913" href="#view_def" title="view_def">
<area shape="rect" coords="49,925,161,957" href="#truncate_table" title="truncate_table">
<area shape="rect" coords="49,969,131,1001" href="#grant_def" title="grant_def">
<area shape="rect" coords="49,1013,139,1045" href="#revoke_def" title="revoke_def">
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
<area shape="rect" coords="29,1,91,33" href="#CLOSE" title="CLOSE">
<area shape="rect" coords="111,1,213,33" href="#name_cursor" title="name_cursor">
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
<area shape="rect" coords="197,1,249,33" href="#table" title="table">
<area shape="rect" coords="537,33,639,65" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="377,77,503,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="219,163,379,195" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="473,163,633,195" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    delete_statement_positioned
             ::= 'DELETE' 'FROM' table ( 'WHERE' 'CURRENT' 'OF' name_cursor | ( 'WHERE' search_condition )? ) ( ( 'RETURNING' | 'RETURN' ) select_field_commalist 'INTO' select_field_commalist )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## fetch\_statement: ##

![](diagram/fetch_statement.png)

<map name="fetch_statement.map">
<area shape="rect" coords="111,1,213,33" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="307,1,435,33" href="#target_commalist" title="target_commalist">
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
<area shape="rect" coords="195,45,247,77" href="#table" title="table">
<area shape="rect" coords="373,45,479,77" href="#name_column" title="name_column">
<area shape="rect" coords="310,215,450,247" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="152,259,244,291" href="#query_spec" title="query_spec">
<area shape="rect" coords="203,345,363,377" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="457,345,617,377" href="#select_field_commalist" title="select_field_commalist">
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
<area shape="rect" coords="29,1,83,33" href="#OPEN" title="OPEN">
<area shape="rect" coords="103,1,205,33" href="#name_cursor" title="name_cursor">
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
<area shape="rect" coords="29,1,115,33" href="#query_exp" title="query_exp">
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
<area shape="rect" coords="123,45,175,77" href="#table" title="table">
<area shape="rect" coords="299,45,405,77" href="#name_column" title="name_column">
<area shape="rect" coords="579,45,719,77" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="454,171,556,203" href="#name_cursor" title="name_cursor">
<area shape="rect" coords="294,215,420,247" href="#search_condition" title="search_condition">
<area shape="rect" coords="299,301,459,333" href="#select_field_commalist" title="select_field_commalist">
<area shape="rect" coords="553,301,713,333" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    update_statement_positioned
             ::= 'UPDATE' table 'SET' ( name_column | 'STRING' ) 'COMPARISON' scalar_opt_as_exp ( ',' ( name_column | 'STRING' ) 'COMPARISON' scalar_opt_as_exp )* ( 'WHERE' 'CURRENT' 'OF' name_cursor | ( 'WHERE' search_condition )? ) ( ( 'RETURNING' | 'RETURN' ) select_field_commalist 'INTO' select_field_commalist )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## create\_role\_def: ##

![](diagram/create_role_def.png)

<map name="create_role_def.map">
<area shape="rect" coords="195,1,281,33" href="#name_role" title="name_role">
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
<area shape="rect" coords="183,1,269,33" href="#name_role" title="name_role">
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
<area shape="rect" coords="391,45,443,77" href="#table" title="table">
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
<area shape="rect" coords="229,65,339,97" href="#name_schema" title="name_schema">
<area shape="rect" coords="423,33,519,65" href="#name_index" title="name_index">
<area shape="rect" coords="637,1,689,33" href="#table" title="table">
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
<area shape="rect" coords="63,111,153,143" href="#name_user" title="name_user">
<area shape="rect" coords="947,243,1033,275" href="#name_role" title="name_role">
<area shape="rect" coords="43,357,133,389" href="#name_user" title="name_user">
<area shape="rect" coords="411,357,493,389" href="#password" title="password">
<area shape="rect" coords="597,433,711,465" href="#name_external" title="name_external">
<area shape="rect" coords="503,489,635,521" href="#name_tablespace" title="name_tablespace">
<area shape="rect" coords="435,653,521,685" href="#name_unit" title="name_unit">
<area shape="rect" coords="641,577,773,609" href="#name_tablespace" title="name_tablespace">
<area shape="rect" coords="311,697,413,729" href="#name_profile" title="name_profile">
<area shape="rect" coords="603,785,689,817" href="#name_role" title="name_role">
<area shape="rect" coords="429,939,515,971" href="#name_role" title="name_role">
</map>

````sql

    alter_user_def
             ::= 'ALTER' 'USER' ( name_user ( ',' name_user )* ( 'GRANT' | 'REVOKE' ) 'CONNECT' 'THROUGH' ( 'ENTERPRISE' 'USERS' | ( 'WITH' ( 'NO' 'ROLES' | 'ROLE' ( 'ALL' 'EXCEPT' )? name_role ( ',' name_role )* ) )? ) | name_user ( ( 'IDENTIFIED' ( 'BY' password | ( 'EXTERNALLY' | 'GLOBALLY' ) ( 'AS' name_external )? ) | ( 'DEFAULT' | 'TEMPORARY' ) 'TABLESPACE' name_tablespace | 'QUOTA' ( 'UNLIMITED' | 'INTNUM' name_unit? ) 'ON' name_tablespace | 'PROFILE' name_profile | 'DEFAULT' 'ROLE' ( 'ALL' ( 'EXCEPT' name_role ( ',' name_role )* )? | 'NONE' | name_role ( ',' name_role )* ) )+ | ( 'ACCOUNT' ( 'LOCK' | 'UNLOCK' ) | 'PASSWORD' 'EXPIRE' ) ) )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_user\_def: ##

![](diagram/drop_user_def.png)

<map name="drop_user_def.map">
<area shape="rect" coords="183,1,273,33" href="#name_user" title="name_user">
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
<area shape="rect" coords="405,33,515,65" href="#name_schema" title="name_schema">
<area shape="rect" coords="599,1,651,33" href="#table" title="table">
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
<area shape="rect" coords="135,33,287,65" href="#system_privilege_list" title="system_privilege_list">
<area shape="rect" coords="407,33,495,65" href="#obj_clause" title="obj_clause">
<area shape="rect" coords="593,1,733,33" href="#grantee_commalist" title="grantee_commalist">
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
<area shape="rect" coords="49,1,101,33" href="#table" title="table">
<area shape="rect" coords="169,45,287,77" href="#name_directory" title="name_directory">
<area shape="rect" coords="275,89,327,121" href="#table" title="table">
</map>

````sql

    obj_clause
             ::= table
               | 'DIRECTORY' name_directory
               | 'JAVA' ( 'SOURCE' | 'RESOURCE' ) table

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## grantee\_commalist: ##

![](diagram/grantee_commalist.png)

<map name="grantee_commalist.map">
<area shape="rect" coords="89,61,179,93" href="#name_user" title="name_user">
<area shape="rect" coords="89,105,175,137" href="#name_role" title="name_role">
<area shape="rect" coords="417,93,541,125" href="#name_password" title="name_password">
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
<area shape="rect" coords="143,33,295,65" href="#system_privilege_list" title="system_privilege_list">
<area shape="rect" coords="415,33,503,65" href="#obj_clause" title="obj_clause">
<area shape="rect" coords="621,1,761,33" href="#grantee_commalist" title="grantee_commalist">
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
<area shape="rect" coords="311,45,405,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="311,111,423,143" href="#procedure_call" title="procedure_call">
<area shape="rect" coords="507,143,599,175" href="#name_label" title="name_label">
<area shape="rect" coords="123,187,217,219" href="#function_ref" title="function_ref">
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
<area shape="rect" coords="369,17,459,49" href="#name_user" title="name_user">
<area shape="rect" coords="705,17,791,49" href="#name_role" title="name_role">
<area shape="rect" coords="539,61,667,93" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="539,105,669,137" href="#create_index_def" title="create_index_def">
<area shape="rect" coords="539,149,663,181" href="#create_user_def" title="create_user_def">
<area shape="rect" coords="539,193,615,225" href="#view_def" title="view_def">
</map>

````sql

    schema   ::= 'CREATE' 'SCHEMA' 'AUTHORIZATION' name_user ( 'CREATE' 'ROLE' name_role | create_table_def | create_index_def | create_user_def | view_def )+?

````

</p>
referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

## create\_table\_def: ##

![](diagram/create_table_def.png)

<map name="create_table_def.map">
<area shape="rect" coords="279,209,387,241" href="#name_module" title="name_module">
<area shape="rect" coords="519,45,571,77" href="#table" title="table">
<area shape="rect" coords="677,45,827,77" href="#base_table_element" title="base_table_element">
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
<area shape="rect" coords="389,65,499,97" href="#name_schema" title="name_schema">
<area shape="rect" coords="583,33,679,65" href="#name_index" title="name_index">
<area shape="rect" coords="779,1,831,33" href="#table" title="table">
<area shape="rect" coords="129,275,235,307" href="#name_column" title="name_column">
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
<area shape="rect" coords="195,1,285,33" href="#name_user" title="name_user">
<area shape="rect" coords="503,1,585,33" href="#password" title="password">
<area shape="rect" coords="689,77,779,109" href="#name_user" title="name_user">
<area shape="rect" coords="563,171,695,203" href="#name_tablespace" title="name_tablespace">
<area shape="rect" coords="495,335,581,367" href="#name_unit" title="name_unit">
<area shape="rect" coords="701,259,753,291" href="#table" title="table">
<area shape="rect" coords="371,379,473,411" href="#name_profile" title="name_profile">
</map>

````sql

    create_user_def
             ::= 'CREATE' 'USER' name_user 'IDENTIFIED' ( 'BY' password | ( 'EXTERNALLY' | 'GLOBALLY' ) ( 'AS' name_user )? ) ( ( 'DEFAULT' | 'TEMPORARY' ) 'TABLESPACE' name_tablespace | 'QUOTA' ( 'UNLIMITED' | 'INTNUM' name_unit? ) 'ON' table | 'PROFILE' name_profile )*?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema](#schema "schema")

</p>

## view\_def: ##

![](diagram/view_def.png)

<map name="view_def.map">
<area shape="rect" coords="215,45,267,77" href="#table" title="table">
<area shape="rect" coords="347,45,453,77" href="#name_column" title="name_column">
<area shape="rect" coords="107,155,199,187" href="#query_spec" title="query_spec">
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
<area shape="rect" coords="49,1,141,33" href="#column_def" title="column_def">
<area shape="rect" coords="49,45,199,77" href="#table_constraint_def" title="table_constraint_def">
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
<area shape="rect" coords="49,1,155,33" href="#name_column" title="name_column">
<area shape="rect" coords="215,45,343,77" href="#name_data_type" title="name_data_type">
<area shape="rect" coords="477,343,571,375" href="#function_ref" title="function_ref">
<area shape="rect" coords="477,387,531,419" href="#literal" title="literal">
<area shape="rect" coords="477,431,589,463" href="#name_variable" title="name_variable">
<area shape="rect" coords="487,563,613,595" href="#search_condition" title="search_condition">
<area shape="rect" coords="483,651,535,683" href="#table" title="table">
<area shape="rect" coords="661,651,767,683" href="#name_column" title="name_column">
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
<area shape="rect" coords="343,45,449,77" href="#name_column" title="name_column">
<area shape="rect" coords="303,177,409,209" href="#name_column" title="name_column">
<area shape="rect" coords="641,177,693,209" href="#table" title="table">
<area shape="rect" coords="819,177,925,209" href="#name_column" title="name_column">
<area shape="rect" coords="179,287,305,319" href="#search_condition" title="search_condition">
</map>

````sql

    table_constraint_def
             ::= ( 'UNIQUE' | 'PRIMARY' 'KEY' ) '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')'
               | 'FOREIGN' 'KEY' '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')' 'REFERENCES' table ( '(' ( name_column | 'STRING' ) ( ',' ( name_column | 'STRING' ) )* ')' )?
               | 'CHECK' '(' search_condition ')'

````

</p>
referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

------------------------------------------------------------------------

  --- ----------------------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------
      <nobr class="signature">... generated by [Railroad Diagram Generator](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")</nobr>   [![](diagram/rr-1.43.1194.png)](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")
  --- ----------------------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------

</p>

