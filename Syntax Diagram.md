## plsql\_block\_sql\_list: ##

![](diagram/plsql_block_sql_list.png)

````sql

`                                `
<div>

[plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

````

<div>

         ::= [plsql\_block](#plsql_block "plsql_block")

````

<div>

           | [sql\_list](#sql_list "sql_list")

````

````

no references


## plsql\_block: ##

![](diagram/plsql_block.png)

````sql

`                                `
<div>

[plsql\_block](#plsql_block "plsql_block")

````

<div>

         ::= [plsql\_body](#plsql_body "plsql_body")

````

````

referenced by:

-   [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")


## sql\_list: ##

![](diagram/sql_list.png)

````sql

`                                `
<div>

[sql\_list](#sql_list "sql_list") ::= ( [sql](#sql "sql") ';'
[extra](#extra "extra")? )+

````

````

referenced by:

-   [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")


## extra: ##

![](diagram/extra.png)

````sql

`                                `
<div>

[extra](#extra "extra")    ::= [NAME](#NAME "NAME") ';'

````

````

referenced by:

-   [sql\_list](#sql_list "sql_list")


## DBLINK: ##

![](diagram/DBLINK.png)

````sql

`                                `
<div>

[DBLINK](#DBLINK "DBLINK")   ::= '"@' \[A-Za-z0-9\_\\\$\#.@\]+ '"'

````

````

referenced by:

-   [identifier](#identifier "identifier")
-   [table\_dblink](#table_dblink "table_dblink")


## NAME: ##

![](diagram/NAME.png)

````sql

`                                `
<div>

[NAME](#NAME "NAME")     ::= \[A-Za-z\] \[A-Za-z0-9\_\\\$\#@\~\]\*

````

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")
-   [case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")
-   [data\_type](#data_type "data_type")
-   [extra](#extra "extra")
-   [fun\_arg](#fun_arg "fun_arg")
-   [function\_name](#function_name "function_name")
-   [identifier](#identifier "identifier")
-   [join\_ref](#join_ref "join_ref")
-   [role\_list](#role_list "role_list")
-   [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")
-   [select\_field](#select_field "select_field")
-   [system\_privilege](#system_privilege "system_privilege")
-   [table\_alias](#table_alias "table_alias")
-   [table\_dblink](#table_dblink "table_dblink")
-   [table\_ref](#table_ref "table_ref")
-   [tbl\_type](#tbl_type "tbl_type")


## sql: ##

![](diagram/sql.png)

````sql

`                                `
<div>

[sql](#sql "sql")      ::=
[manipulative\_statement](#manipulative_statement "manipulative_statement")

````

<div>

           | [schema](#schema "schema")

````

````

referenced by:

-   [sql\_list](#sql_list "sql_list")


## plsql\_body: ##

![](diagram/plsql_body.png)

````sql

`                                `
<div>

[plsql\_body](#plsql_body "plsql_body")

````

<div>

         ::= 'BEGIN'
[statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")
'END' ';'

````

````

referenced by:

-   [plsql\_block](#plsql_block "plsql_block")


## statement\_pragma\_list: ##

![](diagram/statement_pragma_list.png)

````sql

`                                `
<div>

[statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")

````

<div>

         ::= [statement\_pragma](#statement_pragma "statement_pragma")+

````

````

referenced by:

-   [plsql\_body](#plsql_body "plsql_body")


## statement\_pragma: ##

![](diagram/statement_pragma.png)

````sql

`                                `
<div>

[statement\_pragma](#statement_pragma "statement_pragma")

````

<div>

         ::= [assign\_statement](#assign_statement "assign_statement")

````

<div>

           | [close\_statement](#close_statement "close_statement")

````

<div>

           | [commit\_statement](#commit_statement "commit_statement")

````

<div>

           | [cursor\_def](#cursor_def "cursor_def")

````

<div>

           |
[delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")

````

<div>

           |
[delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")

````

<div>

           | [fetch\_statement](#fetch_statement "fetch_statement")

````

<div>

           | [function\_ref](#function_ref "function_ref")

````

<div>

           | [insert\_statement](#insert_statement "insert_statement")

````

<div>

           | [open\_statement](#open_statement "open_statement")

````

<div>

           | [procedure\_call](#procedure_call "procedure_call")

````

<div>

           |
[rollback\_statement](#rollback_statement "rollback_statement")

````

<div>

           | [select\_statement](#select_statement "select_statement")

````

<div>

           |
[update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

````

<div>

           |
[update\_statement\_searched](#update_statement_searched "update_statement_searched")

````

<div>

           | 'WHENEVER' ( 'NOT' 'FOUND' | 'SQLERROR' )
[when\_action](#when_action "when_action")

````

````

referenced by:

-   [statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")


## assignment\_statement: ##

![](diagram/assignment_statement.png)

````sql

`                                `
<div>

[assignment\_statement](#assignment_statement "assignment_statement")

````

<div>

         ::= [parameter](#parameter "parameter") ':='
[scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

````

````

no references


## procedure\_call: ##

![](diagram/procedure_call.png)

````sql

`                                `
<div>

[procedure\_call](#procedure_call "procedure_call")

````

<div>

         ::= 'CALL' [function\_ref](#function_ref "function_ref")

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## schema: ##

![](diagram/schema.png)

````sql

`                                `
<div>

[schema](#schema "schema")   ::= 'CREATE' 'SCHEMA' 'AUTHORIZATION'
[identifier](#identifier "identifier")
[schema\_element\_list](#schema_element_list "schema_element_list")?

````

````

referenced by:

-   [sql](#sql "sql")


## schema\_element\_list: ##

![](diagram/schema_element_list.png)

````sql

`                                `
<div>

[schema\_element\_list](#schema_element_list "schema_element_list")

````

<div>

         ::= [schema\_element](#schema_element "schema_element")+

````

````

referenced by:

-   [schema](#schema "schema")


## schema\_element: ##

![](diagram/schema_element.png)

````sql

`                                `
<div>

[schema\_element](#schema_element "schema_element")

````

<div>

         ::= [create\_table\_def](#create_table_def "create_table_def")

````

<div>

           | [view\_def](#view_def "view_def")

````

<div>

           | [grant\_def](#grant_def "grant_def")

````

````

referenced by:

-   [schema\_element\_list](#schema_element_list "schema_element_list")


## create\_role\_def: ##

![](diagram/create_role_def.png)

````sql

`                                `
<div>

[create\_role\_def](#create_role_def "create_role_def")

````

<div>

         ::= 'CREATE' 'ROLE' [identifier](#identifier "identifier")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## create\_table\_def: ##

![](diagram/create_table_def.png)

````sql

`                                `
<div>

[create\_table\_def](#create_table_def "create_table_def")

````

<div>

         ::= 'CREATE' [create\_opts](#create_opts "create_opts")?
'TABLE' [table](#table "table") '(' (
[base\_table\_element](#base_table_element "base_table_element") ( ','
[base\_table\_element](#base_table_element "base_table_element") )\* )?
')'

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")


## create\_user\_def: ##

![](diagram/create_user_def.png)

````sql

`                                `
<div>

[create\_user\_def](#create_user_def "create_user_def")

````

<div>

         ::= 'CREATE' 'USER' [identifier](#identifier "identifier")
[identified](#identified "identified")
[user\_opts\_list](#user_opts_list "user_opts_list")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## create\_index\_def: ##

![](diagram/create_index_def.png)

````sql

`                                `
<div>

[create\_index\_def](#create_index_def "create_index_def")

````

<div>

         ::= 'CREATE'
[create\_index\_opts](#create_index_opts "create_index_opts")? 'INDEX'
[index\_name](#index_name "index_name")? 'ON'
[table\_alias](#table_alias "table_alias")
[create\_index\_spec](#create_index_spec "create_index_spec")?
[create\_index\_norm](#create_index_norm "create_index_norm")?
[create\_index\_filter](#create_index_filter "create_index_filter")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## create\_index\_opts: ##

![](diagram/create_index_opts.png)

````sql

`                                `
<div>

[create\_index\_opts](#create_index_opts "create_index_opts")

````

<div>

         ::= 'BITMAP'

````

<div>

           | 'HASHMAP'

````

<div>

           | 'KEYLIST'

````

<div>

           | 'UNIQUE'

````

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")


## index\_name: ##

![](diagram/index_name.png)

````sql

`                                `
<div>

[index\_name](#index_name "index_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [drop\_index\_def](#drop_index_def "drop_index_def")


## create\_index\_spec: ##

![](diagram/create_index_spec.png)

````sql

`                                `
<div>

[create\_index\_spec](#create_index_spec "create_index_spec")

````

<div>

         ::= '('
[create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")
')'

````

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")


## create\_index\_spec\_items: ##

![](diagram/create_index_spec_items.png)

````sql

`                                `
<div>

[create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

````

<div>

         ::=
[create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
( ','
[create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")
)\*

````

````

referenced by:

-   [create\_index\_spec](#create_index_spec "create_index_spec")
-   [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")


## create\_index\_spec\_column: ##

![](diagram/create_index_spec_column.png)

````sql

`                                `
<div>

[create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")

````

<div>

         ::= [identifier](#identifier "identifier")
[JSON](#JSON "JSON")?

````

````

referenced by:

-   [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")


## JSON: ##

![](diagram/JSON.png)

````sql

`                                `
<div>

[JSON](#JSON "JSON")     ::= '|' \[:{\\\[\#\] \[\^|\]+ '|'

````

````

referenced by:

-   [column\_ref](#column_ref "column_ref")
-   [create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
-   [function\_ref](#function_ref "function_ref")
-   [identifier](#identifier "identifier")
-   [query\_term](#query_term "query_term")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## create\_index\_norm: ##

![](diagram/create_index_norm.png)

````sql

`                                `
<div>

[create\_index\_norm](#create_index_norm "create_index_norm")

````

<div>

         ::= [NORM\_WITH](#NORM_WITH "NORM_WITH")
[STRING](#STRING "STRING")

````

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")


## STRING: ##

![](diagram/STRING.png)

````sql

`                                `
<div>

[STRING](#STRING "STRING")   ::= 'fun' \[A-Za-z0-9,\_\]\* '.'\* '-&gt;'
'.'\* 'end.'

````

<div>

           | 'fun\\s' \['A-Za-z0-9\_\]+ ':' \['A-Za-z0-9\_\]+ '/'

````

<div>

           | "'" \[\^\\'\]\* "''\*\*"

````

````

referenced by:

-   [create\_index\_filter](#create_index_filter "create_index_filter")
-   [create\_index\_norm](#create_index_norm "create_index_norm")
-   [data\_type](#data_type "data_type")
-   [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
-   [literal](#literal "literal")


## create\_index\_filter: ##

![](diagram/create_index_filter.png)

````sql

`                                `
<div>

[create\_index\_filter](#create_index_filter "create_index_filter")

````

<div>

         ::= [FILTER\_WITH](#FILTER_WITH "FILTER_WITH")
[STRING](#STRING "STRING")

````

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")


## create\_opts: ##

![](diagram/create_opts.png)

````sql

`                                `
<div>

[create\_opts](#create_opts "create_opts")

````

<div>

         ::= [tbl\_scope](#tbl_scope "tbl_scope")
[tbl\_type](#tbl_type "tbl_type")?

````

<div>

           | [tbl\_type](#tbl_type "tbl_type")

````

````

referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")


## tbl\_scope: ##

![](diagram/tbl_scope.png)

````sql

`                                `
<div>

[tbl\_scope](#tbl_scope "tbl_scope")

````

<div>

         ::= 'LOCAL'

````

<div>

           | 'CLUSTER'

````

<div>

           | 'SCHEMA'

````

````

referenced by:

-   [create\_opts](#create_opts "create_opts")


## tbl\_type: ##

![](diagram/tbl_type.png)

````sql

`                                `
<div>

[tbl\_type](#tbl_type "tbl_type") ::= 'SET'

````

<div>

           | 'ORDERED\_SET'

````

<div>

           | 'BAG'

````

<div>

           | [NAME](#NAME "NAME")

````

````

referenced by:

-   [create\_opts](#create_opts "create_opts")


## alter\_user\_def: ##

![](diagram/alter_user_def.png)

````sql

`                                `
<div>

[alter\_user\_def](#alter_user_def "alter_user_def")

````

<div>

         ::= 'ALTER' 'USER' ( [user\_list](#user_list "user_list")
[proxy\_clause](#proxy_clause "proxy_clause") |
[identifier](#identifier "identifier") (
[spec\_list](#spec_list "spec_list") | [NAME](#NAME "NAME")
[NAME](#NAME "NAME") ) )

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## user\_list: ##

![](diagram/user_list.png)

````sql

`                                `
<div>

[user\_list](#user_list "user_list")

````

<div>

         ::= [identifier](#identifier "identifier") ( ','
[identifier](#identifier "identifier") )\*

````

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")


## proxy\_clause: ##

![](diagram/proxy_clause.png)

````sql

`                                `
<div>

[proxy\_clause](#proxy_clause "proxy_clause")

````

<div>

         ::= ( 'GRANT' | 'REVOKE' ) 'CONNECT' 'THROUGH' ( 'ENTERPRISE'
'USERS' | [db\_user\_proxy](#db_user_proxy "db_user_proxy") )

````

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")


## db\_user\_proxy: ##

![](diagram/db_user_proxy.png)

````sql

`                                `
<div>

[db\_user\_proxy](#db_user_proxy "db_user_proxy")

````

<div>

         ::= [proxy\_with](#proxy_with "proxy_with")
[proxy\_auth\_req](#proxy_auth_req "proxy_auth_req")?

````

<div>

           | [proxy\_auth\_req](#proxy_auth_req "proxy_auth_req")

````

````

referenced by:

-   [proxy\_clause](#proxy_clause "proxy_clause")


## proxy\_with: ##

![](diagram/proxy_with.png)

````sql

`                                `
<div>

[proxy\_with](#proxy_with "proxy_with")

````

<div>

         ::= 'WITH' ( 'NO' 'ROLES' | 'ROLE' ( 'ALL' 'EXCEPT' )?
[role\_list](#role_list "role_list") )

````

````

referenced by:

-   [db\_user\_proxy](#db_user_proxy "db_user_proxy")


## proxy\_auth\_req: ##

![](diagram/proxy_auth_req.png)

````sql

`                                `
<div>

[proxy\_auth\_req](#proxy_auth_req "proxy_auth_req")

````

<div>

         ::= 'AUTHENTICATION' 'REQUIRED'

````

````

referenced by:

-   [db\_user\_proxy](#db_user_proxy "db_user_proxy")


## spec\_list: ##

![](diagram/spec_list.png)

````sql

`                                `
<div>

[spec\_list](#spec_list "spec_list")

````

<div>

         ::= [spec\_item](#spec_item "spec_item")+

````

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")


## spec\_item: ##

![](diagram/spec_item.png)

````sql

`                                `
<div>

[spec\_item](#spec_item "spec_item")

````

<div>

         ::= [identified](#identified "identified")

````

<div>

           | [user\_opt](#user_opt "user_opt")

````

<div>

           | [user\_role](#user_role "user_role")

````

````

referenced by:

-   [spec\_list](#spec_list "spec_list")


## user\_role: ##

![](diagram/user_role.png)

````sql

`                                `
<div>

[user\_role](#user_role "user_role")

````

<div>

         ::= 'DEFAULT' 'ROLE' ( 'ALL' ( 'EXCEPT'
[role\_list](#role_list "role_list") )? | [NONE](#NONE "NONE") |
[role\_list](#role_list "role_list") )

````

````

referenced by:

-   [spec\_item](#spec_item "spec_item")


## role\_list: ##

![](diagram/role_list.png)

````sql

`                                `
<div>

[role\_list](#role_list "role_list")

````

<div>

         ::= [NAME](#NAME "NAME") ( ',' [NAME](#NAME "NAME") )\*

````

````

referenced by:

-   [proxy\_with](#proxy_with "proxy_with")
-   [user\_role](#user_role "user_role")


## identified: ##

![](diagram/identified.png)

````sql

`                                `
<div>

[identified](#identified "identified")

````

<div>

         ::= [IDENTIFIED](#IDENTIFIED "IDENTIFIED") ( ( 'BY' |
[EXTERNALLY](#EXTERNALLY "EXTERNALLY") 'AS' )
[identifier](#identifier "identifier") | 'GLOBALLY' ( 'AS'
[identifier](#identifier "identifier") )? )

````

````

referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")
-   [spec\_item](#spec_item "spec_item")


## user\_opts\_list: ##

![](diagram/user_opts_list.png)

````sql

`                                `
<div>

[user\_opts\_list](#user_opts_list "user_opts_list")

````

<div>

         ::= [user\_opt](#user_opt "user_opt")+

````

````

referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")


## user\_opt: ##

![](diagram/user_opt.png)

````sql

`                                `
<div>

[user\_opt](#user_opt "user_opt") ::= ( ( 'DEFAULT' | 'TEMPORARY' )
'TABLESPACE' | 'PROFILE' ) [identifier](#identifier "identifier")

````

<div>

           | [quota\_list](#quota_list "quota_list")

````

````

referenced by:

-   [spec\_item](#spec_item "spec_item")
-   [user\_opts\_list](#user_opts_list "user_opts_list")


## quota\_list: ##

![](diagram/quota_list.png)

````sql

`                                `
<div>

[quota\_list](#quota_list "quota_list")

````

<div>

         ::= [quota](#quota "quota")+

````

````

referenced by:

-   [user\_opt](#user_opt "user_opt")


## quota: ##

![](diagram/quota.png)

````sql

`                                `
<div>

[quota](#quota "quota")    ::= 'QUOTA' ( 'UNLIMITED' |
[INTNUM](#INTNUM "INTNUM") [identifier](#identifier "identifier")? )
'ON' [identifier](#identifier "identifier")

````

````

referenced by:

-   [quota\_list](#quota_list "quota_list")


## INTNUM: ##

![](diagram/INTNUM.png)

````sql

`                                `
<div>

[INTNUM](#INTNUM "INTNUM")   ::= \[0-9\]+

````

````

referenced by:

-   [literal](#literal "literal")
-   [quota](#quota "quota")
-   [sgn\_num](#sgn_num "sgn_num")


## table\_list: ##

![](diagram/table_list.png)

````sql

`                                `
<div>

[table\_list](#table_list "table_list")

````

<div>

         ::= [table](#table "table") ( ',' [table](#table "table") )\*

````

````

referenced by:

-   [drop\_table\_def](#drop_table_def "drop_table_def")


## exists: ##

![](diagram/exists.png)

````sql

`                                `
<div>

[exists](#exists "exists")   ::= 'IF' 'EXISTS'

````

````

referenced by:

-   [drop\_table\_def](#drop_table_def "drop_table_def")


## base\_table\_element\_commalist: ##

![](diagram/base_table_element_commalist.png)

````sql

`                                `
<div>

[base\_table\_element\_commalist](#base_table_element_commalist "base_table_element_commalist")

````

<div>

         ::=
[base\_table\_element](#base_table_element "base_table_element") ( ','
[base\_table\_element](#base_table_element "base_table_element") )\*

````

````

no references


## base\_table\_element: ##

![](diagram/base_table_element.png)

````sql

`                                `
<div>

[base\_table\_element](#base_table_element "base_table_element")

````

<div>

         ::= [column\_def](#column_def "column_def")

````

<div>

           |
[table\_constraint\_def](#table_constraint_def "table_constraint_def")

````

````

referenced by:

-   [base\_table\_element\_commalist](#base_table_element_commalist "base_table_element_commalist")
-   [create\_table\_def](#create_table_def "create_table_def")


## column\_def: ##

![](diagram/column_def.png)

````sql

`                                `
<div>

[column\_def](#column_def "column_def")

````

<div>

         ::= [column](#column "column")
[data\_type](#data_type "data_type")
[column\_def\_opt](#column_def_opt "column_def_opt")\*

````

````

referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")


## column\_def\_list: ##

![](diagram/column_def_list.png)

````sql

`                                `
<div>

[column\_def\_list](#column_def_list "column_def_list")

````

<div>

         ::= [column\_def\_opt](#column_def_opt "column_def_opt")+

````

````

no references


## column\_def\_opt: ##

![](diagram/column_def_opt.png)

````sql

`                                `
<div>

[column\_def\_opt](#column_def_opt "column_def_opt")

````

<div>

         ::= 'NOT' 'NULL' ( 'UNIQUE' | 'PRIMARY' 'KEY' )?

````

<div>

           | 'DEFAULT' ( [function\_ref](#function_ref "function_ref") |
[identifier](#identifier "identifier") | [literal](#literal "literal") |
'NULL' | 'USER' )

````

<div>

           | 'CHECK' '('
[search\_condition](#search_condition "search_condition") ')'

````

<div>

           | 'REFERENCES' [table](#table "table") ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )?

````

````

referenced by:

-   [column\_def](#column_def "column_def")
-   [column\_def\_list](#column_def_list "column_def_list")


## table\_constraint\_def: ##

![](diagram/table_constraint_def.png)

````sql

`                                `
<div>

[table\_constraint\_def](#table_constraint_def "table_constraint_def")

````

<div>

         ::= ( ( ( 'CONSTRAINT' [identifier](#identifier "identifier")
)? 'UNIQUE' | 'PRIMARY' 'KEY' ) '('
[column\_commalist](#column_commalist "column_commalist") | 'CHECK' '('
[search\_condition](#search_condition "search_condition") ) ')'

````

<div>

           | 'FOREIGN' 'KEY' '('
[column\_commalist](#column_commalist "column_commalist") ')'
'REFERENCES' [table](#table "table") ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )?

````

````

referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")


## column\_commalist: ##

![](diagram/column_commalist.png)

````sql

`                                `
<div>

[column\_commalist](#column_commalist "column_commalist")

````

<div>

         ::= [column](#column "column") ( ',' [column](#column "column")
)\*

````

````

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [insert\_statement](#insert_statement "insert_statement")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [view\_def](#view_def "view_def")


## view\_def: ##

![](diagram/view_def.png)

````sql

`                                `
<div>

[view\_def](#view_def "view_def") ::= 'CREATE' 'VIEW'
[table](#table "table") ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )? 'AS'
[query\_spec](#query_spec "query_spec") ( 'WITH' 'CHECK' 'OPTION' )?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")


## grant\_def: ##

![](diagram/grant_def.png)

````sql

`                                `
<div>

[grant\_def](#grant_def "grant_def")

````

<div>

         ::= 'GRANT' ( ( 'All' 'PRIVILEGES' |
[object\_privilege](#object_privilege "object_privilege") ( ','
[object\_privilege](#object_privilege "object_privilege") )\* )
[on\_obj\_clause](#on_obj_clause "on_obj_clause") 'TO' (
[grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
| [grantee\_revokee](#grantee_revokee "grantee_revokee") ( ','
[grantee\_revokee](#grantee_revokee "grantee_revokee") )\* ) ( 'WITH' (
'GRANT' | 'HIERARCHY' ) 'OPTION' )? | ( 'All' 'PRIVILEGES' |
[system\_privilege](#system_privilege "system_privilege") ( ','
[system\_privilege](#system_privilege "system_privilege") )\* ) 'TO' (
[grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
| [grantee\_revokee](#grantee_revokee "grantee_revokee") ( ','
[grantee\_revokee](#grantee_revokee "grantee_revokee") )\* ) ( 'WITH' (
'ADMIN' | 'DELEGATE' ) 'OPTION' )? )

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")


## revoke\_def: ##

![](diagram/revoke_def.png)

````sql

`                                `
<div>

[revoke\_def](#revoke_def "revoke_def")

````

<div>

         ::= 'REVOKE' ( ( 'All' 'PRIVILEGES' |
[object\_privilege](#object_privilege "object_privilege") ( ','
[object\_privilege](#object_privilege "object_privilege") )\* )
[on\_obj\_clause](#on_obj_clause "on_obj_clause") 'FROM'
[grantee\_revokee](#grantee_revokee "grantee_revokee") ( ','
[grantee\_revokee](#grantee_revokee "grantee_revokee") )\* ( 'CASCADE'
'CONSTRAINTS' | 'FORCE' )? | ( 'All' 'PRIVILEGES' |
[system\_privilege](#system_privilege "system_privilege") ( ','
[system\_privilege](#system_privilege "system_privilege") )\* ) 'FROM'
[grantee\_revokee](#grantee_revokee "grantee_revokee") ( ','
[grantee\_revokee](#grantee_revokee "grantee_revokee") )\* )

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## grantee\_identified\_by: ##

![](diagram/grantee_identified_by.png)

````sql

`                                `
<div>

[grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")

````

<div>

         ::= [identifier](#identifier "identifier") 'IDENTIFIED' 'BY'
[STRING](#STRING "STRING")

````

````

referenced by:

-   [grant\_def](#grant_def "grant_def")


## grantee\_revokee: ##

![](diagram/grantee_revokee.png)

````sql

`                                `
<div>

[grantee\_revokee](#grantee_revokee "grantee_revokee")

````

<div>

         ::= [identifier](#identifier "identifier")

````

<div>

           | 'PUBLIC'

````

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [grantee\_revokee\_commalist](#grantee_revokee_commalist "grantee_revokee_commalist")
-   [revoke\_def](#revoke_def "revoke_def")


## grantee\_revokee\_commalist: ##

![](diagram/grantee_revokee_commalist.png)

````sql

`                                `
<div>

[grantee\_revokee\_commalist](#grantee_revokee_commalist "grantee_revokee_commalist")

````

<div>

         ::= [grantee\_revokee](#grantee_revokee "grantee_revokee") (
',' [grantee\_revokee](#grantee_revokee "grantee_revokee") )\*

````

````

no references


## object\_privilege: ##

![](diagram/object_privilege.png)

````sql

`                                `
<div>

[object\_privilege](#object_privilege "object_privilege")

````

<div>

         ::= 'ALL'

````

<div>

           | 'ALTER'

````

<div>

           | 'DELETE'

````

<div>

           | 'EXECUTE'

````

<div>

           | 'INDEX'

````

<div>

           | 'INSERT'

````

<div>

           | 'REFERENCES'

````

<div>

           | 'SELECT'

````

<div>

           | 'UPDATE'

````

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [object\_privilege\_list](#object_privilege_list "object_privilege_list")
-   [revoke\_def](#revoke_def "revoke_def")


## object\_privilege\_list: ##

![](diagram/object_privilege_list.png)

````sql

`                                `
<div>

[object\_privilege\_list](#object_privilege_list "object_privilege_list")

````

<div>

         ::= [object\_privilege](#object_privilege "object_privilege") (
',' [object\_privilege](#object_privilege "object_privilege") )\*

````

````

no references


## object\_with\_grant\_option: ##

![](diagram/object_with_grant_option.png)

````sql

`                                `
<div>

[object\_with\_grant\_option](#object_with_grant_option "object_with_grant_option")

````

<div>

         ::= 'WITH' ( 'GRANT' | 'HIERARCHY' ) 'OPTION'

````

````

no references


## object\_with\_revoke\_option: ##

![](diagram/object_with_revoke_option.png)

````sql

`                                `
<div>

[object\_with\_revoke\_option](#object_with_revoke_option "object_with_revoke_option")

````

<div>

         ::= 'CASCADE' 'CONSTRAINTS'

````

<div>

           | 'FORCE'

````

````

no references


## on\_obj\_clause: ##

![](diagram/on_obj_clause.png)

````sql

`                                `
<div>

[on\_obj\_clause](#on_obj_clause "on_obj_clause")

````

<div>

         ::= 'ON' ( [table](#table "table") | 'DIRECTORY'
[identifier](#identifier "identifier") )

````

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")


## system\_privilege: ##

![](diagram/system_privilege.png)

````sql

`                                `
<div>

[system\_privilege](#system_privilege "system_privilege")

````

<div>

         ::= 'ADMIN'

````

<div>

           | 'ALL'

````

<div>

           | ( 'ALTER' | 'CREATE' | 'DROP' ) 'ANY' ( 'INDEX' |
'MATERIALIZED'? 'VIEW' | 'TABLE' )

````

<div>

           | 'CREATE' ( 'MATERIALIZED'? 'VIEW' | 'TABLE' )

````

<div>

           | ( 'DELETE' | 'INSERT' | 'SELECT' | 'UPDATE' ) 'ANY' 'TABLE'

````

<div>

           | [NAME](#NAME "NAME")

````

````

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")
-   [system\_privilege\_list](#system_privilege_list "system_privilege_list")


## system\_privilege\_list: ##

![](diagram/system_privilege_list.png)

````sql

`                                `
<div>

[system\_privilege\_list](#system_privilege_list "system_privilege_list")

````

<div>

         ::= [system\_privilege](#system_privilege "system_privilege") (
',' [system\_privilege](#system_privilege "system_privilege") )\*

````

````

no references


## system\_with\_grant\_option: ##

![](diagram/system_with_grant_option.png)

````sql

`                                `
<div>

[system\_with\_grant\_option](#system_with_grant_option "system_with_grant_option")

````

<div>

         ::= 'WITH' ( 'ADMIN' | 'DELEGATE' ) 'OPTION'

````

````

no references


## cursor\_def: ##

![](diagram/cursor_def.png)

````sql

`                                `
<div>

[cursor\_def](#cursor_def "cursor_def")

````

<div>

         ::= 'CURSOR' [cursor](#cursor "cursor") 'IS'
[query\_exp](#query_exp "query_exp")

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## order\_by\_clause: ##

![](diagram/order_by_clause.png)

````sql

`                                `
<div>

[order\_by\_clause](#order_by_clause "order_by_clause")

````

<div>

         ::= 'ORDER' 'BY'
[ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

````

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## ordering\_spec\_commalist: ##

![](diagram/ordering_spec_commalist.png)

````sql

`                                `
<div>

[ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

````

<div>

         ::= [ordering\_spec](#ordering_spec "ordering_spec") ','
[ordering\_spec](#ordering_spec "ordering_spec")

````

````

referenced by:

-   [order\_by\_clause](#order_by_clause "order_by_clause")


## ordering\_spec: ##

![](diagram/ordering_spec.png)

````sql

`                                `
<div>

[ordering\_spec](#ordering_spec "ordering_spec")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp")
[asc\_desc](#asc_desc "asc_desc")?

````

````

referenced by:

-   [ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")


## asc\_desc: ##

![](diagram/asc_desc.png)

````sql

`                                `
<div>

[asc\_desc](#asc_desc "asc_desc") ::= 'ASC'

````

<div>

           | 'DESC'

````

````

referenced by:

-   [ordering\_spec](#ordering_spec "ordering_spec")


## manipulative\_statement: ##

![](diagram/manipulative_statement.png)

````sql

`                                `
<div>

[manipulative\_statement](#manipulative_statement "manipulative_statement")

````

<div>

         ::= [alter\_user\_def](#alter_user_def "alter_user_def")

````

<div>

           | [create\_index\_def](#create_index_def "create_index_def")

````

<div>

           | [create\_role\_def](#create_role_def "create_role_def")

````

<div>

           | [create\_table\_def](#create_table_def "create_table_def")

````

<div>

           | [create\_user\_def](#create_user_def "create_user_def")

````

<div>

           |
[delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")

````

<div>

           |
[delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")

````

<div>

           | [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")

````

<div>

           | [drop\_context\_def](#drop_context_def "drop_context_def")

````

<div>

           |
[drop\_database\_def](#drop_database_def "drop_database_def")

````

<div>

           |
[drop\_database\_link\_def](#drop_database_link_def "drop_database_link_def")

````

<div>

           |
[drop\_directory\_def](#drop_directory_def "drop_directory_def")

````

<div>

           |
[drop\_function\_def](#drop_function_def "drop_function_def")

````

<div>

           | [drop\_index\_def](#drop_index_def "drop_index_def")

````

<div>

           |
[drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

````

<div>

           | [drop\_package\_def](#drop_package_def "drop_package_def")

````

<div>

           |
[drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

````

<div>

           | [drop\_profile\_def](#drop_profile_def "drop_profile_def")

````

<div>

           | [drop\_role\_def](#drop_role_def "drop_role_def")

````

<div>

           |
[drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

````

<div>

           | [drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

````

<div>

           | [drop\_table\_def](#drop_table_def "drop_table_def")

````

<div>

           |
[drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

````

<div>

           | [drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

````

<div>

           | [drop\_type\_def](#drop_type_def "drop_type_def")

````

<div>

           |
[drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")

````

<div>

           | [drop\_user\_def](#drop_user_def "drop_user_def")

````

<div>

           | [drop\_view\_def](#drop_view_def "drop_view_def")

````

<div>

           | [grant\_def](#grant_def "grant_def")

````

<div>

           | [insert\_statement](#insert_statement "insert_statement")

````

<div>

           | [revoke\_def](#revoke_def "revoke_def")

````

<div>

           | [select\_statement](#select_statement "select_statement")

````

<div>

           | [truncate\_cluster](#truncate_cluster "truncate_cluster")

````

<div>

           | [truncate\_table](#truncate_table "truncate_table")

````

<div>

           |
[update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

````

<div>

           |
[update\_statement\_searched](#update_statement_searched "update_statement_searched")

````

<div>

           | [view\_def](#view_def "view_def")

````

````

referenced by:

-   [sql](#sql "sql")


## close\_statement: ##

![](diagram/close_statement.png)

````sql

`                                `
<div>

[close\_statement](#close_statement "close_statement")

````

<div>

         ::= 'CLOSE' [cursor](#cursor "cursor")

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## commit\_statement: ##

![](diagram/commit_statement.png)

````sql

`                                `
<div>

[commit\_statement](#commit_statement "commit_statement")

````

<div>

         ::= 'COMMIT' 'WORK'?

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## delete\_statement\_positioned: ##

![](diagram/delete_statement_positioned.png)

````sql

`                                `
<div>

[delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")

````

<div>

         ::= 'DELETE' 'FROM'
[table\_dblink](#table_dblink "table_dblink") 'WHERE' 'CURRENT' 'OF'
[cursor](#cursor "cursor") [returning](#returning "returning")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## delete\_statement\_searched: ##

![](diagram/delete_statement_searched.png)

````sql

`                                `
<div>

[delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")

````

<div>

         ::= 'DELETE' 'FROM'
[table\_dblink](#table_dblink "table_dblink")
[where\_clause](#where_clause "where_clause")?
[returning](#returning "returning")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## drop\_cluster\_def: ##

![](diagram/drop_cluster_def.png)

````sql

`                                `
<div>

[drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")

````

<div>

         ::= 'DROP' 'CLUSTER'
[cluster\_name](#cluster_name "cluster_name")
[drop\_cluster\_extensions](#drop_cluster_extensions "drop_cluster_extensions")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_cluster\_extensions: ##

![](diagram/drop_cluster_extensions.png)

````sql

`                                `
<div>

[drop\_cluster\_extensions](#drop_cluster_extensions "drop_cluster_extensions")

````

<div>

         ::= 'INCLUDING' 'TABLES' ( 'CASCADE' 'CONSTRAINTS' )?

````

````

referenced by:

-   [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")


## cluster\_name: ##

![](diagram/cluster_name.png)

````sql

`                                `
<div>

[cluster\_name](#cluster_name "cluster_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")
-   [truncate\_cluster](#truncate_cluster "truncate_cluster")


## drop\_context\_def: ##

![](diagram/drop_context_def.png)

````sql

`                                `
<div>

[drop\_context\_def](#drop_context_def "drop_context_def")

````

<div>

         ::= 'DROP' 'CONTEXT' [identifier](#identifier "identifier")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_database\_def: ##

![](diagram/drop_database_def.png)

````sql

`                                `
<div>

[drop\_database\_def](#drop_database_def "drop_database_def")

````

<div>

         ::= 'DROP' 'DATABASE'

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_database\_link\_def: ##

![](diagram/drop_database_link_def.png)

````sql

`                                `
<div>

[drop\_database\_link\_def](#drop_database_link_def "drop_database_link_def")

````

<div>

         ::= 'DROP' 'PUBLIC'? 'DATABASE' 'LINK' 'DBLINK'

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_directory\_def: ##

![](diagram/drop_directory_def.png)

````sql

`                                `
<div>

[drop\_directory\_def](#drop_directory_def "drop_directory_def")

````

<div>

         ::= 'DROP' 'DIRECTORY' [identifier](#identifier "identifier")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_function\_def: ##

![](diagram/drop_function_def.png)

````sql

`                                `
<div>

[drop\_function\_def](#drop_function_def "drop_function_def")

````

<div>

         ::= 'DROP' 'FUNCTION'
[function\_name](#function_name "function_name")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## function\_name: ##

![](diagram/function_name.png)

````sql

`                                `
<div>

[function\_name](#function_name "function_name")

````

<div>

         ::= ( [identifier](#identifier "identifier") '.' )?
[NAME](#NAME "NAME")

````

````

referenced by:

-   [drop\_function\_def](#drop_function_def "drop_function_def")


## drop\_index\_def: ##

![](diagram/drop_index_def.png)

````sql

`                                `
<div>

[drop\_index\_def](#drop_index_def "drop_index_def")

````

<div>

         ::= 'DROP' 'INDEX' ( [index\_name](#index_name "index_name") (
'FROM' [table](#table "table") )? | 'FROM' [table](#table "table") )
[drop\_index\_extensions](#drop_index_extensions "drop_index_extensions")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_index\_extensions: ##

![](diagram/drop_index_extensions.png)

````sql

`                                `
<div>

[drop\_index\_extensions](#drop_index_extensions "drop_index_extensions")

````

<div>

         ::= ( 'DEFERRED' | 'IMMEDIATE' ) 'INVALIDATION'

````

<div>

           | 'FORCE' ( ( 'DEFERRED' | 'IMMEDIATE' ) 'INVALIDATION' )?

````

<div>

           | 'ONLINE' ( 'FORCE'? ( 'DEFERRED' | 'IMMEDIATE' )
'INVALIDATION' )?

````

````

referenced by:

-   [drop\_index\_def](#drop_index_def "drop_index_def")


## drop\_materialized\_view\_def: ##

![](diagram/drop_materialized_view_def.png)

````sql

`                                `
<div>

[drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

````

<div>

         ::= 'DROP' 'MATERIALIZED' 'VIEW'
[materialized\_view\_name](#materialized_view_name "materialized_view_name")
( 'PRESERVE' 'TABLE' )?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## materialized\_view\_name: ##

![](diagram/materialized_view_name.png)

````sql

`                                `
<div>

[materialized\_view\_name](#materialized_view_name "materialized_view_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")


## drop\_package\_def: ##

![](diagram/drop_package_def.png)

````sql

`                                `
<div>

[drop\_package\_def](#drop_package_def "drop_package_def")

````

<div>

         ::= 'DROP' 'PACKAGE' 'BODY'?
[package\_name](#package_name "package_name")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## package\_name: ##

![](diagram/package_name.png)

````sql

`                                `
<div>

[package\_name](#package_name "package_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_package\_def](#drop_package_def "drop_package_def")


## drop\_procedure\_def: ##

![](diagram/drop_procedure_def.png)

````sql

`                                `
<div>

[drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

````

<div>

         ::= 'DROP' 'PROCEDURE'
[procedure\_name](#procedure_name "procedure_name")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## procedure\_name: ##

![](diagram/procedure_name.png)

````sql

`                                `
<div>

[procedure\_name](#procedure_name "procedure_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")


## drop\_profile\_def: ##

![](diagram/drop_profile_def.png)

````sql

`                                `
<div>

[drop\_profile\_def](#drop_profile_def "drop_profile_def")

````

<div>

         ::= 'DROP' 'PROFILE' [identifier](#identifier "identifier")
'CASCADE'?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_role\_def: ##

![](diagram/drop_role_def.png)

````sql

`                                `
<div>

[drop\_role\_def](#drop_role_def "drop_role_def")

````

<div>

         ::= 'DROP' 'ROLE' [identifier](#identifier "identifier")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_sequence\_def: ##

![](diagram/drop_sequence_def.png)

````sql

`                                `
<div>

[drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

````

<div>

         ::= 'DROP' 'SEQUENCE'
[sequence\_name](#sequence_name "sequence_name")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## sequence\_name: ##

![](diagram/sequence_name.png)

````sql

`                                `
<div>

[sequence\_name](#sequence_name "sequence_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")


## drop\_synonym\_def: ##

![](diagram/drop_synonym_def.png)

````sql

`                                `
<div>

[drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

````

<div>

         ::= 'DROP' 'PUBLIC'? 'SYNONYM'
[synonym\_name](#synonym_name "synonym_name") 'FORCE'?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## synonym\_name: ##

![](diagram/synonym_name.png)

````sql

`                                `
<div>

[synonym\_name](#synonym_name "synonym_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")


## drop\_table\_def: ##

![](diagram/drop_table_def.png)

````sql

`                                `
<div>

[drop\_table\_def](#drop_table_def "drop_table_def")

````

<div>

         ::= 'DROP' [identifier](#identifier "identifier")? 'TABLE'
[exists](#exists "exists")? [table\_list](#table_list "table_list")
[drop\_table\_extensions](#drop_table_extensions "drop_table_extensions")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_table\_extensions: ##

![](diagram/drop_table_extensions.png)

````sql

`                                `
<div>

[drop\_table\_extensions](#drop_table_extensions "drop_table_extensions")

````

<div>

         ::= 'CASCADE' 'CONSTRAINTS' 'PURGE'?

````

<div>

           | 'PURGE'

````

````

referenced by:

-   [drop\_table\_def](#drop_table_def "drop_table_def")


## drop\_tablespace\_def: ##

![](diagram/drop_tablespace_def.png)

````sql

`                                `
<div>

[drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

````

<div>

         ::= 'DROP' 'TABLESPACE' [identifier](#identifier "identifier")
[drop\_tablespace\_extensions](#drop_tablespace_extensions "drop_tablespace_extensions")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_tablespace\_extensions: ##

![](diagram/drop_tablespace_extensions.png)

````sql

`                                `
<div>

[drop\_tablespace\_extensions](#drop_tablespace_extensions "drop_tablespace_extensions")

````

<div>

         ::= ( ( 'DROP' | 'KEEP' ) 'QUOTA' )? 'INCLUDING' 'CONTENTS' ( (
'AND' | 'KEEP' ) 'DATAFILES' )? ( 'CASCADE' 'CONSTRAINTS' )?

````

````

referenced by:

-   [drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")


## drop\_trigger\_def: ##

![](diagram/drop_trigger_def.png)

````sql

`                                `
<div>

[drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

````

<div>

         ::= 'DROP' 'TRIGGER'
[trigger\_name](#trigger_name "trigger_name")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## trigger\_name: ##

![](diagram/trigger_name.png)

````sql

`                                `
<div>

[trigger\_name](#trigger_name "trigger_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")


## drop\_type\_def: ##

![](diagram/drop_type_def.png)

````sql

`                                `
<div>

[drop\_type\_def](#drop_type_def "drop_type_def")

````

<div>

         ::= 'DROP' 'TYPE' [type\_name](#type_name "type_name") (
'FORCE' | 'VALIDATE' )?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## type\_name: ##

![](diagram/type_name.png)

````sql

`                                `
<div>

[type\_name](#type_name "type_name")

````

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

````

````

referenced by:

-   [drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")
-   [drop\_type\_def](#drop_type_def "drop_type_def")


## drop\_type\_body\_def: ##

![](diagram/drop_type_body_def.png)

````sql

`                                `
<div>

[drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")

````

<div>

         ::= 'DROP' 'TYPE' 'BODY' [type\_name](#type_name "type_name")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_user\_def: ##

![](diagram/drop_user_def.png)

````sql

`                                `
<div>

[drop\_user\_def](#drop_user_def "drop_user_def")

````

<div>

         ::= 'DROP' 'USER' [identifier](#identifier "identifier")
'CASCADE'?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## drop\_view\_def: ##

![](diagram/drop_view_def.png)

````sql

`                                `
<div>

[drop\_view\_def](#drop_view_def "drop_view_def")

````

<div>

         ::= 'DROP' 'VIEW' [table](#table "table") ( 'CASCADE'
'CONSTRAINTS' )?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## fetch\_statement: ##

![](diagram/fetch_statement.png)

````sql

`                                `
<div>

[fetch\_statement](#fetch_statement "fetch_statement")

````

<div>

         ::= 'FETCH' [cursor](#cursor "cursor") 'INTO'
[target\_commalist](#target_commalist "target_commalist")

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## insert\_statement: ##

![](diagram/insert_statement.png)

````sql

`                                `
<div>

[insert\_statement](#insert_statement "insert_statement")

````

<div>

         ::= 'INSERT' 'INTO'
[table\_dblink](#table_dblink "table_dblink") ( ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )?
[values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")
)? [returning](#returning "returning")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## values\_or\_query\_spec: ##

![](diagram/values_or_query_spec.png)

````sql

`                                `
<div>

[values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")

````

<div>

         ::= ( 'VALUES' '('
[insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")
| '(' [query\_spec](#query_spec "query_spec") ) ')'

````

<div>

           | [query\_spec](#query_spec "query_spec")

````

````

referenced by:

-   [insert\_statement](#insert_statement "insert_statement")


## insert\_atom\_commalist: ##

![](diagram/insert_atom_commalist.png)

````sql

`                                `
<div>

[insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")

````

<div>

         ::= [insert\_atom](#insert_atom "insert_atom") ( ','
[insert\_atom](#insert_atom "insert_atom") )\*

````

````

referenced by:

-   [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")


## insert\_atom: ##

![](diagram/insert_atom.png)

````sql

`                                `
<div>

[insert\_atom](#insert_atom "insert_atom")

````

<div>

         ::=
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

````

referenced by:

-   [insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")


## open\_statement: ##

![](diagram/open_statement.png)

````sql

`                                `
<div>

[open\_statement](#open_statement "open_statement")

````

<div>

         ::= 'OPEN' [cursor](#cursor "cursor")

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## rollback\_statement: ##

![](diagram/rollback_statement.png)

````sql

`                                `
<div>

[rollback\_statement](#rollback_statement "rollback_statement")

````

<div>

         ::= 'ROLLBACK' 'WORK'?

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


## select\_statement: ##

![](diagram/select_statement.png)

````sql

`                                `
<div>

[select\_statement](#select_statement "select_statement")

````

<div>

         ::= [query\_exp](#query_exp "query_exp")

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## hint: ##

![](diagram/hint.png)

````sql

`                                `
<div>

[hint](#hint "hint")     ::= [HINT](#HINT "HINT")

````

````

referenced by:

-   [query\_spec](#query_spec "query_spec")


## HINT: ##

![](diagram/HINT.png)

````sql

`                                `
<div>

[HINT](#HINT "HINT")     ::= '/\*' \[\^\\\*/\]\* '\*/'

````

````

referenced by:

-   [hint](#hint "hint")


## all\_distinct: ##

![](diagram/all_distinct.png)

````sql

`                                `
<div>

[all\_distinct](#all_distinct "all_distinct")

````

<div>

         ::= 'ALL'

````

<div>

           | 'DISTINCT'

````

````

no references


## truncate\_cluster: ##

![](diagram/truncate_cluster.png)

````sql

`                                `
<div>

[truncate\_cluster](#truncate_cluster "truncate_cluster")

````

<div>

         ::= 'TRUNCATE' 'CLUSTER'
[cluster\_name](#cluster_name "cluster_name")
[storage](#storage "storage")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## truncate\_table: ##

![](diagram/truncate_table.png)

````sql

`                                `
<div>

[truncate\_table](#truncate_table "truncate_table")

````

<div>

         ::= 'TRUNCATE' 'TABLE' [table](#table "table")
[materialized](#materialized "materialized")?
[storage](#storage "storage")? 'CASCADE'?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")


## materialized: ##

![](diagram/materialized.png)

````sql

`                                `
<div>

[materialized](#materialized "materialized")

````

<div>

         ::= ( 'PRESERVE' | 'PURGE' ) 'MATERIALIZED' 'VIEW' 'LOG'

````

````

referenced by:

-   [truncate\_table](#truncate_table "truncate_table")


## storage: ##

![](diagram/storage.png)

````sql

`                                `
<div>

[storage](#storage "storage")  ::= ( 'DROP' 'ALL'? | 'REUSE' ) 'STORAGE'

````

````

referenced by:

-   [truncate\_cluster](#truncate_cluster "truncate_cluster")
-   [truncate\_table](#truncate_table "truncate_table")


## update\_statement\_positioned: ##

![](diagram/update_statement_positioned.png)

````sql

`                                `
<div>

[update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

````

<div>

         ::= 'UPDATE' [table\_dblink](#table_dblink "table_dblink")
'SET'
[assignment\_commalist](#assignment_commalist "assignment_commalist")
'WHERE' 'CURRENT' 'OF' [cursor](#cursor "cursor")
[returning](#returning "returning")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## assignment\_commalist: ##

![](diagram/assignment_commalist.png)

````sql

`                                `
<div>

[assignment\_commalist](#assignment_commalist "assignment_commalist")

````

<div>

         ::= [assignment](#assignment "assignment") ( ','
[assignment](#assignment "assignment") )\*

````

````

referenced by:

-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## assignment: ##

![](diagram/assignment.png)

````sql

`                                `
<div>

[assignment](#assignment "assignment")

````

<div>

         ::= [column](#column "column") '='
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

````

referenced by:

-   [assignment\_commalist](#assignment_commalist "assignment_commalist")


## update\_statement\_searched: ##

![](diagram/update_statement_searched.png)

````sql

`                                `
<div>

[update\_statement\_searched](#update_statement_searched "update_statement_searched")

````

<div>

         ::= 'UPDATE' [table\_dblink](#table_dblink "table_dblink")
'SET'
[assignment\_commalist](#assignment_commalist "assignment_commalist")
[where\_clause](#where_clause "where_clause")?
[returning](#returning "returning")?

````

````

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")


## target\_commalist: ##

![](diagram/target_commalist.png)

````sql

`                                `
<div>

[target\_commalist](#target_commalist "target_commalist")

````

<div>

         ::= [target](#target "target") ( ',' [target](#target "target")
)\*

````

````

referenced by:

-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [into](#into "into")


## target: ##

![](diagram/target.png)

````sql

`                                `
<div>

[target](#target "target")   ::= [identifier](#identifier "identifier")

````

<div>

           | [parameter\_ref](#parameter_ref "parameter_ref")

````

````

referenced by:

-   [target\_commalist](#target_commalist "target_commalist")


## query\_exp: ##

![](diagram/query_exp.png)

````sql

`                                `
<div>

[query\_exp](#query_exp "query_exp")

````

<div>

         ::= [query\_term](#query_term "query_term") ( ( 'UNION' 'ALL'?
| 'INTERSECT' | 'MINUS' ) [query\_term](#query_term "query_term") )\*

````

````

referenced by:

-   [cursor\_def](#cursor_def "cursor_def")
-   [query\_term](#query_term "query_term")
-   [select\_statement](#select_statement "select_statement")
-   [subquery](#subquery "subquery")


## returning: ##

![](diagram/returning.png)

````sql

`                                `
<div>

[returning](#returning "returning")

````

<div>

         ::= ( 'RETURNING' | 'RETURN' )
[selection](#selection "selection") 'INTO'
[selection](#selection "selection")

````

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

`                                `
<div>

[query\_term](#query_term "query_term")

````

<div>

         ::= [query\_spec](#query_spec "query_spec")

````

<div>

           | '(' [query\_exp](#query_exp "query_exp") ')'
[JSON](#JSON "JSON")?

````

````

referenced by:

-   [join\_ref](#join_ref "join_ref")
-   [query\_exp](#query_exp "query_exp")
-   [table\_ref](#table_ref "table_ref")


## query\_spec: ##

![](diagram/query_spec.png)

````sql

`                                `
<div>

[query\_spec](#query_spec "query_spec")

````

<div>

         ::= 'SELECT' [hint](#hint "hint")? ( 'ALL' | 'DISTINCT' )?
[selection](#selection "selection") [into](#into "into")?
[table\_exp](#table_exp "table_exp")

````

````

referenced by:

-   [query\_term](#query_term "query_term")
-   [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")
-   [view\_def](#view_def "view_def")


## into: ##

![](diagram/into.png)

````sql

`                                `
<div>

[into](#into "into")     ::= 'INTO'
[target\_commalist](#target_commalist "target_commalist")

````

````

referenced by:

-   [query\_spec](#query_spec "query_spec")


## selection: ##

![](diagram/selection.png)

````sql

`                                `
<div>

[selection](#selection "selection")

````

<div>

         ::=
[select\_field\_commalist](#select_field_commalist "select_field_commalist")

````

````

referenced by:

-   [query\_spec](#query_spec "query_spec")
-   [returning](#returning "returning")


## select\_field: ##

![](diagram/select_field.png)

````sql

`                                `
<div>

[select\_field](#select_field "select_field")

````

<div>

         ::= [case\_when\_exp](#case_when_exp "case_when_exp") ( 'AS'?
[NAME](#NAME "NAME") )?

````

<div>

           |
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

<div>

           | '\*'

````

````

referenced by:

-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")


## select\_field\_commalist: ##

![](diagram/select_field_commalist.png)

````sql

`                                `
<div>

[select\_field\_commalist](#select_field_commalist "select_field_commalist")

````

<div>

         ::= [select\_field](#select_field "select_field") ( ','
[select\_field](#select_field "select_field") )\*

````

````

referenced by:

-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [selection](#selection "selection")


## case\_when\_opt\_as\_exp: ##

![](diagram/case_when_opt_as_exp.png)

````sql

`                                `
<div>

[case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")

````

<div>

         ::= [case\_when\_exp](#case_when_exp "case_when_exp") ( 'AS'?
[NAME](#NAME "NAME") )?

````

````

no references


## case\_when\_exp: ##

![](diagram/case_when_exp.png)

````sql

`                                `
<div>

[case\_when\_exp](#case_when_exp "case_when_exp")

````

<div>

         ::= '(' [case\_when\_exp](#case_when_exp "case_when_exp") ')'

````

<div>

           | 'CASE'
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")?
[case\_when\_then\_list](#case_when_then_list "case_when_then_list")
[else](#else "else")? 'END'

````

````

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")
-   [fun\_arg](#fun_arg "fun_arg")
-   [select\_field](#select_field "select_field")


## case\_when\_then\_list: ##

![](diagram/case_when_then_list.png)

````sql

`                                `
<div>

[case\_when\_then\_list](#case_when_then_list "case_when_then_list")

````

<div>

         ::= [case\_when\_then](#case_when_then "case_when_then")+

````

````

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")


## case\_when\_then: ##

![](diagram/case_when_then.png)

````sql

`                                `
<div>

[case\_when\_then](#case_when_then "case_when_then")

````

<div>

         ::= 'WHEN'
[search\_condition](#search_condition "search_condition") 'THEN'
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

````

referenced by:

-   [case\_when\_then\_list](#case_when_then_list "case_when_then_list")


## else: ##

![](diagram/else.png)

````sql

`                                `
<div>

[else](#else "else")     ::= 'ELSE'
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

````

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")


## table\_exp: ##

![](diagram/table_exp.png)

````sql

`                                `
<div>

[table\_exp](#table_exp "table_exp")

````

<div>

         ::= [from\_clause](#from_clause "from_clause")
[where\_clause](#where_clause "where_clause")?
[hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")?
[group\_by\_clause](#group_by_clause "group_by_clause")?
[having\_clause](#having_clause "having_clause")?
[order\_by\_clause](#order_by_clause "order_by_clause")?

````

````

referenced by:

-   [query\_spec](#query_spec "query_spec")


## from\_clause: ##

![](diagram/from_clause.png)

````sql

`                                `
<div>

[from\_clause](#from_clause "from_clause")

````

<div>

         ::= 'FROM'
[from\_column\_commalist](#from_column_commalist "from_column_commalist")

````

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## from\_column: ##

![](diagram/from_column.png)

````sql

`                                `
<div>

[from\_column](#from_column "from_column")

````

<div>

         ::= [table\_ref](#table_ref "table_ref")

````

<div>

           | '(' [join\_clause](#join_clause "join_clause") ')'

````

<div>

           | [join\_clause](#join_clause "join_clause")

````

````

referenced by:

-   [from\_column\_commalist](#from_column_commalist "from_column_commalist")


## from\_column\_commalist: ##

![](diagram/from_column_commalist.png)

````sql

`                                `
<div>

[from\_column\_commalist](#from_column_commalist "from_column_commalist")

````

<div>

         ::= [from\_column](#from_column "from_column") ( ','
[from\_column](#from_column "from_column") )\*

````

````

referenced by:

-   [from\_clause](#from_clause "from_clause")


## join\_clause: ##

![](diagram/join_clause.png)

````sql

`                                `
<div>

[join\_clause](#join_clause "join_clause")

````

<div>

         ::= [table\_ref](#table_ref "table_ref")
[join\_list](#join_list "join_list")

````

````

referenced by:

-   [from\_column](#from_column "from_column")


## join: ##

![](diagram/join.png)

````sql

`                                `
<div>

[join](#join "join")     ::=
[inner\_cross\_join](#inner_cross_join "inner_cross_join")

````

<div>

           | [outer\_join](#outer_join "outer_join")

````

````

referenced by:

-   [join\_list](#join_list "join_list")


## join\_list: ##

![](diagram/join_list.png)

````sql

`                                `
<div>

[join\_list](#join_list "join_list")

````

<div>

         ::= [join](#join "join")+

````

````

referenced by:

-   [join\_clause](#join_clause "join_clause")


## inner\_cross\_join: ##

![](diagram/inner_cross_join.png)

````sql

`                                `
<div>

[inner\_cross\_join](#inner_cross_join "inner_cross_join")

````

<div>

         ::= 'INNER'? 'JOIN' [join\_ref](#join_ref "join_ref")
[join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")

````

<div>

           | ( 'CROSS' | 'NATURAL' 'INNER'? ) 'JOIN'
[join\_ref](#join_ref "join_ref")

````

````

referenced by:

-   [join](#join "join")


## join\_on\_or\_using\_clause: ##

![](diagram/join_on_or_using_clause.png)

````sql

`                                `
<div>

[join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")

````

<div>

         ::= 'ON'
[search\_condition](#search_condition "search_condition")

````

<div>

           | 'USING' '('
[select\_field\_commalist](#select_field_commalist "select_field_commalist")
')'

````

````

referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")


## outer\_join: ##

![](diagram/outer_join.png)

````sql

`                                `
<div>

[outer\_join](#outer_join "outer_join")

````

<div>

         ::=
[query\_partition\_clause](#query_partition_clause "query_partition_clause")?
'NATURAL'? [outer\_join\_type](#outer_join_type "outer_join_type")
'JOIN' [join\_ref](#join_ref "join_ref")
[query\_partition\_clause](#query_partition_clause "query_partition_clause")?
[join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")?

````

````

referenced by:

-   [join](#join "join")


## query\_partition\_clause: ##

![](diagram/query_partition_clause.png)

````sql

`                                `
<div>

[query\_partition\_clause](#query_partition_clause "query_partition_clause")

````

<div>

         ::= 'PARTITION' 'BY' ( '('
[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
')' |
[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist") )

````

````

referenced by:

-   [outer\_join](#outer_join "outer_join")


## outer\_join\_type: ##

![](diagram/outer_join_type.png)

````sql

`                                `
<div>

[outer\_join\_type](#outer_join_type "outer_join_type")

````

<div>

         ::= ( 'FULL' | 'LEFT' | 'RIGHT' ) 'OUTER'?

````

````

referenced by:

-   [outer\_join](#outer_join "outer_join")


## table\_ref: ##

![](diagram/table_ref.png)

````sql

`                                `
<div>

[table\_ref](#table_ref "table_ref")

````

<div>

         ::= [table\_dblink](#table_dblink "table_dblink")

````

<div>

           | [query\_term](#query_term "query_term")
[NAME](#NAME "NAME")?

````

````

referenced by:

-   [from\_column](#from_column "from_column")
-   [join\_clause](#join_clause "join_clause")


## join\_ref: ##

![](diagram/join_ref.png)

````sql

`                                `
<div>

[join\_ref](#join_ref "join_ref") ::=
[table\_dblink](#table_dblink "table_dblink")

````

<div>

           | [query\_term](#query_term "query_term")
[NAME](#NAME "NAME")?

````

````

referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")


## hierarchical\_query\_clause: ##

![](diagram/hierarchical_query_clause.png)

````sql

`                                `
<div>

[hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")

````

<div>

         ::= ( 'START' 'WITH'
[search\_condition](#search_condition "search_condition") 'CONNECT' 'BY'
'NOCYCLE'? | 'CONNECT' 'BY' 'NOCYCLE'?
[search\_condition](#search_condition "search_condition") 'START' 'WITH'
) [search\_condition](#search_condition "search_condition")

````

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## where\_clause: ##

![](diagram/where_clause.png)

````sql

`                                `
<div>

[where\_clause](#where_clause "where_clause")

````

<div>

         ::= 'WHERE'
[search\_condition](#search_condition "search_condition")

````

````

referenced by:

-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [table\_exp](#table_exp "table_exp")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## group\_by\_clause: ##

![](diagram/group_by_clause.png)

````sql

`                                `
<div>

[group\_by\_clause](#group_by_clause "group_by_clause")

````

<div>

         ::= 'GROUP' 'BY'
[column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")

````

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## column\_ref\_commalist: ##

![](diagram/column_ref_commalist.png)

````sql

`                                `
<div>

[column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")

````

<div>

         ::= ( [column\_ref](#column_ref "column_ref") |
[function\_ref](#function_ref "function_ref") ) ( ',' (
[column\_ref](#column_ref "column_ref") |
[function\_ref](#function_ref "function_ref") ) )\*

````

````

referenced by:

-   [group\_by\_clause](#group_by_clause "group_by_clause")


## having\_clause: ##

![](diagram/having_clause.png)

````sql

`                                `
<div>

[having\_clause](#having_clause "having_clause")

````

<div>

         ::= 'HAVING'
[search\_condition](#search_condition "search_condition")

````

````

referenced by:

-   [table\_exp](#table_exp "table_exp")


## search\_condition: ##

![](diagram/search_condition.png)

````sql

`                                `
<div>

[search\_condition](#search_condition "search_condition")

````

<div>

         ::= ( [search\_condition](#search_condition "search_condition")
( 'AND' | 'OR' ) | 'NOT' )
[search\_condition](#search_condition "search_condition")

````

<div>

           | '('
[search\_condition](#search_condition "search_condition") ')'

````

<div>

           | [predicate](#predicate "predicate")

````

````

referenced by:

-   [case\_when\_then](#case_when_then "case_when_then")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [having\_clause](#having_clause "having_clause")
-   [hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")
-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [search\_condition](#search_condition "search_condition")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [where\_clause](#where_clause "where_clause")


## predicate: ##

![](diagram/predicate.png)

````sql

`                                `
<div>

[predicate](#predicate "predicate")

````

<div>

         ::=
[comparison\_predicate](#comparison_predicate "comparison_predicate")

````

<div>

           |
[between\_predicate](#between_predicate "between_predicate")

````

<div>

           | [like\_predicate](#like_predicate "like_predicate")

````

<div>

           | [test\_for\_null](#test_for_null "test_for_null")

````

<div>

           | [in\_predicate](#in_predicate "in_predicate")

````

<div>

           |
[all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

````

<div>

           | [existence\_test](#existence_test "existence_test")

````

````

referenced by:

-   [search\_condition](#search_condition "search_condition")


## comparison\_predicate: ##

![](diagram/comparison_predicate.png)

````sql

`                                `
<div>

[comparison\_predicate](#comparison_predicate "comparison_predicate")

````

<div>

         ::=
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

<div>

           | ( [scalar\_exp](#scalar_exp "scalar_exp") ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") ) 'PRIOR' | 'PRIOR'
[scalar\_exp](#scalar_exp "scalar_exp") ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") ) )
[scalar\_exp](#scalar_exp "scalar_exp")

````

````

referenced by:

-   [predicate](#predicate "predicate")


## COMPARISON: ##

![](diagram/COMPARISON.png)

````sql

`                                `
<div>

[COMPARISON](#COMPARISON "COMPARISON")

````

<div>

         ::= '!='

````

<div>

           | '\^='

````

<div>

           | '&lt;&gt;'

````

<div>

           | '&lt;'

````

<div>

           | '&gt;'

````

<div>

           | '&lt;='

````

<div>

           | '&gt;='

````

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [fun\_arg](#fun_arg "fun_arg")
-   [identifier](#identifier "identifier")
-   [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")


## between\_predicate: ##

![](diagram/between_predicate.png)

````sql

`                                `
<div>

[between\_predicate](#between_predicate "between_predicate")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( 'BETWEEN' |
[not\_between](#not_between "not_between") )
[scalar\_exp](#scalar_exp "scalar_exp") 'AND'
[scalar\_exp](#scalar_exp "scalar_exp")

````

````

referenced by:

-   [predicate](#predicate "predicate")


## not\_between: ##

![](diagram/not_between.png)

````sql

`                                `
<div>

[not\_between](#not_between "not_between")

````

<div>

         ::= 'NOT' 'BETWEEN'

````

````

referenced by:

-   [between\_predicate](#between_predicate "between_predicate")


## like\_predicate: ##

![](diagram/like_predicate.png)

````sql

`                                `
<div>

[like\_predicate](#like_predicate "like_predicate")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( 'LIKE' |
[not\_like](#not_like "not_like") )
[scalar\_exp](#scalar_exp "scalar_exp") [escape](#escape "escape")?

````

````

referenced by:

-   [predicate](#predicate "predicate")


## not\_like: ##

![](diagram/not_like.png)

````sql

`                                `
<div>

[not\_like](#not_like "not_like") ::= 'NOT' 'LIKE'

````

````

referenced by:

-   [like\_predicate](#like_predicate "like_predicate")


## escape: ##

![](diagram/escape.png)

````sql

`                                `
<div>

[escape](#escape "escape")   ::= 'ESCAPE' [atom](#atom "atom")

````

````

referenced by:

-   [like\_predicate](#like_predicate "like_predicate")


## test\_for\_null: ##

![](diagram/test_for_null.png)

````sql

`                                `
<div>

[test\_for\_null](#test_for_null "test_for_null")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") (
[is\_null](#is_null "is_null") |
[is\_not\_null](#is_not_null "is_not_null") )

````

````

referenced by:

-   [predicate](#predicate "predicate")


## is\_not\_null: ##

![](diagram/is_not_null.png)

````sql

`                                `
<div>

[is\_not\_null](#is_not_null "is_not_null")

````

<div>

         ::= 'IS' 'NOT' 'NULL'

````

````

referenced by:

-   [test\_for\_null](#test_for_null "test_for_null")


## is\_null: ##

![](diagram/is_null.png)

````sql

`                                `
<div>

[is\_null](#is_null "is_null")  ::= 'IS' 'NULL'

````

````

referenced by:

-   [test\_for\_null](#test_for_null "test_for_null")


## in\_predicate: ##

![](diagram/in_predicate.png)

````sql

`                                `
<div>

[in\_predicate](#in_predicate "in_predicate")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( 'IN' |
[not\_in](#not_in "not_in") ) ( '(' ( [subquery](#subquery "subquery") |
[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist") )
')' | [scalar\_exp](#scalar_exp "scalar_exp") )

````

````

referenced by:

-   [predicate](#predicate "predicate")


## not\_in: ##

![](diagram/not_in.png)

````sql

`                                `
<div>

[not\_in](#not_in "not_in")   ::= 'NOT' 'IN'

````

````

referenced by:

-   [in\_predicate](#in_predicate "in_predicate")


## all\_or\_any\_predicate: ##

![](diagram/all_or_any_predicate.png)

````sql

`                                `
<div>

[all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") )
[any\_all\_some](#any_all_some "any_all_some")
[subquery](#subquery "subquery")

````

````

referenced by:

-   [predicate](#predicate "predicate")


## any\_all\_some: ##

![](diagram/any_all_some.png)

````sql

`                                `
<div>

[any\_all\_some](#any_all_some "any_all_some")

````

<div>

         ::= 'ANY'

````

<div>

           | 'ALL'

````

<div>

           | 'SOME'

````

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")


## existence\_test: ##

![](diagram/existence_test.png)

````sql

`                                `
<div>

[existence\_test](#existence_test "existence_test")

````

<div>

         ::= 'EXISTS' [subquery](#subquery "subquery")

````

````

referenced by:

-   [predicate](#predicate "predicate")


## table\_coll\_expr: ##

![](diagram/table_coll_expr.png)

````sql

`                                `
<div>

[table\_coll\_expr](#table_coll_expr "table_coll_expr")

````

<div>

         ::= [TABLE](#TABLE "TABLE") '(' (
[column\_ref](#column_ref "column_ref") |
[function\_ref](#function_ref "function_ref") |
[subquery](#subquery "subquery") ) ')'

````

````

referenced by:

-   [table\_dblink](#table_dblink "table_dblink")


## subquery: ##

![](diagram/subquery.png)

````sql

`                                `
<div>

[subquery](#subquery "subquery") ::=
[query\_exp](#query_exp "query_exp")

````

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [existence\_test](#existence_test "existence_test")
-   [fun\_arg](#fun_arg "fun_arg")
-   [in\_predicate](#in_predicate "in_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")


## scalar\_opt\_as\_exp\_1: ##

![](diagram/scalar_opt_as_exp_1.png)

````sql

`                                `
<div>

[scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

````

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") )
[scalar\_exp](#scalar_exp "scalar_exp") | [AS](#AS "AS")?
[NAME](#NAME "NAME") )?

````

````

referenced by:

-   [assignment\_statement](#assignment_statement "assignment_statement")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")


## scalar\_opt\_as\_exp: ##

![](diagram/scalar_opt_as_exp.png)

````sql

`                                `
<div>

[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

````

<div>

         ::=
[scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

````

<div>

           |
[scalar\_opt\_as\_exp\_2](#scalar_opt_as_exp_2 "scalar_opt_as_exp_2")

````

````

referenced by:

-   [assignment](#assignment "assignment")
-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [case\_when\_then](#case_when_then "case_when_then")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [else](#else "else")
-   [insert\_atom](#insert_atom "insert_atom")
-   [scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
-   [select\_field](#select_field "select_field")


## scalar\_exp: ##

![](diagram/scalar_exp.png)

````sql

`                                `
<div>

[scalar\_exp](#scalar_exp "scalar_exp")

````

<div>

         ::= [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp") ( '||'
[scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp") )\*

````

````

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [between\_predicate](#between_predicate "between_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [function\_ref](#function_ref "function_ref")
-   [in\_predicate](#in_predicate "in_predicate")
-   [like\_predicate](#like_predicate "like_predicate")
-   [ordering\_spec](#ordering_spec "ordering_spec")
-   [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")
-   [test\_for\_null](#test_for_null "test_for_null")


## scalar\_sub\_exp: ##

![](diagram/scalar_sub_exp.png)

````sql

`                                `
<div>

[scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

````

<div>

         ::= ( [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp") (
'+' | '-' | '\*' | '/' | 'div' ) |
[unary\_add\_or\_subtract](#unary_add_or_subtract "unary_add_or_subtract")
) [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

````

<div>

           | 'NULL'

````

<div>

           | [atom](#atom "atom")

````

<div>

           | [subquery](#subquery "subquery")

````

<div>

           | [column\_ref](#column_ref "column_ref")

````

<div>

           | [function\_ref](#function_ref "function_ref")

````

<div>

           | '(' [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
')' [JSON](#JSON "JSON")?

````

````

referenced by:

-   [scalar\_exp](#scalar_exp "scalar_exp")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## unary\_add\_or\_subtract: ##

![](diagram/unary_add_or_subtract.png)

````sql

`                                `
<div>

[unary\_add\_or\_subtract](#unary_add_or_subtract "unary_add_or_subtract")

````

<div>

         ::= '+'

````

<div>

           | '-'

````

````

referenced by:

-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## scalar\_exp\_commalist: ##

![](diagram/scalar_exp_commalist.png)

````sql

`                                `
<div>

[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")

````

<div>

         ::=
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp") ( ','
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp") )\*

````

````

referenced by:

-   [in\_predicate](#in_predicate "in_predicate")
-   [query\_partition\_clause](#query_partition_clause "query_partition_clause")


## atom: ##

![](diagram/atom.png)

````sql

`                                `
<div>

[atom](#atom "atom")     ::=
[parameter\_ref](#parameter_ref "parameter_ref")

````

<div>

           | [literal](#literal "literal")

````

<div>

           | 'USER'

````

````

referenced by:

-   [escape](#escape "escape")
-   [fun\_arg](#fun_arg "fun_arg")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")


## parameter\_ref: ##

![](diagram/parameter_ref.png)

````sql

`                                `
<div>

[parameter\_ref](#parameter_ref "parameter_ref")

````

<div>

         ::= [parameter](#parameter "parameter") ( 'INDICATOR'?
[parameter](#parameter "parameter") )?

````

````

referenced by:

-   [atom](#atom "atom")
-   [target](#target "target")


## function\_ref: ##

![](diagram/function_ref.png)

````sql

`                                `
<div>

[function\_ref](#function_ref "function_ref")

````

<div>

         ::= ( [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? )? '(' (
[fun\_args](#fun_args "fun_args") |
[fun\_args\_named](#fun_args_named "fun_args_named") )? ')' | 'FUNS' (
'(' ( [fun\_args](#fun_args "fun_args") |
[fun\_args\_named](#fun_args_named "fun_args_named") | '\*' | 'DISTINCT'
[column\_ref](#column_ref "column_ref") | 'ALL'
[scalar\_exp](#scalar_exp "scalar_exp") )? ')' )? )
[JSON](#JSON "JSON")\*

````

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

`                                `
<div>

[fun\_args](#fun_args "fun_args") ::= [fun\_arg](#fun_arg "fun_arg") (
',' [fun\_arg](#fun_arg "fun_arg") )\*

````

````

referenced by:

-   [function\_ref](#function_ref "function_ref")


## fun\_arg: ##

![](diagram/fun_arg.png)

````sql

`                                `
<div>

[fun\_arg](#fun_arg "fun_arg")  ::= '(' [fun\_arg](#fun_arg "fun_arg")
')'

````

<div>

           | [atom](#atom "atom")

````

<div>

           | [case\_when\_exp](#case_when_exp "case_when_exp")

````

<div>

           | [column\_ref](#column_ref "column_ref")

````

<div>

           | [fun\_arg](#fun_arg "fun_arg") ( 'AS'? [NAME](#NAME "NAME")
| ( '\*' | '+' | '-' | '/' | '=' | 'div' | '||' |
[COMPARISON](#COMPARISON "COMPARISON") ) [fun\_arg](#fun_arg "fun_arg")
)

````

<div>

           | [function\_ref](#function_ref "function_ref")

````

<div>

           | 'NULL'

````

<div>

           | [subquery](#subquery "subquery")

````

<div>

           | ( '+' | '-' ) [fun\_arg](#fun_arg "fun_arg")

````

````

referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [fun\_args](#fun_args "fun_args")


## fun\_args\_named: ##

![](diagram/fun_args_named.png)

````sql

`                                `
<div>

[fun\_args\_named](#fun_args_named "fun_args_named")

````

<div>

         ::= [fun\_arg\_named](#fun_arg_named "fun_arg_named") ( ','
[fun\_arg\_named](#fun_arg_named "fun_arg_named") )\*

````

````

referenced by:

-   [function\_ref](#function_ref "function_ref")


## fun\_arg\_named: ##

![](diagram/fun_arg_named.png)

````sql

`                                `
<div>

[fun\_arg\_named](#fun_arg_named "fun_arg_named")

````

<div>

         ::= [identifier](#identifier "identifier") '=&gt;' (
[identifier](#identifier "identifier") | [literal](#literal "literal") |
[parameter](#parameter "parameter") )

````

````

referenced by:

-   [fun\_args\_named](#fun_args_named "fun_args_named")


## literal: ##

![](diagram/literal.png)

````sql

`                                `
<div>

[literal](#literal "literal")  ::= [STRING](#STRING "STRING")

````

<div>

           | [INTNUM](#INTNUM "INTNUM")

````

<div>

           | [APPROXNUM](#APPROXNUM "APPROXNUM")

````

````

referenced by:

-   [atom](#atom "atom")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")


## APPROXNUM: ##

![](diagram/APPROXNUM.png)

````sql

`                                `
<div>

[APPROXNUM](#APPROXNUM "APPROXNUM")

````

<div>

         ::= ( '.' \[0-9\] | \[0-9\]+ '.'? ) \[0-9\]\* ( \[eE\]

````

````

referenced by:

-   [literal](#literal "literal")


## table: ##

![](diagram/table.png)

````sql

`                                `
<div>

[table](#table "table")    ::= [identifier](#identifier "identifier") (
'.' [identifier](#identifier "identifier") )?

````

<div>

           | [parameter](#parameter "parameter")

````

````

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [create\_table\_def](#create_table_def "create_table_def")
-   [drop\_index\_def](#drop_index_def "drop_index_def")
-   [drop\_view\_def](#drop_view_def "drop_view_def")
-   [on\_obj\_clause](#on_obj_clause "on_obj_clause")
-   [table\_alias](#table_alias "table_alias")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_list](#table_list "table_list")
-   [truncate\_table](#truncate_table "truncate_table")
-   [view\_def](#view_def "view_def")


## table\_alias: ##

![](diagram/table_alias.png)

````sql

`                                `
<div>

[table\_alias](#table_alias "table_alias")

````

<div>

         ::= ( [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? |
[parameter](#parameter "parameter") ) [NAME](#NAME "NAME")

````

<div>

           | [table](#table "table")

````

````

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [table\_dblink](#table_dblink "table_dblink")


## table\_dblink: ##

![](diagram/table_dblink.png)

````sql

`                                `
<div>

[table\_dblink](#table_dblink "table_dblink")

````

<div>

         ::= ( [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? |
[parameter](#parameter "parameter") ) [DBLINK](#DBLINK "DBLINK")
[NAME](#NAME "NAME")?

````

<div>

           | [table\_alias](#table_alias "table_alias")

````

<div>

           | [table\_coll\_expr](#table_coll_expr "table_coll_expr")

````

````

referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [insert\_statement](#insert_statement "insert_statement")
-   [join\_ref](#join_ref "join_ref")
-   [table\_ref](#table_ref "table_ref")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")


## column\_ref: ##

![](diagram/column_ref.png)

````sql

`                                `
<div>

[column\_ref](#column_ref "column_ref")

````

<div>

         ::= [identifier](#identifier "identifier") ( ( '.'
[identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? )? ( [JSON](#JSON "JSON") |
'(' '+' ')' )? | '.' ( [identifier](#identifier "identifier") '.' )?
'\*' )

````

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

`                                `
<div>

[data\_type](#data_type "data_type")

````

<div>

         ::= [BFILE](#BFILE "BFILE")

````

<div>

           | [BINARY\_DOUBLE](#BINARY_DOUBLE "BINARY_DOUBLE")

````

<div>

           | [BINARY\_FLOAT](#BINARY_FLOAT "BINARY_FLOAT")

````

<div>

           | [BLOB](#BLOB "BLOB")

````

<div>

           | [CHAR](#CHAR "CHAR")

````

<div>

           | [CLOB](#CLOB "CLOB")

````

<div>

           | [DATE](#DATE "DATE")

````

<div>

           | [FLOAT](#FLOAT "FLOAT")

````

<div>

           | [LONG](#LONG "LONG") [RAW](#RAW "RAW")?

````

<div>

           | ( [identifier](#identifier "identifier") '.' )?
[NAME](#NAME "NAME")

````

<div>

           | [NCLOB](#NCLOB "NCLOB")

````

<div>

           | [NUMBER](#NUMBER "NUMBER")

````

<div>

           | [RAW](#RAW "RAW")

````

<div>

           | [ROWID](#ROWID "ROWID")

````

<div>

           | [STRING](#STRING "STRING")

````

<div>

           | [TIMESTAMP](#TIMESTAMP "TIMESTAMP")

````

<div>

           | [UROWID](#UROWID "UROWID")

````

<div>

           | [VARCHAR2](#VARCHAR2 "VARCHAR2")

````

<div>

           | [XMLTYPE](#XMLTYPE "XMLTYPE")

````

<div>

           | ( ( [CHAR](#CHAR "CHAR") | [FLOAT](#FLOAT "FLOAT") |
[NAME](#NAME "NAME") | [NCHAR](#NCHAR "NCHAR") |
[NUMBER](#NUMBER "NUMBER") | [NVARCHAR2](#NVARCHAR2 "NVARCHAR2")
[c](#c "c") | [RAW](#RAW "RAW") | [TIMESTAMP](#TIMESTAMP "TIMESTAMP") |
[UROWID](#UROWID "UROWID") | [VARCHAR2](#VARCHAR2 "VARCHAR2") ) '(' | (
[NAME](#NAME "NAME") | [NUMBER](#NUMBER "NUMBER") ) '('
[sgn\_num](#sgn_num "sgn_num") ',' ) [sgn\_num](#sgn_num "sgn_num") ')'

````

````

referenced by:

-   [column\_def](#column_def "column_def")


## sgn\_num: ##

![](diagram/sgn_num.png)

````sql

`                                `
<div>

[sgn\_num](#sgn_num "sgn_num")  ::= '-'? [INTNUM](#INTNUM "INTNUM")

````

````

referenced by:

-   [data\_type](#data_type "data_type")


## column: ##

![](diagram/column.png)

````sql

`                                `
<div>

[column](#column "column")   ::= [identifier](#identifier "identifier")

````

````

referenced by:

-   [assignment](#assignment "assignment")
-   [column\_commalist](#column_commalist "column_commalist")
-   [column\_def](#column_def "column_def")


## cursor: ##

![](diagram/cursor.png)

````sql

`                                `
<div>

[cursor](#cursor "cursor")   ::= [identifier](#identifier "identifier")

````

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

`                                `
<div>

[parameter](#parameter "parameter")

````

<div>

         ::= [PARAMETER](#PARAMETER "PARAMETER")

````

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

`                                `
<div>

[PARAMETER](#PARAMETER "PARAMETER")

````

<div>

         ::= ':' \[A-Za-z0-9\_\\.\]+

````

````

referenced by:

-   [parameter](#parameter "parameter")


## identifier: ##

![](diagram/identifier.png)

````sql

`                                `
<div>

[identifier](#identifier "identifier")

````

<div>

         ::= [NAME](#NAME "NAME")

````

<div>

           | [ADMIN](#ADMIN "ADMIN")

````

<div>

           | [AUTHENTICATION](#AUTHENTICATION "AUTHENTICATION")

````

<div>

           | [AUTHORIZATION](#AUTHORIZATION "AUTHORIZATION")

````

<div>

           | [BAG](#BAG "BAG")

````

<div>

           | [BEGIN](#BEGIN "BEGIN")

````

<div>

           | [BFILE](#BFILE "BFILE")

````

<div>

           | [BINARY\_DOUBLE](#BINARY_DOUBLE "BINARY_DOUBLE")

````

<div>

           | [BINARY\_FLOAT](#BINARY_FLOAT "BINARY_FLOAT")

````

<div>

           | [BITMAP](#BITMAP "BITMAP")

````

<div>

           | [BLOB](#BLOB "BLOB")

````

<div>

           | [BODY](#BODY "BODY")

````

<div>

           | [CALL](#CALL "CALL")

````

<div>

           | [CASCADE](#CASCADE "CASCADE")

````

<div>

           | [CLOB](#CLOB "CLOB")

````

<div>

           | [CLOSE](#CLOSE "CLOSE")

````

<div>

           | [COMMIT](#COMMIT "COMMIT")

````

<div>

           | [COMPARISON](#COMPARISON "COMPARISON")

````

<div>

           | [CONSTRAINTS](#CONSTRAINTS "CONSTRAINTS")

````

<div>

           | [CONTENTS](#CONTENTS "CONTENTS")

````

<div>

           | [CONTEXT](#CONTEXT "CONTEXT")

````

<div>

           | [CONTINUE](#CONTINUE "CONTINUE")

````

<div>

           | [CROSS](#CROSS "CROSS")

````

<div>

           | [CURRENT](#CURRENT "CURRENT")

````

<div>

           | [CURSOR](#CURSOR "CURSOR")

````

<div>

           | [DATABASE](#DATABASE "DATABASE")

````

<div>

           | [DATAFILES](#DATAFILES "DATAFILES")

````

<div>

           | [DBLINK](#DBLINK "DBLINK")

````

<div>

           | [DEFERRED](#DEFERRED "DEFERRED")

````

<div>

           | [DELEGATE](#DELEGATE "DELEGATE")

````

<div>

           | [DIRECTORY](#DIRECTORY "DIRECTORY")

````

<div>

           | [END](#END "END")

````

<div>

           | [ENTERPRISE](#ENTERPRISE "ENTERPRISE")

````

<div>

           | [ESCAPE](#ESCAPE "ESCAPE")

````

<div>

           | [EXCEPT](#EXCEPT "EXCEPT")

````

<div>

           | [EXECUTE](#EXECUTE "EXECUTE")

````

<div>

           | [EXTERNALLY](#EXTERNALLY "EXTERNALLY")

````

<div>

           | [FETCH](#FETCH "FETCH")

````

<div>

           | [FILTER\_WITH](#FILTER_WITH "FILTER_WITH")

````

<div>

           | [FORCE](#FORCE "FORCE")

````

<div>

           | [FOREIGN](#FOREIGN "FOREIGN")

````

<div>

           | [FOUND](#FOUND "FOUND")

````

<div>

           | [FULL](#FULL "FULL")

````

<div>

           | [FUNCTION](#FUNCTION "FUNCTION")

````

<div>

           | [GLOBALLY](#GLOBALLY "GLOBALLY")

````

<div>

           | [GOTO](#GOTO "GOTO")

````

<div>

           | [HASHMAP](#HASHMAP "HASHMAP")

````

<div>

           | [HIERARCHY](#HIERARCHY "HIERARCHY")

````

<div>

           | [IF](#IF "IF")

````

<div>

           | [IMMEDIATE](#IMMEDIATE "IMMEDIATE")

````

<div>

           | [INCLUDING](#INCLUDING "INCLUDING")

````

<div>

           | [INDICATOR](#INDICATOR "INDICATOR")

````

<div>

           | [INNER](#INNER "INNER")

````

<div>

           | [INVALIDATION](#INVALIDATION "INVALIDATION")

````

<div>

           | [JOIN](#JOIN "JOIN")

````

<div>

           | [JSON](#JSON "JSON")

````

<div>

           | [KEEP](#KEEP "KEEP")

````

<div>

           | [KEY](#KEY "KEY")

````

<div>

           | [KEYLIST](#KEYLIST "KEYLIST")

````

<div>

           | [LEFT](#LEFT "LEFT")

````

<div>

           | [LINK](#LINK "LINK")

````

<div>

           | [LOCAL](#LOCAL "LOCAL")

````

<div>

           | [LOG](#LOG "LOG")

````

<div>

           | [MATERIALIZED](#MATERIALIZED "MATERIALIZED")

````

<div>

           | [NATURAL](#NATURAL "NATURAL")

````

<div>

           | [NCHAR](#NCHAR "NCHAR")

````

<div>

           | [NCLOB](#NCLOB "NCLOB")

````

<div>

           | [NO](#NO "NO")

````

<div>

           | [NONE](#NONE "NONE")

````

<div>

           | [NORM\_WITH](#NORM_WITH "NORM_WITH")

````

<div>

           | [NVARCHAR2](#NVARCHAR2 "NVARCHAR2")

````

<div>

           | [ONLINE](#ONLINE "ONLINE")

````

<div>

           | [OPEN](#OPEN "OPEN")

````

<div>

           | [ORDERED\_SET](#ORDERED_SET "ORDERED_SET")

````

<div>

           | [OUTER](#OUTER "OUTER")

````

<div>

           | [PACKAGE](#PACKAGE "PACKAGE")

````

<div>

           | [PARTITION](#PARTITION "PARTITION")

````

<div>

           | [PRESERVE](#PRESERVE "PRESERVE")

````

<div>

           | [PRIMARY](#PRIMARY "PRIMARY")

````

<div>

           | [PRIVILEGES](#PRIVILEGES "PRIVILEGES")

````

<div>

           | [PROCEDURE](#PROCEDURE "PROCEDURE")

````

<div>

           | [PROFILE](#PROFILE "PROFILE")

````

<div>

           | [PURGE](#PURGE "PURGE")

````

<div>

           | [QUOTA](#QUOTA "QUOTA")

````

<div>

           | [REFERENCES](#REFERENCES "REFERENCES")

````

<div>

           | [REQUIRED](#REQUIRED "REQUIRED")

````

<div>

           | [RETURN](#RETURN "RETURN")

````

<div>

           | [RETURNING](#RETURNING "RETURNING")

````

<div>

           | [REUSE](#REUSE "REUSE")

````

<div>

           | [RIGHT](#RIGHT "RIGHT")

````

<div>

           | [ROLE](#ROLE "ROLE")

````

<div>

           | [ROLES](#ROLES "ROLES")

````

<div>

           | [ROLLBACK](#ROLLBACK "ROLLBACK")

````

<div>

           | [ROWID](#ROWID "ROWID")

````

<div>

           | [SCHEMA](#SCHEMA "SCHEMA")

````

<div>

           | [SEQUENCE](#SEQUENCE "SEQUENCE")

````

<div>

           | [SQLERROR](#SQLERROR "SQLERROR")

````

<div>

           | [STORAGE](#STORAGE "STORAGE")

````

<div>

           | [TIMESTAMP](#TIMESTAMP "TIMESTAMP")

````

<div>

           | [TYPE](#TYPE "TYPE")

````

<div>

           | [UNLIMITED](#UNLIMITED "UNLIMITED")

````

<div>

           | [UROWID](#UROWID "UROWID")

````

<div>

           | [USERS](#USERS "USERS")

````

<div>

           | [USING](#USING "USING")

````

<div>

           | [VALIDATE](#VALIDATE "VALIDATE")

````

<div>

           | [WHENEVER](#WHENEVER "WHENEVER")

````

<div>

           | [WORK](#WORK "WORK")

````

<div>

           | [XMLTYPE](#XMLTYPE "XMLTYPE")

````

````

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")
-   [cluster\_name](#cluster_name "cluster_name")
-   [column](#column "column")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [column\_ref](#column_ref "column_ref")
-   [create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
-   [create\_role\_def](#create_role_def "create_role_def")
-   [create\_user\_def](#create_user_def "create_user_def")
-   [cursor](#cursor "cursor")
-   [data\_type](#data_type "data_type")
-   [drop\_context\_def](#drop_context_def "drop_context_def")
-   [drop\_directory\_def](#drop_directory_def "drop_directory_def")
-   [drop\_profile\_def](#drop_profile_def "drop_profile_def")
-   [drop\_role\_def](#drop_role_def "drop_role_def")
-   [drop\_table\_def](#drop_table_def "drop_table_def")
-   [drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")
-   [drop\_user\_def](#drop_user_def "drop_user_def")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")
-   [function\_name](#function_name "function_name")
-   [function\_ref](#function_ref "function_ref")
-   [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
-   [grantee\_revokee](#grantee_revokee "grantee_revokee")
-   [identified](#identified "identified")
-   [index\_name](#index_name "index_name")
-   [materialized\_view\_name](#materialized_view_name "materialized_view_name")
-   [on\_obj\_clause](#on_obj_clause "on_obj_clause")
-   [package\_name](#package_name "package_name")
-   [procedure\_name](#procedure_name "procedure_name")
-   [quota](#quota "quota")
-   [schema](#schema "schema")
-   [sequence\_name](#sequence_name "sequence_name")
-   [synonym\_name](#synonym_name "synonym_name")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_dblink](#table_dblink "table_dblink")
-   [target](#target "target")
-   [trigger\_name](#trigger_name "trigger_name")
-   [type\_name](#type_name "type_name")
-   [user\_list](#user_list "user_list")
-   [user\_opt](#user_opt "user_opt")
-   [when\_action](#when_action "when_action")


## when\_action: ##

![](diagram/when_action.png)

````sql

`                                `
<div>

[when\_action](#when_action "when_action")

````

<div>

         ::= 'GOTO' [identifier](#identifier "identifier")

````

<div>

           | 'CONTINUE'

````

````

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")


------------------------------------------------------------------------

  --- ------------------------------------------------------------------------------------------------------------------------------ ----------------------------------------------------------------------------------------------------------------------------
      ... generated by [Railroad Diagram Generator](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui"){.signature}   [![](diagram/rr-1.59.1797.png)](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui")
  --- ------------------------------------------------------------------------------------------------------------------------------ ----------------------------------------------------------------------------------------------------------------------------


