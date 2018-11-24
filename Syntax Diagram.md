## plsql\_block\_sql\_list: ##

![](diagram/plsql_block_sql_list.png)

````sql

    plsql_block_sql_list
             ::= plsql_block
               | sql_list

````

no references


## plsql\_block: ##

![](diagram/plsql_block.png)

````sql

    plsql_block
             ::= plsql_body

````

referenced by:

-   [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")


## sql\_list: ##

![](diagram/sql_list.png)

````sql

    sql_list ::= ( sql ';' extra? )+

````

referenced by:

-   [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")


## extra: ##

![](diagram/extra.png)

````sql

    extra    ::= NAME ';'

````

referenced by:

-   [sql\_list](#sql_list "sql_list")


## DBLINK: ##

![](diagram/DBLINK.png)

````sql

    DBLINK   ::= '"@' [A-Za-z0-9_\$#.@]+ '"'

````

referenced by:

-   [table\_dblink](#table_dblink "table_dblink")


## NAME: ##

![](diagram/NAME.png)

````sql

    NAME     ::= [A-Za-z] [A-Za-z0-9_\$#@~]*

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")
-   [column](#column "column")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [column\_ref](#column_ref "column_ref")
-   [create\_index\_def](#create_index_def "create_index_def")
-   [create\_role\_def](#create_role_def "create_role_def")
-   [create\_user\_def](#create_user_def "create_user_def")
-   [cursor](#cursor "cursor")
-   [data\_type](#data_type "data_type")
-   [drop\_role\_def](#drop_role_def "drop_role_def")
-   [drop\_table\_def](#drop_table_def "drop_table_def")
-   [drop\_user\_def](#drop_user_def "drop_user_def")
-   [extra](#extra "extra")
-   [fun\_arg](#fun_arg "fun_arg")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")
-   [function\_ref](#function_ref "function_ref")
-   [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
-   [grantee\_revokee](#grantee_revokee "grantee_revokee")
-   [identified](#identified "identified")
-   [index\_name](#index_name "index_name")
-   [join\_ref](#join_ref "join_ref")
-   [on\_obj\_clause](#on_obj_clause "on_obj_clause")
-   [quota](#quota "quota")
-   [role\_list](#role_list "role_list")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")
-   [schema](#schema "schema")
-   [select\_field](#select_field "select_field")
-   [system\_privilege](#system_privilege "system_privilege")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_dblink](#table_dblink "table_dblink")
-   [table\_ref](#table_ref "table_ref")
-   [target](#target "target")
-   [tbl\_type](#tbl_type "tbl_type")
-   [user\_opt](#user_opt "user_opt")
-   [when\_action](#when_action "when_action")


## sql: ##

![](diagram/sql.png)

````sql

    sql      ::= manipulative_statement
               | schema

````

referenced by:

-   [sql\_list](#sql_list "sql_list")


## plsql\_body: ##

![](diagram/plsql_body.png)

````sql

    plsql_body
             ::= 'BEGIN' statement_pragma_list 'END' ';'

````

referenced by:

-   [plsql\_block](#plsql_block "plsql_block")


## statement\_pragma\_list: ##

![](diagram/statement_pragma_list.png)

````sql

    statement_pragma_list
             ::= statement_pragma+

````

referenced by:

-   [plsql\_body](#plsql_body "plsql_body")


## statement\_pragma: ##

![](diagram/statement_pragma.png)

````sql

    statement_pragma
             ::= assign_statement
               | close_statement
               | commit_statement
               | cursor_def
               | delete_statement_positioned
               | delete_statement_searched
               | fetch_statement
               | function_ref
               | insert_statement
               | open_statement
               | procedure_call
               | rollback_statement
               | select_statement
               | update_statement_positioned
               | update_statement_searched
               | 'WHENEVER' ( 'NOT' 'FOUND' | 'SQLERROR' ) when_action

````

referenced by:

-   [statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")


## assignment\_statement: ##

![](diagram/assignment_statement.png)

````sql

    assignment_statement
             ::= parameter ':=' scalar_opt_as_exp

````

no references


## procedure\_call: ##

![](diagram/procedure_call.png)

````sql

    procedure_call
             ::= 'CALL' function_ref

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## schema: ##

![](diagram/schema.png)

````sql

    schema   ::= 'CREATE' 'SCHEMA' 'AUTHORIZATION' NAME schema_element*

````

referenced by:

-   [sql](#sql "sql")


## schema\_element: ##

![](diagram/schema_element.png)

````sql

    schema_element
             ::= create_table_def
               | view_def
               | grant_def

````

referenced by:

-   [schema](#schema "schema")


## create\_role\_def: ##

![](diagram/create_role_def.png)

````sql

    create_role_def
             ::= 'CREATE' 'ROLE' NAME

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## create\_table\_def: ##

![](diagram/create_table_def.png)

````sql

    create_table_def
             ::= 'CREATE' tbl_scope? tbl_type? 'TABLE' table '(' ( base_table_element ( ',' base_table_element )* )? ')'

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")


## create\_user\_def: ##

![](diagram/create_user_def.png)

````sql

    create_user_def
             ::= 'CREATE' 'USER' NAME identified user_opt*

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_table\_def: ##

![](diagram/drop_table_def.png)

````sql

    drop_table_def
             ::= 'DROP' NAME? 'TABLE' ( 'IF' 'EXISTS' )? table ( ',' table )* ( 'RESTRICT' | 'CASCADE' )?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_role\_def: ##

![](diagram/drop_role_def.png)

````sql

    drop_role_def
             ::= 'DROP' 'ROLE' NAME

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_index\_def: ##

![](diagram/drop_index_def.png)

````sql

    drop_index_def
             ::= 'DROP' 'INDEX' ( index_name? 'FROM' table | index_name )

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## index\_name: ##

![](diagram/index_name.png)

````sql

    index_name
             ::= NAME ( '.' NAME )?

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [drop\_index\_def](#drop_index_def "drop_index_def")


## create\_index\_def: ##

![](diagram/create_index_def.png)

````sql

    create_index_def
             ::= 'CREATE' ( 'BITMAP' | 'KEYLIST' | 'HASHMAP' | 'UNIQUE' )? 'INDEX' index_name? 'ON' table_alias ( '(' NAME JSON? ( ',' NAME JSON? )* ')' )? ( 'NORM_WITH' STRING )? ( 'FILTER_WITH' STRING )?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## JSON: ##

![](diagram/JSON.png)

````sql

    JSON     ::= '|' [:{\[#] [^|]+ '|'

````

referenced by:

-   [column\_ref](#column_ref "column_ref")
-   [create\_index\_def](#create_index_def "create_index_def")
-   [function\_ref](#function_ref "function_ref")
-   [query\_term](#query_term "query_term")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## STRING: ##

![](diagram/STRING.png)

````sql

    STRING   ::= 'fun' [A-Za-z0-9,_]* '.'* '->' '.'* 'end.'
               | 'fun\s' ['A-Za-z0-9_]+ ':' ['A-Za-z0-9_]+ '/' [0-9]+ '.'
               | "'" [^\']* "''**"

````

referenced by:

-   [column](#column "column")
-   [create\_index\_def](#create_index_def "create_index_def")
-   [data\_type](#data_type "data_type")
-   [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
-   [literal](#literal "literal")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")


## tbl\_scope: ##

![](diagram/tbl_scope.png)

````sql

    tbl_scope
             ::= 'LOCAL'
               | 'CLUSTER'
               | 'SCHEMA'

````

referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")


## tbl\_type: ##

![](diagram/tbl_type.png)

````sql

    tbl_type ::= 'SET'
               | 'ORDERED_SET'
               | 'BAG'
               | NAME

````

referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")


## alter\_user\_def: ##

![](diagram/alter_user_def.png)

````sql

    alter_user_def
             ::= 'ALTER' 'USER' NAME ( ( ',' NAME )* proxy_clause | spec_item+ | NAME NAME )

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_user\_def: ##

![](diagram/drop_user_def.png)

````sql

    drop_user_def
             ::= 'DROP' 'USER' NAME 'CASCADE'?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## proxy\_clause: ##

![](diagram/proxy_clause.png)

````sql

    proxy_clause
             ::= ( 'GRANT' | 'REVOKE' ) 'CONNECT' 'THROUGH' ( 'ENTERPRISE' 'USERS' | db_user_proxy )

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")


## db\_user\_proxy: ##

![](diagram/db_user_proxy.png)

````sql

    db_user_proxy
             ::= proxy_with
               | proxy_with? 'AUTHENTICATION' 'REQUIRED'

````

referenced by:

-   [proxy\_clause](#proxy_clause "proxy_clause")


## proxy\_with: ##

![](diagram/proxy_with.png)

````sql

    proxy_with
             ::= 'WITH' ( 'NO' 'ROLES' | 'ROLE' ( 'ALL' 'EXCEPT' )? role_list )

````

referenced by:

-   [db\_user\_proxy](#db_user_proxy "db_user_proxy")


## spec\_item: ##

![](diagram/spec_item.png)

````sql

    spec_item
             ::= identified
               | user_opt
               | user_role

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")


## user\_role: ##

![](diagram/user_role.png)

````sql

    user_role
             ::= 'DEFAULT' 'ROLE' ( 'ALL' ( 'EXCEPT' role_list )? | NONE | role_list )

````

referenced by:

-   [spec\_item](#spec_item "spec_item")


## role\_list: ##

![](diagram/role_list.png)

````sql

    role_list
             ::= NAME ( ',' NAME )*

````

referenced by:

-   [proxy\_with](#proxy_with "proxy_with")
-   [user\_role](#user_role "user_role")


## identified: ##

![](diagram/identified.png)

````sql

    identified
             ::= IDENTIFIED ( ( 'BY' | EXTERNALLY 'AS' ) NAME | 'GLOBALLY' ( 'AS' NAME )? )

````

referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")
-   [spec\_item](#spec_item "spec_item")


## user\_opt: ##

![](diagram/user_opt.png)

````sql

    user_opt ::= ( ( 'DEFAULT' | 'TEMPORARY' ) 'TABLESPACE' | 'PROFILE' ) NAME
               | quota+

````

referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")
-   [spec\_item](#spec_item "spec_item")


## quota: ##

![](diagram/quota.png)

````sql

    quota    ::= 'QUOTA' ( 'UNLIMITED' | INTNUM NAME? ) 'ON' NAME

````

referenced by:

-   [user\_opt](#user_opt "user_opt")


## INTNUM: ##

![](diagram/INTNUM.png)

````sql

    INTNUM   ::= [0-9]+

````

referenced by:

-   [literal](#literal "literal")
-   [quota](#quota "quota")
-   [sgn\_num](#sgn_num "sgn_num")


## base\_table\_element: ##

![](diagram/base_table_element.png)

````sql

    base_table_element
             ::= column_def
               | table_constraint_def

````

referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")


## column\_def: ##

![](diagram/column_def.png)

````sql

    column_def
             ::= column data_type column_def_opt*

````

referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")


## column\_def\_opt: ##

![](diagram/column_def_opt.png)

````sql

    column_def_opt
             ::= 'NOT' 'NULL' ( 'UNIQUE' | 'PRIMARY' 'KEY' )?
               | 'DEFAULT' ( function_ref | literal | NAME | 'NULL' | 'USER' )
               | 'CHECK' '(' search_condition ')'
               | 'REFERENCES' table ( '(' column_commalist ')' )?

````

referenced by:

-   [column\_def](#column_def "column_def")


## table\_constraint\_def: ##

![](diagram/table_constraint_def.png)

````sql

    table_constraint_def
             ::= ( ( ( 'CONSTRAINT' NAME )? 'UNIQUE' | 'PRIMARY' 'KEY' ) '(' column_commalist | 'CHECK' '(' search_condition ) ')'
               | 'FOREIGN' 'KEY' '(' column_commalist ')' 'REFERENCES' table ( '(' column_commalist ')' )?

````

referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")


## column\_commalist: ##

![](diagram/column_commalist.png)

````sql

    column_commalist
             ::= column ( ',' column )*

````

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [insert\_statement](#insert_statement "insert_statement")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [view\_def](#view_def "view_def")


## view\_def: ##

![](diagram/view_def.png)

````sql

    view_def ::= 'CREATE' 'VIEW' table ( '(' column_commalist ')' )? 'AS' query_spec ( 'WITH' 'CHECK' 'OPTION' )?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")


## grant\_def: ##

![](diagram/grant_def.png)

````sql

    grant_def
             ::= 'GRANT' ( ( 'All' 'PRIVILEGES' | object_privilege ( ',' object_privilege )* ) on_obj_clause 'TO' ( grantee_identified_by | grantee_revokee ( ',' grantee_revokee )* ) ( 'WITH' ( 'GRANT' | 'HIERARCHY' ) 'OPTION' )? | ( 'All' 'PRIVILEGES' | system_privilege ( ',' system_privilege )* ) 'TO' ( grantee_identified_by | grantee_revokee ( ',' grantee_revokee )* ) ( 'WITH' ( 'ADMIN' | 'DELEGATE' ) 'OPTION' )? )

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")


## revoke\_def: ##

![](diagram/revoke_def.png)

````sql

    revoke_def
             ::= 'REVOKE' ( ( 'All' 'PRIVILEGES' | object_privilege ( ',' object_privilege )* ) on_obj_clause 'FROM' grantee_revokee ( ',' grantee_revokee )* ( 'CASCADE' 'CONSTRAINTS' | 'FORCE' )? | ( 'All' 'PRIVILEGES' | system_privilege ( ',' system_privilege )* ) 'FROM' grantee_revokee ( ',' grantee_revokee )* )

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## object\_privilege: ##

![](diagram/object_privilege.png)

````sql

    object_privilege
             ::= 'ALL'
               | 'ALTER'
               | 'DELETE'
               | 'EXECUTE'
               | 'INDEX'
               | 'INSERT'
               | 'REFERENCES'
               | 'SELECT'
               | 'UPDATE'

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")


## on\_obj\_clause: ##

![](diagram/on_obj_clause.png)

````sql

    on_obj_clause
             ::= 'ON' ( table | 'DIRECTORY' NAME )

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")


## system\_privilege: ##

![](diagram/system_privilege.png)

````sql

    system_privilege
             ::= 'ADMIN'
               | 'ALL'
               | ( 'ALTER' | 'CREATE' | 'DROP' ) 'ANY' ( 'INDEX' | 'MATERIALIZED'? 'VIEW' | 'TABLE' )
               | 'CREATE' ( 'MATERIALIZED'? 'VIEW' | 'TABLE' )
               | ( 'DELETE' | 'INSERT' | 'SELECT' | 'UPDATE' ) 'ANY' 'TABLE'
               | NAME

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")


## grantee\_revokee: ##

![](diagram/grantee_revokee.png)

````sql

    grantee_revokee
             ::= NAME
               | 'PUBLIC'

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")


## grantee\_identified\_by: ##

![](diagram/grantee_identified_by.png)

````sql

    grantee_identified_by
             ::= NAME 'IDENTIFIED' 'BY' STRING

````

referenced by:

-   [grant\_def](#grant_def "grant_def")


## cursor\_def: ##

![](diagram/cursor_def.png)

````sql

    cursor_def
             ::= 'CURSOR' cursor 'IS' query_exp

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## order\_by\_clause: ##

![](diagram/order_by_clause.png)

````sql

    order_by_clause
             ::= 'ORDER' 'BY' ordering_spec ( ',' ordering_spec )*

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## ordering\_spec: ##

![](diagram/ordering_spec.png)

````sql

    ordering_spec
             ::= scalar_exp ( 'ASC' | 'DESC' )?

````

referenced by:

-   [order\_by\_clause](#order_by_clause "order_by_clause")


## manipulative\_statement: ##

![](diagram/manipulative_statement.png)

````sql

    manipulative_statement
             ::= alter_user_def
               | create_index_def
               | create_role_def
               | create_table_def
               | create_user_def
               | delete_statement_positioned
               | delete_statement_searched
               | drop_index_def
               | drop_role_def
               | drop_table_def
               | drop_user_def
               | grant_def
               | insert_statement
               | revoke_def
               | select_statement
               | truncate_table
               | update_statement_positioned
               | update_statement_searched
               | view_def

````

referenced by:

-   [sql](#sql "sql")


## truncate\_table: ##

![](diagram/truncate_table.png)

````sql

    truncate_table
             ::= 'TRUNCATE' 'TABLE' table ( ( 'PRESERVE' | 'PURGE' ) 'MATERIALIZED' 'VIEW' 'LOG' )? ( ( 'DROP' | 'REUSE' ) 'STORAGE' )?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## close\_statement: ##

![](diagram/close_statement.png)

````sql

    close_statement
             ::= 'CLOSE' cursor

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## commit\_statement: ##

![](diagram/commit_statement.png)

````sql

    commit_statement
             ::= 'COMMIT' 'WORK'?

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## delete\_statement\_positioned: ##

![](diagram/delete_statement_positioned.png)

````sql

    delete_statement_positioned
             ::= 'DELETE' 'FROM' table_dblink 'WHERE' 'CURRENT' 'OF' cursor returning?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## delete\_statement\_searched: ##

![](diagram/delete_statement_searched.png)

````sql

    delete_statement_searched
             ::= 'DELETE' 'FROM' table_dblink where_clause? returning?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## fetch\_statement: ##

![](diagram/fetch_statement.png)

````sql

    fetch_statement
             ::= 'FETCH' cursor 'INTO' target_commalist

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## insert\_statement: ##

![](diagram/insert_statement.png)

````sql

    insert_statement
             ::= 'INSERT' 'INTO' table_table_alias ( ( '(' column_commalist ')' )? ( ( 'VALUES' '(' scalar_opt_as_exp ( ',' scalar_opt_as_exp )* | '(' query_spec ) ')' | query_spec ) returning? )?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## open\_statement: ##

![](diagram/open_statement.png)

````sql

    open_statement
             ::= 'OPEN' cursor

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## rollback\_statement: ##

![](diagram/rollback_statement.png)

````sql

    rollback_statement
             ::= 'ROLLBACK' 'WORK'?

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## select\_statement: ##

![](diagram/select_statement.png)

````sql

    select_statement
             ::= query_exp

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## update\_statement\_positioned: ##

![](diagram/update_statement_positioned.png)

````sql

    update_statement_positioned
             ::= 'UPDATE' table_dblink 'SET' assignment_commalist 'WHERE' 'CURRENT' 'OF' cursor returning?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## assignment\_commalist: ##

![](diagram/assignment_commalist.png)

````sql

    assignment_commalist
             ::= assignment ( ',' assignment )*

````

referenced by:

-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## assignment: ##

![](diagram/assignment.png)

````sql

    assignment
             ::= column '=' scalar_opt_as_exp

````

referenced by:

-   [assignment\_commalist](#assignment_commalist "assignment_commalist")


## update\_statement\_searched: ##

![](diagram/update_statement_searched.png)

````sql

    update_statement_searched
             ::= 'UPDATE' table_dblink 'SET' assignment_commalist where_clause? returning?

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## target\_commalist: ##

![](diagram/target_commalist.png)

````sql

    target_commalist
             ::= target ( ',' target )*

````

referenced by:

-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [query\_spec](#query_spec "query_spec")


## target: ##

![](diagram/target.png)

````sql

    target   ::= NAME
               | parameter_ref

````

referenced by:

-   [target\_commalist](#target_commalist "target_commalist")


## query\_exp: ##

![](diagram/query_exp.png)

````sql

    query_exp
             ::= query_term ( ( 'UNION' 'ALL'? | 'INTERSECT' | 'MINUS' ) query_term )*

````

referenced by:

-   [cursor\_def](#cursor_def "cursor_def")
-   [query\_term](#query_term "query_term")
-   [select\_statement](#select_statement "select_statement")
-   [subquery](#subquery "subquery")


## returning: ##

![](diagram/returning.png)

````sql

    returning
             ::= ( 'RETURNING' | 'RETURN' ) selection 'INTO' selection

````

referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [insert\_statement](#insert_statement "insert_statement")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## query\_term: ##

![](diagram/query_term.png)

````sql

    query_term
             ::= query_spec
               | '(' query_exp ')' JSON?

````

referenced by:

-   [join\_ref](#join_ref "join_ref")
-   [query\_exp](#query_exp "query_exp")
-   [table\_ref](#table_ref "table_ref")


## query\_spec: ##

![](diagram/query_spec.png)

````sql

    query_spec
             ::= 'SELECT' HINT? ( 'ALL' | 'DISTINCT' )? selection ( 'INTO' target_commalist )? table_exp

````

referenced by:

-   [insert\_statement](#insert_statement "insert_statement")
-   [query\_term](#query_term "query_term")
-   [view\_def](#view_def "view_def")


## HINT: ##

![](diagram/HINT.png)

````sql

    HINT     ::= '/*' [^\*/]* '*/'

````

referenced by:

-   [query\_spec](#query_spec "query_spec")


## selection: ##

![](diagram/selection.png)

````sql

    selection
             ::= select_field_commalist

````

referenced by:

-   [query\_spec](#query_spec "query_spec")
-   [returning](#returning "returning")


## select\_field: ##

![](diagram/select_field.png)

````sql

    select_field
             ::= case_when_exp ( 'AS'? NAME )?
               | scalar_opt_as_exp
               | '*'

````

referenced by:

-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")


## select\_field\_commalist: ##

![](diagram/select_field_commalist.png)

````sql

    select_field_commalist
             ::= select_field ( ',' select_field )*

````

referenced by:

-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [selection](#selection "selection")


## case\_when\_exp: ##

![](diagram/case_when_exp.png)

````sql

    case_when_exp
             ::= '(' case_when_exp ')'
               | 'CASE' scalar_opt_as_exp? case_when_then_list ( 'ELSE' scalar_opt_as_exp )? 'END'

````

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [fun\_arg](#fun_arg "fun_arg")
-   [select\_field](#select_field "select_field")


## case\_when\_then\_list: ##

![](diagram/case_when_then_list.png)

````sql

    case_when_then_list
             ::= case_when_then+

````

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")


## case\_when\_then: ##

![](diagram/case_when_then.png)

````sql

    case_when_then
             ::= 'WHEN' search_condition 'THEN' scalar_opt_as_exp

````

referenced by:

-   [case\_when\_then\_list](#case_when_then_list "case_when_then_list")


## from\_column: ##

![](diagram/from_column.png)

````sql

    from_column
             ::= table_ref
               | '(' join_clause ')'
               | join_clause

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## table\_exp: ##

![](diagram/table_exp.png)

````sql

    table_exp
             ::= 'FROM' from_column+ where_clause? hierarchical_query_clause? ( 'GROUP' 'BY' column_ref_commalist )? ( 'HAVING' search_condition )? order_by_clause?

````

referenced by:

-   [query\_spec](#query_spec "query_spec")


## join: ##

![](diagram/join.png)

````sql

    join     ::= inner_cross_join
               | outer_join

````

referenced by:

-   [join\_clause](#join_clause "join_clause")


## join\_clause: ##

![](diagram/join_clause.png)

````sql

    join_clause
             ::= table_ref join+

````

referenced by:

-   [from\_column](#from_column "from_column")


## inner\_cross\_join: ##

![](diagram/inner_cross_join.png)

````sql

    inner_cross_join
             ::= 'INNER'? 'JOIN' join_ref join_on_or_using_clause
               | ( 'CROSS' | 'NATURAL' 'INNER'? ) 'JOIN' join_ref

````

referenced by:

-   [join](#join "join")


## join\_on\_or\_using\_clause: ##

![](diagram/join_on_or_using_clause.png)

````sql

    join_on_or_using_clause
             ::= 'ON' search_condition
               | 'USING' '(' select_field_commalist ')'

````

referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")


## outer\_join: ##

![](diagram/outer_join.png)

````sql

    outer_join
             ::= query_partition_clause? 'NATURAL'? outer_join_type 'JOIN' join_ref query_partition_clause? join_on_or_using_clause?

````

referenced by:

-   [join](#join "join")


## query\_partition\_clause: ##

![](diagram/query_partition_clause.png)

````sql

    query_partition_clause
             ::= 'PARTITION' 'BY' ( '(' scalar_exp_commalist ')' | scalar_exp_commalist )

````

referenced by:

-   [outer\_join](#outer_join "outer_join")


## outer\_join\_type: ##

![](diagram/outer_join_type.png)

````sql

    outer_join_type
             ::= ( 'FULL' | 'LEFT' | 'RIGHT' ) 'OUTER'?

````

referenced by:

-   [outer\_join](#outer_join "outer_join")


## table\_ref: ##

![](diagram/table_ref.png)

````sql

    table_ref
             ::= table_dblink
               | query_term NAME?

````

referenced by:

-   [from\_column](#from_column "from_column")
-   [join\_clause](#join_clause "join_clause")


## join\_ref: ##

![](diagram/join_ref.png)

````sql

    join_ref ::= table_dblink
               | query_term NAME?

````

referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")


## hierarchical\_query\_clause: ##

![](diagram/hierarchical_query_clause.png)

````sql

    hierarchical_query_clause
             ::= ( 'START' 'WITH' search_condition 'CONNECT' 'BY' 'NOCYCLE'? | 'CONNECT' 'BY' 'NOCYCLE'? search_condition 'START' 'WITH' ) search_condition

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## where\_clause: ##

![](diagram/where_clause.png)

````sql

    where_clause
             ::= 'WHERE' search_condition

````

referenced by:

-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [table\_exp](#table_exp "table_exp")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## column\_ref\_commalist: ##

![](diagram/column_ref_commalist.png)

````sql

    column_ref_commalist
             ::= ( column_ref | function_ref ) ( ',' ( column_ref | function_ref ) )*

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## search\_condition: ##

![](diagram/search_condition.png)

````sql

    search_condition
             ::= ( search_condition ( 'AND' | 'OR' ) | 'NOT' ) search_condition
               | '(' search_condition ')'
               | predicate

````

referenced by:

-   [case\_when\_then](#case_when_then "case_when_then")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")
-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [search\_condition](#search_condition "search_condition")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_exp](#table_exp "table_exp")
-   [where\_clause](#where_clause "where_clause")


## predicate: ##

![](diagram/predicate.png)

````sql

    predicate
             ::= comparison_predicate
               | between_predicate
               | like_predicate
               | test_for_null
               | in_predicate
               | all_or_any_predicate
               | existence_test

````

referenced by:

-   [search\_condition](#search_condition "search_condition")


## comparison\_predicate: ##

![](diagram/comparison_predicate.png)

````sql

    comparison_predicate
             ::= scalar_opt_as_exp
               | ( scalar_exp ( '=' | COMPARISON ) 'PRIOR' | 'PRIOR' scalar_exp ( '=' | COMPARISON ) ) scalar_exp

````

referenced by:

-   [predicate](#predicate "predicate")


## COMPARISON: ##

![](diagram/COMPARISON.png)

````sql

    COMPARISON
             ::= '!='
               | '^='
               | '<>'
               | '<'
               | '>'
               | '<='
               | '>='

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [fun\_arg](#fun_arg "fun_arg")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")


## between\_predicate: ##

![](diagram/between_predicate.png)

````sql

    between_predicate
             ::= scalar_exp 'NOT'? 'BETWEEN' scalar_exp 'AND' scalar_exp

````

referenced by:

-   [predicate](#predicate "predicate")


## like\_predicate: ##

![](diagram/like_predicate.png)

````sql

    like_predicate
             ::= scalar_exp 'NOT'? 'LIKE' scalar_exp ( 'ESCAPE' atom )?

````

referenced by:

-   [predicate](#predicate "predicate")


## test\_for\_null: ##

![](diagram/test_for_null.png)

````sql

    test_for_null
             ::= scalar_exp 'IS' 'NOT'? 'NULL'

````

referenced by:

-   [predicate](#predicate "predicate")


## in\_predicate: ##

![](diagram/in_predicate.png)

````sql

    in_predicate
             ::= scalar_exp 'NOT'? 'IN' ( '(' ( subquery | scalar_exp_commalist ) ')' | scalar_exp )

````

referenced by:

-   [predicate](#predicate "predicate")


## all\_or\_any\_predicate: ##

![](diagram/all_or_any_predicate.png)

````sql

    all_or_any_predicate
             ::= scalar_exp ( '=' | COMPARISON ) ( 'ANY' | 'ALL' | 'SOME' ) subquery

````

referenced by:

-   [predicate](#predicate "predicate")


## existence\_test: ##

![](diagram/existence_test.png)

````sql

    existence_test
             ::= 'EXISTS' subquery

````

referenced by:

-   [predicate](#predicate "predicate")


## table\_coll\_expr: ##

![](diagram/table_coll_expr.png)

````sql

    table_coll_expr
             ::= TABLE '(' ( column_ref | function_ref | subquery ) ')'

````

referenced by:

-   [table\_dblink](#table_dblink "table_dblink")


## subquery: ##

![](diagram/subquery.png)

````sql

    subquery ::= query_exp

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [existence\_test](#existence_test "existence_test")
-   [fun\_arg](#fun_arg "fun_arg")
-   [in\_predicate](#in_predicate "in_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")


## scalar\_opt\_as\_exp: ##

![](diagram/scalar_opt_as_exp.png)

````sql

    scalar_opt_as_exp
             ::= scalar_exp ( ( '=' | COMPARISON ) scalar_exp | AS? NAME )?

````

referenced by:

-   [assignment](#assignment "assignment")
-   [assignment\_statement](#assignment_statement "assignment_statement")
-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [case\_when\_then](#case_when_then "case_when_then")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [insert\_statement](#insert_statement "insert_statement")
-   [scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
-   [select\_field](#select_field "select_field")


## scalar\_exp: ##

![](diagram/scalar_exp.png)

````sql

    scalar_exp
             ::= scalar_sub_exp ( '||' scalar_sub_exp )*

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [between\_predicate](#between_predicate "between_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [function\_ref](#function_ref "function_ref")
-   [in\_predicate](#in_predicate "in_predicate")
-   [like\_predicate](#like_predicate "like_predicate")
-   [ordering\_spec](#ordering_spec "ordering_spec")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")
-   [test\_for\_null](#test_for_null "test_for_null")


## scalar\_sub\_exp: ##

![](diagram/scalar_sub_exp.png)

````sql

    scalar_sub_exp
             ::= ( scalar_sub_exp ( '+' | '-' | '*' | '/' | 'div' ) | '+' | '-' ) scalar_sub_exp
               | 'NULL'
               | atom
               | subquery
               | column_ref
               | function_ref
               | '(' scalar_sub_exp ')' JSON?

````

referenced by:

-   [scalar\_exp](#scalar_exp "scalar_exp")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## scalar\_exp\_commalist: ##

![](diagram/scalar_exp_commalist.png)

````sql

    scalar_exp_commalist
             ::= scalar_opt_as_exp ( ',' scalar_opt_as_exp )*

````

referenced by:

-   [in\_predicate](#in_predicate "in_predicate")
-   [query\_partition\_clause](#query_partition_clause "query_partition_clause")


## atom: ##

![](diagram/atom.png)

````sql

    atom     ::= parameter_ref
               | literal
               | 'USER'

````

referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [like\_predicate](#like_predicate "like_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## parameter\_ref: ##

![](diagram/parameter_ref.png)

````sql

    parameter_ref
             ::= parameter ( 'INDICATOR'? parameter )?

````

referenced by:

-   [atom](#atom "atom")
-   [target](#target "target")


## function\_ref: ##

![](diagram/function_ref.png)

````sql

    function_ref
             ::= ( NAME ( '.' NAME ( '.' NAME )? )? '(' ( fun_args | fun_args_named )? ')' | 'FUNS' ( '(' ( fun_args | fun_args_named | '*' | 'DISTINCT' column_ref | 'ALL' scalar_exp )? ')' )? ) JSON*

````

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [procedure\_call](#procedure_call "procedure_call")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [statement\_pragma](#statement_pragma "statement_pragma")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")


## fun\_args: ##

![](diagram/fun_args.png)

````sql

    fun_args ::= fun_arg ( ',' fun_arg )*

````

referenced by:

-   [function\_ref](#function_ref "function_ref")


## fun\_arg: ##

![](diagram/fun_arg.png)

````sql

    fun_arg  ::= '(' fun_arg ')'
               | atom
               | case_when_exp
               | column_ref
               | fun_arg ( 'AS'? NAME | ( '*' | '+' | '-' | '/' | '=' | 'div' | '||' | COMPARISON ) fun_arg )
               | function_ref
               | 'NULL'
               | subquery
               | ( '+' | '-' ) fun_arg

````

referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [fun\_args](#fun_args "fun_args")


## fun\_args\_named: ##

![](diagram/fun_args_named.png)

````sql

    fun_args_named
             ::= fun_arg_named ( ',' fun_arg_named )*

````

referenced by:

-   [function\_ref](#function_ref "function_ref")


## fun\_arg\_named: ##

![](diagram/fun_arg_named.png)

````sql

    fun_arg_named
             ::= NAME '=>' ( literal | NAME | parameter )

````

referenced by:

-   [fun\_args\_named](#fun_args_named "fun_args_named")


## literal: ##

![](diagram/literal.png)

````sql

    literal  ::= STRING
               | INTNUM
               | APPROXNUM

````

referenced by:

-   [atom](#atom "atom")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")


## APPROXNUM: ##

![](diagram/APPROXNUM.png)

````sql

    APPROXNUM
             ::= ( '.' [0-9] | [0-9]+ '.'? ) [0-9]* ( [eE] [+#x2D]? [0-9]+ )? [fFdD]?

````

referenced by:

-   [literal](#literal "literal")


## table: ##

![](diagram/table.png)

````sql

    table    ::= NAME ( '.' NAME )?
               | parameter
               | STRING

````

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [create\_table\_def](#create_table_def "create_table_def")
-   [drop\_index\_def](#drop_index_def "drop_index_def")
-   [drop\_table\_def](#drop_table_def "drop_table_def")
-   [on\_obj\_clause](#on_obj_clause "on_obj_clause")
-   [table\_alias](#table_alias "table_alias")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [truncate\_table](#truncate_table "truncate_table")
-   [view\_def](#view_def "view_def")


## table\_alias: ##

![](diagram/table_alias.png)

````sql

    table_alias
             ::= ( NAME ( '.' NAME )? | parameter | STRING ) NAME
               | table

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [table\_dblink](#table_dblink "table_dblink")


## table\_dblink: ##

![](diagram/table_dblink.png)

````sql

    table_dblink
             ::= ( NAME ( '.' NAME )? | parameter ) DBLINK NAME?
               | table_alias
               | table_coll_expr

````

referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [join\_ref](#join_ref "join_ref")
-   [table\_ref](#table_ref "table_ref")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## column\_ref: ##

![](diagram/column_ref.png)

````sql

    column_ref
             ::= ( NAME ( '.' NAME ( '.' NAME )? )? )? JSON
               | NAME ( ( '.' NAME ( '.' NAME )? )? ( '(' '+' ')' )? | '.' ( NAME '.' )? '*' )

````

referenced by:

-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [function\_ref](#function_ref "function_ref")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")


## data\_type: ##

![](diagram/data_type.png)

````sql

    data_type
             ::= STRING
               | NAME ( '(' sgn_num ( ',' sgn_num )? ')' )?

````

referenced by:

-   [column\_def](#column_def "column_def")


## sgn\_num: ##

![](diagram/sgn_num.png)

````sql

    sgn_num  ::= '-'? INTNUM

````

referenced by:

-   [data\_type](#data_type "data_type")


## column: ##

![](diagram/column.png)

````sql

    column   ::= NAME
               | STRING

````

referenced by:

-   [assignment](#assignment "assignment")
-   [column\_commalist](#column_commalist "column_commalist")
-   [column\_def](#column_def "column_def")


## cursor: ##

![](diagram/cursor.png)

````sql

    cursor   ::= NAME

````

referenced by:

-   [close\_statement](#close_statement "close_statement")
-   [cursor\_def](#cursor_def "cursor_def")
-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [open\_statement](#open_statement "open_statement")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")


## parameter: ##

![](diagram/parameter.png)

````sql

    parameter
             ::= PARAMETER

````

referenced by:

-   [assignment\_statement](#assignment_statement "assignment_statement")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")
-   [parameter\_ref](#parameter_ref "parameter_ref")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")
-   [table\_dblink](#table_dblink "table_dblink")


## PARAMETER: ##

![](diagram/PARAMETER.png)

````sql

    PARAMETER
             ::= ':' [A-Za-z0-9_\.]+

````

referenced by:

-   [parameter](#parameter "parameter")


## when\_action: ##

![](diagram/when_action.png)

````sql

    when_action
             ::= 'GOTO' NAME
               | 'CONTINUE'

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


------------------------------------------------------------------------

  --- ---------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------
      ... generated by [Railroad Diagram Generator](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui"){.signature}   [![](diagram/rr-1.54.1745.png)](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")
  --- ---------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------


