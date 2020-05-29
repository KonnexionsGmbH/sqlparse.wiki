## plsql\_block\_sql\_list: ##

![](diagram/plsql_block_sql_list.png)

<div class="ebnf">

`   `

<div>

[plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

</div>

<div>

         ::= [plsql\_block](#plsql_block "plsql_block")

</div>

<div>

           | [sql\_list](#sql_list "sql_list")

</div>

</div>

no references

  

## plsql\_block: ##

![](diagram/plsql_block.png)

<div class="ebnf">

`   `

<div>

[plsql\_block](#plsql_block "plsql_block")

</div>

<div>

         ::= [plsql\_body](#plsql_body "plsql_body")

</div>

</div>

referenced by:

  - [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

  

## sql\_list: ##

![](diagram/sql_list.png)

<div class="ebnf">

`   `

<div>

[sql\_list](#sql_list "sql_list") ::= ( [sql](#sql "sql") ';'
[extra](#extra "extra")? )+

</div>

</div>

referenced by:

  - [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

  

## extra: ##

![](diagram/extra.png)

<div class="ebnf">

`   `

<div>

[extra](#extra "extra")    ::= [NAME](#NAME "NAME") ';'

</div>

</div>

referenced by:

  - [sql\_list](#sql_list "sql_list")

  

## DBLINK: ##

![](diagram/DBLINK.png)

<div class="ebnf">

`   `

<div>

[DBLINK](#DBLINK "DBLINK")   ::= '"@' \[A-Za-z0-9\_\\$\#.@\]+ '"'

</div>

</div>

referenced by:

  - [identifier](#identifier "identifier")
  - [table\_dblink](#table_dblink "table_dblink")

  

## NAME: ##

![](diagram/NAME.png)

<div class="ebnf">

`   `

<div>

[NAME](#NAME "NAME")     ::= \[A-Za-z\] \[A-Za-z0-9\_\\$\#@\~\]\*

</div>

</div>

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")
  - [case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")
  - [data\_type](#data_type "data_type")
  - [extra](#extra "extra")
  - [fun\_arg](#fun_arg "fun_arg")
  - [function\_name](#function_name "function_name")
  - [identifier](#identifier "identifier")
  - [join\_ref](#join_ref "join_ref")
  - [role\_list](#role_list "role_list")
  - [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")
  - [select\_field](#select_field "select_field")
  - [system\_privilege](#system_privilege "system_privilege")
  - [table\_alias](#table_alias "table_alias")
  - [table\_dblink](#table_dblink "table_dblink")
  - [table\_ref](#table_ref "table_ref")
  - [tbl\_type](#tbl_type "tbl_type")

  

## sql: ##

![](diagram/sql.png)

<div class="ebnf">

`   `

<div>

[sql](#sql "sql")      ::=
[manipulative\_statement](#manipulative_statement "manipulative_statement")

</div>

<div>

           | [schema](#schema "schema")

</div>

</div>

referenced by:

  - [sql\_list](#sql_list "sql_list")

  

## plsql\_body: ##

![](diagram/plsql_body.png)

<div class="ebnf">

`   `

<div>

[plsql\_body](#plsql_body "plsql_body")

</div>

<div>

         ::= 'BEGIN'
[statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")
'END' ';'

</div>

</div>

referenced by:

  - [plsql\_block](#plsql_block "plsql_block")

  

## statement\_pragma\_list: ##

![](diagram/statement_pragma_list.png)

<div class="ebnf">

`   `

<div>

[statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")

</div>

<div>

         ::= [statement\_pragma](#statement_pragma "statement_pragma")+

</div>

</div>

referenced by:

  - [plsql\_body](#plsql_body "plsql_body")

  

## statement\_pragma: ##

![](diagram/statement_pragma.png)

<div class="ebnf">

`   `

<div>

[statement\_pragma](#statement_pragma "statement_pragma")

</div>

<div>

         ::= [assign\_statement](#assign_statement "assign_statement")

</div>

<div>

           | [close\_statement](#close_statement "close_statement")

</div>

<div>

           | [commit\_statement](#commit_statement "commit_statement")

</div>

<div>

           | [cursor\_def](#cursor_def "cursor_def")

</div>

<div>

           |
[delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")

</div>

<div>

           |
[delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")

</div>

<div>

           | [fetch\_statement](#fetch_statement "fetch_statement")

</div>

<div>

           | [function\_ref](#function_ref "function_ref")

</div>

<div>

           | [insert\_statement](#insert_statement "insert_statement")

</div>

<div>

           | [open\_statement](#open_statement "open_statement")

</div>

<div>

           | [procedure\_call](#procedure_call "procedure_call")

</div>

<div>

           |
[rollback\_statement](#rollback_statement "rollback_statement")

</div>

<div>

           | [select\_statement](#select_statement "select_statement")

</div>

<div>

           |
[update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</div>

<div>

           |
[update\_statement\_searched](#update_statement_searched "update_statement_searched")

</div>

<div>

           | 'WHENEVER' ( 'NOT' 'FOUND' | 'SQLERROR' )
[when\_action](#when_action "when_action")

</div>

</div>

referenced by:

  - [statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")

  

## assignment\_statement: ##

![](diagram/assignment_statement.png)

<div class="ebnf">

`   `

<div>

[assignment\_statement](#assignment_statement "assignment_statement")

</div>

<div>

         ::= [parameter](#parameter "parameter") ':='
[scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

</div>

</div>

no references

  

## procedure\_call: ##

![](diagram/procedure_call.png)

<div class="ebnf">

`   `

<div>

[procedure\_call](#procedure_call "procedure_call")

</div>

<div>

         ::= 'CALL' [function\_ref](#function_ref "function_ref")

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## schema: ##

![](diagram/schema.png)

<div class="ebnf">

`   `

<div>

[schema](#schema "schema")   ::= 'CREATE' 'SCHEMA' 'AUTHORIZATION'
[identifier](#identifier "identifier")
[schema\_element\_list](#schema_element_list "schema_element_list")?

</div>

</div>

referenced by:

  - [sql](#sql "sql")

  

## schema\_element\_list: ##

![](diagram/schema_element_list.png)

<div class="ebnf">

`   `

<div>

[schema\_element\_list](#schema_element_list "schema_element_list")

</div>

<div>

         ::= [schema\_element](#schema_element "schema_element")+

</div>

</div>

referenced by:

  - [schema](#schema "schema")

  

## schema\_element: ##

![](diagram/schema_element.png)

<div class="ebnf">

`   `

<div>

[schema\_element](#schema_element "schema_element")

</div>

<div>

         ::= [create\_table\_def](#create_table_def "create_table_def")

</div>

<div>

           | [view\_def](#view_def "view_def")

</div>

<div>

           | [grant\_def](#grant_def "grant_def")

</div>

</div>

referenced by:

  - [schema\_element\_list](#schema_element_list "schema_element_list")

  

## create\_role\_def: ##

![](diagram/create_role_def.png)

<div class="ebnf">

`   `

<div>

[create\_role\_def](#create_role_def "create_role_def")

</div>

<div>

         ::= 'CREATE' 'ROLE' [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## create\_table\_def: ##

![](diagram/create_table_def.png)

<div class="ebnf">

`   `

<div>

[create\_table\_def](#create_table_def "create_table_def")

</div>

<div>

         ::= 'CREATE' [create\_opts](#create_opts "create_opts")?
'TABLE' [table](#table "table") '(' (
[base\_table\_element](#base_table_element "base_table_element") ( ','
[base\_table\_element](#base_table_element "base_table_element") )\* )?
')'

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [schema\_element](#schema_element "schema_element")

  

## create\_user\_def: ##

![](diagram/create_user_def.png)

<div class="ebnf">

`   `

<div>

[create\_user\_def](#create_user_def "create_user_def")

</div>

<div>

         ::= 'CREATE' 'USER' [identifier](#identifier "identifier")
[identified](#identified "identified")
[user\_opts\_list](#user_opts_list "user_opts_list")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## create\_index\_def: ##

![](diagram/create_index_def.png)

<div class="ebnf">

`   `

<div>

[create\_index\_def](#create_index_def "create_index_def")

</div>

<div>

         ::= 'CREATE'
[create\_index\_opts](#create_index_opts "create_index_opts")? 'INDEX'
[index\_name](#index_name "index_name")? 'ON'
[table\_alias](#table_alias "table_alias")
[create\_index\_spec](#create_index_spec "create_index_spec")?
[create\_index\_norm](#create_index_norm "create_index_norm")?
[create\_index\_filter](#create_index_filter "create_index_filter")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## create\_index\_opts: ##

![](diagram/create_index_opts.png)

<div class="ebnf">

`   `

<div>

[create\_index\_opts](#create_index_opts "create_index_opts")

</div>

<div>

         ::= 'BITMAP'

</div>

<div>

           | 'HASHMAP'

</div>

<div>

           | 'KEYLIST'

</div>

<div>

           | 'UNIQUE'

</div>

</div>

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## index\_name: ##

![](diagram/index_name.png)

<div class="ebnf">

`   `

<div>

[index\_name](#index_name "index_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")
  - [drop\_index\_def](#drop_index_def "drop_index_def")

  

## create\_index\_spec: ##

![](diagram/create_index_spec.png)

<div class="ebnf">

`   `

<div>

[create\_index\_spec](#create_index_spec "create_index_spec")

</div>

<div>

         ::= '('
[create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")
')'

</div>

</div>

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## create\_index\_spec\_items: ##

![](diagram/create_index_spec_items.png)

<div class="ebnf">

`   `

<div>

[create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

</div>

<div>

         ::=
[create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
( ','
[create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")
)\*

</div>

</div>

referenced by:

  - [create\_index\_spec](#create_index_spec "create_index_spec")
  - [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

  

## create\_index\_spec\_column: ##

![](diagram/create_index_spec_column.png)

<div class="ebnf">

`   `

<div>

[create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")

</div>

<div>

         ::= [identifier](#identifier "identifier")
[JSON](#JSON "JSON")?

</div>

</div>

referenced by:

  - [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

  

## JSON: ##

![](diagram/JSON.png)

<div class="ebnf">

`   `

<div>

[JSON](#JSON "JSON")     ::= '|' \[:{\\\[\#\] \[^|\]+ '|'

</div>

</div>

referenced by:

  - [column\_ref](#column_ref "column_ref")
  - [create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
  - [function\_ref](#function_ref "function_ref")
  - [identifier](#identifier "identifier")
  - [query\_term](#query_term "query_term")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## create\_index\_norm: ##

![](diagram/create_index_norm.png)

<div class="ebnf">

`   `

<div>

[create\_index\_norm](#create_index_norm "create_index_norm")

</div>

<div>

         ::= [NORM\_WITH](#NORM_WITH "NORM_WITH")
[STRING](#STRING "STRING")

</div>

</div>

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## STRING: ##

![](diagram/STRING.png)

<div class="ebnf">

`   `

<div>

[STRING](#STRING "STRING")   ::= 'fun' \[A-Za-z0-9,\_\]\* '.'\* '-\>'
'.'\* 'end.'

</div>

<div>

           | 'fun\\s' \['A-Za-z0-9\_\]+ ':' \['A-Za-z0-9\_\]+ '/'
\[0-9\]+ '.'

</div>

<div>

           | "'" \[^\\'\]\* "''\*\*"

</div>

</div>

referenced by:

  - [create\_index\_filter](#create_index_filter "create_index_filter")
  - [create\_index\_norm](#create_index_norm "create_index_norm")
  - [data\_type](#data_type "data_type")
  - [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
  - [literal](#literal "literal")

  

## create\_index\_filter: ##

![](diagram/create_index_filter.png)

<div class="ebnf">

`   `

<div>

[create\_index\_filter](#create_index_filter "create_index_filter")

</div>

<div>

         ::= [FILTER\_WITH](#FILTER_WITH "FILTER_WITH")
[STRING](#STRING "STRING")

</div>

</div>

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## create\_opts: ##

![](diagram/create_opts.png)

<div class="ebnf">

`   `

<div>

[create\_opts](#create_opts "create_opts")

</div>

<div>

         ::= [tbl\_scope](#tbl_scope "tbl_scope")
[tbl\_type](#tbl_type "tbl_type")?

</div>

<div>

           | [tbl\_type](#tbl_type "tbl_type")

</div>

</div>

referenced by:

  - [create\_table\_def](#create_table_def "create_table_def")
  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## tbl\_scope: ##

![](diagram/tbl_scope.png)

<div class="ebnf">

`   `

<div>

[tbl\_scope](#tbl_scope "tbl_scope")

</div>

<div>

         ::= 'LOCAL'

</div>

<div>

           | 'CLUSTER'

</div>

<div>

           | 'SCHEMA'

</div>

</div>

referenced by:

  - [create\_opts](#create_opts "create_opts")

  

## tbl\_type: ##

![](diagram/tbl_type.png)

<div class="ebnf">

`   `

<div>

[tbl\_type](#tbl_type "tbl_type") ::= 'SET'

</div>

<div>

           | 'ORDERED\_SET'

</div>

<div>

           | 'BAG'

</div>

<div>

           | [NAME](#NAME "NAME")

</div>

</div>

referenced by:

  - [create\_opts](#create_opts "create_opts")

  

## alter\_user\_def: ##

![](diagram/alter_user_def.png)

<div class="ebnf">

`   `

<div>

[alter\_user\_def](#alter_user_def "alter_user_def")

</div>

<div>

         ::= 'ALTER' 'USER' ( [user\_list](#user_list "user_list")
[proxy\_clause](#proxy_clause "proxy_clause") |
[identifier](#identifier "identifier") (
[spec\_list](#spec_list "spec_list") | [NAME](#NAME "NAME")
[NAME](#NAME "NAME") ) )

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## user\_list: ##

![](diagram/user_list.png)

<div class="ebnf">

`   `

<div>

[user\_list](#user_list "user_list")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( ','
[identifier](#identifier "identifier") )\*

</div>

</div>

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")

  

## proxy\_clause: ##

![](diagram/proxy_clause.png)

<div class="ebnf">

`   `

<div>

[proxy\_clause](#proxy_clause "proxy_clause")

</div>

<div>

         ::= ( 'GRANT' | 'REVOKE' ) 'CONNECT' 'THROUGH' ( 'ENTERPRISE'
'USERS' | [db\_user\_proxy](#db_user_proxy "db_user_proxy") )

</div>

</div>

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")

  

## db\_user\_proxy: ##

![](diagram/db_user_proxy.png)

<div class="ebnf">

`   `

<div>

[db\_user\_proxy](#db_user_proxy "db_user_proxy")

</div>

<div>

         ::= [proxy\_with](#proxy_with "proxy_with")
[proxy\_auth\_req](#proxy_auth_req "proxy_auth_req")?

</div>

<div>

           | [proxy\_auth\_req](#proxy_auth_req "proxy_auth_req")

</div>

</div>

referenced by:

  - [proxy\_clause](#proxy_clause "proxy_clause")

  

## proxy\_with: ##

![](diagram/proxy_with.png)

<div class="ebnf">

`   `

<div>

[proxy\_with](#proxy_with "proxy_with")

</div>

<div>

         ::= 'WITH' ( 'NO' 'ROLES' | 'ROLE' ( 'ALL' 'EXCEPT' )?
[role\_list](#role_list "role_list") )

</div>

</div>

referenced by:

  - [db\_user\_proxy](#db_user_proxy "db_user_proxy")

  

## proxy\_auth\_req: ##

![](diagram/proxy_auth_req.png)

<div class="ebnf">

`   `

<div>

[proxy\_auth\_req](#proxy_auth_req "proxy_auth_req")

</div>

<div>

         ::= 'AUTHENTICATION' 'REQUIRED'

</div>

</div>

referenced by:

  - [db\_user\_proxy](#db_user_proxy "db_user_proxy")

  

## spec\_list: ##

![](diagram/spec_list.png)

<div class="ebnf">

`   `

<div>

[spec\_list](#spec_list "spec_list")

</div>

<div>

         ::= [spec\_item](#spec_item "spec_item")+

</div>

</div>

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")

  

## spec\_item: ##

![](diagram/spec_item.png)

<div class="ebnf">

`   `

<div>

[spec\_item](#spec_item "spec_item")

</div>

<div>

         ::= [identified](#identified "identified")

</div>

<div>

           | [user\_opt](#user_opt "user_opt")

</div>

<div>

           | [user\_role](#user_role "user_role")

</div>

</div>

referenced by:

  - [spec\_list](#spec_list "spec_list")

  

## user\_role: ##

![](diagram/user_role.png)

<div class="ebnf">

`   `

<div>

[user\_role](#user_role "user_role")

</div>

<div>

         ::= 'DEFAULT' 'ROLE' ( 'ALL' ( 'EXCEPT'
[role\_list](#role_list "role_list") )? | [NONE](#NONE "NONE") |
[role\_list](#role_list "role_list") )

</div>

</div>

referenced by:

  - [spec\_item](#spec_item "spec_item")

  

## role\_list: ##

![](diagram/role_list.png)

<div class="ebnf">

`   `

<div>

[role\_list](#role_list "role_list")

</div>

<div>

         ::= [NAME](#NAME "NAME") ( ',' [NAME](#NAME "NAME") )\*

</div>

</div>

referenced by:

  - [proxy\_with](#proxy_with "proxy_with")
  - [user\_role](#user_role "user_role")

  

## identified: ##

![](diagram/identified.png)

<div class="ebnf">

`   `

<div>

[identified](#identified "identified")

</div>

<div>

         ::= [IDENTIFIED](#IDENTIFIED "IDENTIFIED") ( ( 'BY' |
[EXTERNALLY](#EXTERNALLY "EXTERNALLY") 'AS' )
[identifier](#identifier "identifier") | 'GLOBALLY' ( 'AS'
[identifier](#identifier "identifier") )? )

</div>

</div>

referenced by:

  - [create\_user\_def](#create_user_def "create_user_def")
  - [spec\_item](#spec_item "spec_item")

  

## user\_opts\_list: ##

![](diagram/user_opts_list.png)

<div class="ebnf">

`   `

<div>

[user\_opts\_list](#user_opts_list "user_opts_list")

</div>

<div>

         ::= [user\_opt](#user_opt "user_opt")+

</div>

</div>

referenced by:

  - [create\_user\_def](#create_user_def "create_user_def")

  

## user\_opt: ##

![](diagram/user_opt.png)

<div class="ebnf">

`   `

<div>

[user\_opt](#user_opt "user_opt") ::= ( ( 'DEFAULT' | 'TEMPORARY' )
'TABLESPACE' | 'PROFILE' ) [identifier](#identifier "identifier")

</div>

<div>

           | [quota\_list](#quota_list "quota_list")

</div>

</div>

referenced by:

  - [spec\_item](#spec_item "spec_item")
  - [user\_opts\_list](#user_opts_list "user_opts_list")

  

## quota\_list: ##

![](diagram/quota_list.png)

<div class="ebnf">

`   `

<div>

[quota\_list](#quota_list "quota_list")

</div>

<div>

         ::= [quota](#quota "quota")+

</div>

</div>

referenced by:

  - [user\_opt](#user_opt "user_opt")

  

## quota: ##

![](diagram/quota.png)

<div class="ebnf">

`   `

<div>

[quota](#quota "quota")    ::= 'QUOTA' ( 'UNLIMITED' |
[INTNUM](#INTNUM "INTNUM") [identifier](#identifier "identifier")? )
'ON' [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [quota\_list](#quota_list "quota_list")

  

## INTNUM: ##

![](diagram/INTNUM.png)

<div class="ebnf">

`   `

<div>

[INTNUM](#INTNUM "INTNUM")   ::= \[0-9\]+

</div>

</div>

referenced by:

  - [literal](#literal "literal")
  - [quota](#quota "quota")
  - [sgn\_num](#sgn_num "sgn_num")

  

## table\_list: ##

![](diagram/table_list.png)

<div class="ebnf">

`   `

<div>

[table\_list](#table_list "table_list")

</div>

<div>

         ::= [table](#table "table") ( ',' [table](#table "table") )\*

</div>

</div>

referenced by:

  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## exists: ##

![](diagram/exists.png)

<div class="ebnf">

`   `

<div>

[exists](#exists "exists")   ::= 'IF' 'EXISTS'

</div>

</div>

referenced by:

  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## base\_table\_element\_commalist: ##

![](diagram/base_table_element_commalist.png)

<div class="ebnf">

`   `

<div>

[base\_table\_element\_commalist](#base_table_element_commalist "base_table_element_commalist")

</div>

<div>

         ::=
[base\_table\_element](#base_table_element "base_table_element") ( ','
[base\_table\_element](#base_table_element "base_table_element") )\*

</div>

</div>

no references

  

## base\_table\_element: ##

![](diagram/base_table_element.png)

<div class="ebnf">

`   `

<div>

[base\_table\_element](#base_table_element "base_table_element")

</div>

<div>

         ::= [column\_def](#column_def "column_def")

</div>

<div>

           |
[table\_constraint\_def](#table_constraint_def "table_constraint_def")

</div>

</div>

referenced by:

  - [base\_table\_element\_commalist](#base_table_element_commalist "base_table_element_commalist")
  - [create\_table\_def](#create_table_def "create_table_def")

  

## column\_def: ##

![](diagram/column_def.png)

<div class="ebnf">

`   `

<div>

[column\_def](#column_def "column_def")

</div>

<div>

         ::= [column](#column "column")
[data\_type](#data_type "data_type")
[column\_def\_opt](#column_def_opt "column_def_opt")\*

</div>

</div>

referenced by:

  - [base\_table\_element](#base_table_element "base_table_element")

  

## column\_def\_list: ##

![](diagram/column_def_list.png)

<div class="ebnf">

`   `

<div>

[column\_def\_list](#column_def_list "column_def_list")

</div>

<div>

         ::= [column\_def\_opt](#column_def_opt "column_def_opt")+

</div>

</div>

no references

  

## column\_def\_opt: ##

![](diagram/column_def_opt.png)

<div class="ebnf">

`   `

<div>

[column\_def\_opt](#column_def_opt "column_def_opt")

</div>

<div>

         ::= 'NOT' 'NULL' ( 'UNIQUE' | 'PRIMARY' 'KEY' )?

</div>

<div>

           | 'DEFAULT' ( [function\_ref](#function_ref "function_ref") |
[identifier](#identifier "identifier") | [literal](#literal "literal") |
'NULL' | 'USER' )

</div>

<div>

           | 'CHECK' '('
[search\_condition](#search_condition "search_condition") ')'

</div>

<div>

           | 'REFERENCES' [table](#table "table") ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )?

</div>

</div>

referenced by:

  - [column\_def](#column_def "column_def")
  - [column\_def\_list](#column_def_list "column_def_list")

  

## table\_constraint\_def: ##

![](diagram/table_constraint_def.png)

<div class="ebnf">

`   `

<div>

[table\_constraint\_def](#table_constraint_def "table_constraint_def")

</div>

<div>

         ::= ( ( ( 'CONSTRAINT' [identifier](#identifier "identifier")
)? 'UNIQUE' | 'PRIMARY' 'KEY' ) '('
[column\_commalist](#column_commalist "column_commalist") | 'CHECK' '('
[search\_condition](#search_condition "search_condition") ) ')'

</div>

<div>

           | 'FOREIGN' 'KEY' '('
[column\_commalist](#column_commalist "column_commalist") ')'
'REFERENCES' [table](#table "table") ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )?

</div>

</div>

referenced by:

  - [base\_table\_element](#base_table_element "base_table_element")

  

## column\_commalist: ##

![](diagram/column_commalist.png)

<div class="ebnf">

`   `

<div>

[column\_commalist](#column_commalist "column_commalist")

</div>

<div>

         ::= [column](#column "column") ( ',' [column](#column "column")
)\*

</div>

</div>

referenced by:

  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [insert\_statement](#insert_statement "insert_statement")
  - [table\_constraint\_def](#table_constraint_def "table_constraint_def")
  - [view\_def](#view_def "view_def")

  

## view\_def: ##

![](diagram/view_def.png)

<div class="ebnf">

`   `

<div>

[view\_def](#view_def "view_def") ::= 'CREATE' 'VIEW'
[table](#table "table") ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )? 'AS'
[query\_spec](#query_spec "query_spec") ( 'WITH' 'CHECK' 'OPTION' )?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [schema\_element](#schema_element "schema_element")

  

## grant\_def: ##

![](diagram/grant_def.png)

<div class="ebnf">

`   `

<div>

[grant\_def](#grant_def "grant_def")

</div>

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

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [schema\_element](#schema_element "schema_element")

  

## revoke\_def: ##

![](diagram/revoke_def.png)

<div class="ebnf">

`   `

<div>

[revoke\_def](#revoke_def "revoke_def")

</div>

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

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## grantee\_identified\_by: ##

![](diagram/grantee_identified_by.png)

<div class="ebnf">

`   `

<div>

[grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")

</div>

<div>

         ::= [identifier](#identifier "identifier") 'IDENTIFIED' 'BY'
[STRING](#STRING "STRING")

</div>

</div>

referenced by:

  - [grant\_def](#grant_def "grant_def")

  

## grantee\_revokee: ##

![](diagram/grantee_revokee.png)

<div class="ebnf">

`   `

<div>

[grantee\_revokee](#grantee_revokee "grantee_revokee")

</div>

<div>

         ::= [identifier](#identifier "identifier")

</div>

<div>

           | 'PUBLIC'

</div>

</div>

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [grantee\_revokee\_commalist](#grantee_revokee_commalist "grantee_revokee_commalist")
  - [revoke\_def](#revoke_def "revoke_def")

  

## grantee\_revokee\_commalist: ##

![](diagram/grantee_revokee_commalist.png)

<div class="ebnf">

`   `

<div>

[grantee\_revokee\_commalist](#grantee_revokee_commalist "grantee_revokee_commalist")

</div>

<div>

         ::= [grantee\_revokee](#grantee_revokee "grantee_revokee") (
',' [grantee\_revokee](#grantee_revokee "grantee_revokee") )\*

</div>

</div>

no references

  

## object\_privilege: ##

![](diagram/object_privilege.png)

<div class="ebnf">

`   `

<div>

[object\_privilege](#object_privilege "object_privilege")

</div>

<div>

         ::= 'ALL'

</div>

<div>

           | 'ALTER'

</div>

<div>

           | 'DELETE'

</div>

<div>

           | 'EXECUTE'

</div>

<div>

           | 'INDEX'

</div>

<div>

           | 'INSERT'

</div>

<div>

           | 'REFERENCES'

</div>

<div>

           | 'SELECT'

</div>

<div>

           | 'UPDATE'

</div>

</div>

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [object\_privilege\_list](#object_privilege_list "object_privilege_list")
  - [revoke\_def](#revoke_def "revoke_def")

  

## object\_privilege\_list: ##

![](diagram/object_privilege_list.png)

<div class="ebnf">

`   `

<div>

[object\_privilege\_list](#object_privilege_list "object_privilege_list")

</div>

<div>

         ::= [object\_privilege](#object_privilege "object_privilege") (
',' [object\_privilege](#object_privilege "object_privilege") )\*

</div>

</div>

no references

  

## object\_with\_grant\_option: ##

![](diagram/object_with_grant_option.png)

<div class="ebnf">

`   `

<div>

[object\_with\_grant\_option](#object_with_grant_option "object_with_grant_option")

</div>

<div>

         ::= 'WITH' ( 'GRANT' | 'HIERARCHY' ) 'OPTION'

</div>

</div>

no references

  

## object\_with\_revoke\_option: ##

![](diagram/object_with_revoke_option.png)

<div class="ebnf">

`   `

<div>

[object\_with\_revoke\_option](#object_with_revoke_option "object_with_revoke_option")

</div>

<div>

         ::= 'CASCADE' 'CONSTRAINTS'

</div>

<div>

           | 'FORCE'

</div>

</div>

no references

  

## on\_obj\_clause: ##

![](diagram/on_obj_clause.png)

<div class="ebnf">

`   `

<div>

[on\_obj\_clause](#on_obj_clause "on_obj_clause")

</div>

<div>

         ::= 'ON' ( [table](#table "table") | 'DIRECTORY'
[identifier](#identifier "identifier") )

</div>

</div>

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [revoke\_def](#revoke_def "revoke_def")

  

## system\_privilege: ##

![](diagram/system_privilege.png)

<div class="ebnf">

`   `

<div>

[system\_privilege](#system_privilege "system_privilege")

</div>

<div>

         ::= 'ADMIN'

</div>

<div>

           | 'ALL'

</div>

<div>

           | ( 'ALTER' | 'CREATE' | 'DROP' ) 'ANY' ( 'INDEX' |
'MATERIALIZED'? 'VIEW' | 'TABLE' )

</div>

<div>

           | 'CREATE' ( 'MATERIALIZED'? 'VIEW' | 'TABLE' )

</div>

<div>

           | ( 'DELETE' | 'INSERT' | 'SELECT' | 'UPDATE' ) 'ANY' 'TABLE'

</div>

<div>

           | [NAME](#NAME "NAME")

</div>

</div>

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [revoke\_def](#revoke_def "revoke_def")
  - [system\_privilege\_list](#system_privilege_list "system_privilege_list")

  

## system\_privilege\_list: ##

![](diagram/system_privilege_list.png)

<div class="ebnf">

`   `

<div>

[system\_privilege\_list](#system_privilege_list "system_privilege_list")

</div>

<div>

         ::= [system\_privilege](#system_privilege "system_privilege") (
',' [system\_privilege](#system_privilege "system_privilege") )\*

</div>

</div>

no references

  

## system\_with\_grant\_option: ##

![](diagram/system_with_grant_option.png)

<div class="ebnf">

`   `

<div>

[system\_with\_grant\_option](#system_with_grant_option "system_with_grant_option")

</div>

<div>

         ::= 'WITH' ( 'ADMIN' | 'DELEGATE' ) 'OPTION'

</div>

</div>

no references

  

## cursor\_def: ##

![](diagram/cursor_def.png)

<div class="ebnf">

`   `

<div>

[cursor\_def](#cursor_def "cursor_def")

</div>

<div>

         ::= 'CURSOR' [cursor](#cursor "cursor") 'IS'
[query\_exp](#query_exp "query_exp")

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## order\_by\_clause: ##

![](diagram/order_by_clause.png)

<div class="ebnf">

`   `

<div>

[order\_by\_clause](#order_by_clause "order_by_clause")

</div>

<div>

         ::= 'ORDER' 'BY'
[ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

</div>

</div>

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## ordering\_spec\_commalist: ##

![](diagram/ordering_spec_commalist.png)

<div class="ebnf">

`   `

<div>

[ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

</div>

<div>

         ::= [ordering\_spec](#ordering_spec "ordering_spec") ','
[ordering\_spec](#ordering_spec "ordering_spec")

</div>

</div>

referenced by:

  - [order\_by\_clause](#order_by_clause "order_by_clause")

  

## ordering\_spec: ##

![](diagram/ordering_spec.png)

<div class="ebnf">

`   `

<div>

[ordering\_spec](#ordering_spec "ordering_spec")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp")
[asc\_desc](#asc_desc "asc_desc")?

</div>

</div>

referenced by:

  - [ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

  

## asc\_desc: ##

![](diagram/asc_desc.png)

<div class="ebnf">

`   `

<div>

[asc\_desc](#asc_desc "asc_desc") ::= 'ASC'

</div>

<div>

           | 'DESC'

</div>

</div>

referenced by:

  - [ordering\_spec](#ordering_spec "ordering_spec")

  

## manipulative\_statement: ##

![](diagram/manipulative_statement.png)

<div class="ebnf">

`   `

<div>

[manipulative\_statement](#manipulative_statement "manipulative_statement")

</div>

<div>

         ::= [alter\_user\_def](#alter_user_def "alter_user_def")

</div>

<div>

           | [create\_index\_def](#create_index_def "create_index_def")

</div>

<div>

           | [create\_role\_def](#create_role_def "create_role_def")

</div>

<div>

           | [create\_table\_def](#create_table_def "create_table_def")

</div>

<div>

           | [create\_user\_def](#create_user_def "create_user_def")

</div>

<div>

           |
[delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")

</div>

<div>

           |
[delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")

</div>

<div>

           | [drop\_context\_def](#drop_context_def "drop_context_def")

</div>

<div>

           |
[drop\_database\_def](#drop_database_def "drop_database_def")

</div>

<div>

           |
[drop\_database\_link\_def](#drop_database_link_def "drop_database_link_def")

</div>

<div>

           |
[drop\_directory\_def](#drop_directory_def "drop_directory_def")

</div>

<div>

           |
[drop\_function\_def](#drop_function_def "drop_function_def")

</div>

<div>

           | [drop\_index\_def](#drop_index_def "drop_index_def")

</div>

<div>

           |
[drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

</div>

<div>

           | [drop\_package\_def](#drop_package_def "drop_package_def")

</div>

<div>

           |
[drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

</div>

<div>

           | [drop\_profile\_def](#drop_profile_def "drop_profile_def")

</div>

<div>

           | [drop\_role\_def](#drop_role_def "drop_role_def")

</div>

<div>

           |
[drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

</div>

<div>

           | [drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

</div>

<div>

           | [drop\_table\_def](#drop_table_def "drop_table_def")

</div>

<div>

           |
[drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

</div>

<div>

           | [drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

</div>

<div>

           | [drop\_type\_def](#drop_type_def "drop_type_def")

</div>

<div>

           |
[drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")

</div>

<div>

           | [drop\_user\_def](#drop_user_def "drop_user_def")

</div>

<div>

           | [drop\_view\_def](#drop_view_def "drop_view_def")

</div>

<div>

           | [grant\_def](#grant_def "grant_def")

</div>

<div>

           | [insert\_statement](#insert_statement "insert_statement")

</div>

<div>

           | [revoke\_def](#revoke_def "revoke_def")

</div>

<div>

           | [select\_statement](#select_statement "select_statement")

</div>

<div>

           | [truncate\_table](#truncate_table "truncate_table")

</div>

<div>

           |
[update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</div>

<div>

           |
[update\_statement\_searched](#update_statement_searched "update_statement_searched")

</div>

<div>

           | [view\_def](#view_def "view_def")

</div>

</div>

referenced by:

  - [sql](#sql "sql")

  

## close\_statement: ##

![](diagram/close_statement.png)

<div class="ebnf">

`   `

<div>

[close\_statement](#close_statement "close_statement")

</div>

<div>

         ::= 'CLOSE' [cursor](#cursor "cursor")

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## commit\_statement: ##

![](diagram/commit_statement.png)

<div class="ebnf">

`   `

<div>

[commit\_statement](#commit_statement "commit_statement")

</div>

<div>

         ::= 'COMMIT' 'WORK'?

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## delete\_statement\_positioned: ##

![](diagram/delete_statement_positioned.png)

<div class="ebnf">

`   `

<div>

[delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")

</div>

<div>

         ::= 'DELETE' 'FROM'
[table\_dblink](#table_dblink "table_dblink") 'WHERE' 'CURRENT' 'OF'
[cursor](#cursor "cursor") [returning](#returning "returning")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## delete\_statement\_searched: ##

![](diagram/delete_statement_searched.png)

<div class="ebnf">

`   `

<div>

[delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")

</div>

<div>

         ::= 'DELETE' 'FROM'
[table\_dblink](#table_dblink "table_dblink")
[where\_clause](#where_clause "where_clause")?
[returning](#returning "returning")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## drop\_context\_def: ##

![](diagram/drop_context_def.png)

<div class="ebnf">

`   `

<div>

[drop\_context\_def](#drop_context_def "drop_context_def")

</div>

<div>

         ::= 'DROP' 'CONTEXT' [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_database\_def: ##

![](diagram/drop_database_def.png)

<div class="ebnf">

`   `

<div>

[drop\_database\_def](#drop_database_def "drop_database_def")

</div>

<div>

         ::= 'DROP' 'DATABASE'

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_database\_link\_def: ##

![](diagram/drop_database_link_def.png)

<div class="ebnf">

`   `

<div>

[drop\_database\_link\_def](#drop_database_link_def "drop_database_link_def")

</div>

<div>

         ::= 'DROP' 'PUBLIC'? 'DATABASE' 'LINK' 'DBLINK'

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_directory\_def: ##

![](diagram/drop_directory_def.png)

<div class="ebnf">

`   `

<div>

[drop\_directory\_def](#drop_directory_def "drop_directory_def")

</div>

<div>

         ::= 'DROP' 'DIRECTORY' [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_function\_def: ##

![](diagram/drop_function_def.png)

<div class="ebnf">

`   `

<div>

[drop\_function\_def](#drop_function_def "drop_function_def")

</div>

<div>

         ::= 'DROP' 'FUNCTION'
[function\_name](#function_name "function_name")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## function\_name: ##

![](diagram/function_name.png)

<div class="ebnf">

`   `

<div>

[function\_name](#function_name "function_name")

</div>

<div>

         ::= ( [identifier](#identifier "identifier") '.' )?
[NAME](#NAME "NAME")

</div>

</div>

referenced by:

  - [drop\_function\_def](#drop_function_def "drop_function_def")

  

## drop\_index\_def: ##

![](diagram/drop_index_def.png)

<div class="ebnf">

`   `

<div>

[drop\_index\_def](#drop_index_def "drop_index_def")

</div>

<div>

         ::= 'DROP' 'INDEX' ( [index\_name](#index_name "index_name") (
'FROM' [table](#table "table") )? | 'FROM' [table](#table "table") )
[drop\_index\_extensions](#drop_index_extensions "drop_index_extensions")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_index\_extensions: ##

![](diagram/drop_index_extensions.png)

<div class="ebnf">

`   `

<div>

[drop\_index\_extensions](#drop_index_extensions "drop_index_extensions")

</div>

<div>

         ::= ( 'DEFERRED' | 'IMMEDIATE' ) 'INVALIDATION'

</div>

<div>

           | 'FORCE' ( ( 'DEFERRED' | 'IMMEDIATE' ) 'INVALIDATION' )?

</div>

<div>

           | 'ONLINE' ( 'FORCE'? ( 'DEFERRED' | 'IMMEDIATE' )
'INVALIDATION' )?

</div>

</div>

referenced by:

  - [drop\_index\_def](#drop_index_def "drop_index_def")

  

## drop\_materialized\_view\_def: ##

![](diagram/drop_materialized_view_def.png)

<div class="ebnf">

`   `

<div>

[drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

</div>

<div>

         ::= 'DROP' 'MATERIALIZED' 'VIEW'
[materialized\_view\_name](#materialized_view_name "materialized_view_name")
( 'PRESERVE' 'TABLE' )?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## materialized\_view\_name: ##

![](diagram/materialized_view_name.png)

<div class="ebnf">

`   `

<div>

[materialized\_view\_name](#materialized_view_name "materialized_view_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

  

## drop\_package\_def: ##

![](diagram/drop_package_def.png)

<div class="ebnf">

`   `

<div>

[drop\_package\_def](#drop_package_def "drop_package_def")

</div>

<div>

         ::= 'DROP' 'PACKAGE' 'BODY'?
[package\_name](#package_name "package_name")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## package\_name: ##

![](diagram/package_name.png)

<div class="ebnf">

`   `

<div>

[package\_name](#package_name "package_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_package\_def](#drop_package_def "drop_package_def")

  

## drop\_procedure\_def: ##

![](diagram/drop_procedure_def.png)

<div class="ebnf">

`   `

<div>

[drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

</div>

<div>

         ::= 'DROP' 'PROCEDURE'
[procedure\_name](#procedure_name "procedure_name")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## procedure\_name: ##

![](diagram/procedure_name.png)

<div class="ebnf">

`   `

<div>

[procedure\_name](#procedure_name "procedure_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

  

## drop\_profile\_def: ##

![](diagram/drop_profile_def.png)

<div class="ebnf">

`   `

<div>

[drop\_profile\_def](#drop_profile_def "drop_profile_def")

</div>

<div>

         ::= 'DROP' 'PROFILE' [identifier](#identifier "identifier")
'CASCADE'?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_role\_def: ##

![](diagram/drop_role_def.png)

<div class="ebnf">

`   `

<div>

[drop\_role\_def](#drop_role_def "drop_role_def")

</div>

<div>

         ::= 'DROP' 'ROLE' [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_sequence\_def: ##

![](diagram/drop_sequence_def.png)

<div class="ebnf">

`   `

<div>

[drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

</div>

<div>

         ::= 'DROP' 'SEQUENCE'
[sequence\_name](#sequence_name "sequence_name")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## sequence\_name: ##

![](diagram/sequence_name.png)

<div class="ebnf">

`   `

<div>

[sequence\_name](#sequence_name "sequence_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

  

## drop\_synonym\_def: ##

![](diagram/drop_synonym_def.png)

<div class="ebnf">

`   `

<div>

[drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

</div>

<div>

         ::= 'DROP' 'PUBLIC'? 'SYNONYM'
[synonym\_name](#synonym_name "synonym_name") 'FORCE'?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## synonym\_name: ##

![](diagram/synonym_name.png)

<div class="ebnf">

`   `

<div>

[synonym\_name](#synonym_name "synonym_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

  

## drop\_table\_def: ##

![](diagram/drop_table_def.png)

<div class="ebnf">

`   `

<div>

[drop\_table\_def](#drop_table_def "drop_table_def")

</div>

<div>

         ::= 'DROP' [create\_opts](#create_opts "create_opts")? 'TABLE'
[exists](#exists "exists")? [table\_list](#table_list "table_list")
[drop\_table\_extensions](#drop_table_extensions "drop_table_extensions")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_table\_extensions: ##

![](diagram/drop_table_extensions.png)

<div class="ebnf">

`   `

<div>

[drop\_table\_extensions](#drop_table_extensions "drop_table_extensions")

</div>

<div>

         ::= 'CASCADE' 'CONSTRAINTS' 'PURGE'?

</div>

<div>

           | 'PURGE'

</div>

</div>

referenced by:

  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## drop\_tablespace\_def: ##

![](diagram/drop_tablespace_def.png)

<div class="ebnf">

`   `

<div>

[drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

</div>

<div>

         ::= 'DROP' 'TABLESPACE' [identifier](#identifier "identifier")
[drop\_tablespace\_extensions](#drop_tablespace_extensions "drop_tablespace_extensions")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_tablespace\_extensions: ##

![](diagram/drop_tablespace_extensions.png)

<div class="ebnf">

`   `

<div>

[drop\_tablespace\_extensions](#drop_tablespace_extensions "drop_tablespace_extensions")

</div>

<div>

         ::= ( ( 'DROP' | 'KEEP' ) 'QUOTA' )? 'INCLUDING' 'CONTENTS' ( (
'AND' | 'KEEP' ) 'DATAFILES' )? ( 'CASCADE' 'CONSTRAINTS' )?

</div>

</div>

referenced by:

  - [drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

  

## drop\_trigger\_def: ##

![](diagram/drop_trigger_def.png)

<div class="ebnf">

`   `

<div>

[drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

</div>

<div>

         ::= 'DROP' 'TRIGGER'
[trigger\_name](#trigger_name "trigger_name")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## trigger\_name: ##

![](diagram/trigger_name.png)

<div class="ebnf">

`   `

<div>

[trigger\_name](#trigger_name "trigger_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

  

## drop\_type\_def: ##

![](diagram/drop_type_def.png)

<div class="ebnf">

`   `

<div>

[drop\_type\_def](#drop_type_def "drop_type_def")

</div>

<div>

         ::= 'DROP' 'TYPE' [type\_name](#type_name "type_name") (
'FORCE' | 'VALIDATE' )?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## type\_name: ##

![](diagram/type_name.png)

<div class="ebnf">

`   `

<div>

[type\_name](#type_name "type_name")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )?

</div>

</div>

referenced by:

  - [drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")
  - [drop\_type\_def](#drop_type_def "drop_type_def")

  

## drop\_type\_body\_def: ##

![](diagram/drop_type_body_def.png)

<div class="ebnf">

`   `

<div>

[drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")

</div>

<div>

         ::= 'DROP' 'TYPE' 'BODY' [type\_name](#type_name "type_name")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_user\_def: ##

![](diagram/drop_user_def.png)

<div class="ebnf">

`   `

<div>

[drop\_user\_def](#drop_user_def "drop_user_def")

</div>

<div>

         ::= 'DROP' 'USER' [identifier](#identifier "identifier")
'CASCADE'?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_view\_def: ##

![](diagram/drop_view_def.png)

<div class="ebnf">

`   `

<div>

[drop\_view\_def](#drop_view_def "drop_view_def")

</div>

<div>

         ::= 'DROP' 'VIEW' [table](#table "table") ( 'CASCADE'
'CONSTRAINTS' )?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## fetch\_statement: ##

![](diagram/fetch_statement.png)

<div class="ebnf">

`   `

<div>

[fetch\_statement](#fetch_statement "fetch_statement")

</div>

<div>

         ::= 'FETCH' [cursor](#cursor "cursor") 'INTO'
[target\_commalist](#target_commalist "target_commalist")

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## insert\_statement: ##

![](diagram/insert_statement.png)

<div class="ebnf">

`   `

<div>

[insert\_statement](#insert_statement "insert_statement")

</div>

<div>

         ::= 'INSERT' 'INTO'
[table\_dblink](#table_dblink "table_dblink") ( ( '('
[column\_commalist](#column_commalist "column_commalist") ')' )?
[values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")
)? [returning](#returning "returning")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## values\_or\_query\_spec: ##

![](diagram/values_or_query_spec.png)

<div class="ebnf">

`   `

<div>

[values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")

</div>

<div>

         ::= ( 'VALUES' '('
[insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")
| '(' [query\_spec](#query_spec "query_spec") ) ')'

</div>

<div>

           | [query\_spec](#query_spec "query_spec")

</div>

</div>

referenced by:

  - [insert\_statement](#insert_statement "insert_statement")

  

## insert\_atom\_commalist: ##

![](diagram/insert_atom_commalist.png)

<div class="ebnf">

`   `

<div>

[insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")

</div>

<div>

         ::= [insert\_atom](#insert_atom "insert_atom") ( ','
[insert\_atom](#insert_atom "insert_atom") )\*

</div>

</div>

referenced by:

  - [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")

  

## insert\_atom: ##

![](diagram/insert_atom.png)

<div class="ebnf">

`   `

<div>

[insert\_atom](#insert_atom "insert_atom")

</div>

<div>

         ::=
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

</div>

referenced by:

  - [insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")

  

## open\_statement: ##

![](diagram/open_statement.png)

<div class="ebnf">

`   `

<div>

[open\_statement](#open_statement "open_statement")

</div>

<div>

         ::= 'OPEN' [cursor](#cursor "cursor")

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## rollback\_statement: ##

![](diagram/rollback_statement.png)

<div class="ebnf">

`   `

<div>

[rollback\_statement](#rollback_statement "rollback_statement")

</div>

<div>

         ::= 'ROLLBACK' 'WORK'?

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## select\_statement: ##

![](diagram/select_statement.png)

<div class="ebnf">

`   `

<div>

[select\_statement](#select_statement "select_statement")

</div>

<div>

         ::= [query\_exp](#query_exp "query_exp")

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## hint: ##

![](diagram/hint.png)

<div class="ebnf">

`   `

<div>

[hint](#hint "hint")     ::= [HINT](#HINT "HINT")

</div>

</div>

referenced by:

  - [query\_spec](#query_spec "query_spec")

  

## HINT: ##

![](diagram/HINT.png)

<div class="ebnf">

`   `

<div>

[HINT](#HINT "HINT")     ::= '/\*' \[^\\\*/\]\* '\*/'

</div>

</div>

referenced by:

  - [hint](#hint "hint")

  

## all\_distinct: ##

![](diagram/all_distinct.png)

<div class="ebnf">

`   `

<div>

[all\_distinct](#all_distinct "all_distinct")

</div>

<div>

         ::= 'ALL'

</div>

<div>

           | 'DISTINCT'

</div>

</div>

no references

  

## truncate\_table: ##

![](diagram/truncate_table.png)

<div class="ebnf">

`   `

<div>

[truncate\_table](#truncate_table "truncate_table")

</div>

<div>

         ::= 'TRUNCATE' 'TABLE' [table](#table "table")
[materialized](#materialized "materialized")?
[storage](#storage "storage")? 'CASCADE'?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## materialized: ##

![](diagram/materialized.png)

<div class="ebnf">

`   `

<div>

[materialized](#materialized "materialized")

</div>

<div>

         ::= ( 'PRESERVE' | 'PURGE' ) 'MATERIALIZED' 'VIEW' 'LOG'

</div>

</div>

referenced by:

  - [truncate\_table](#truncate_table "truncate_table")

  

## storage: ##

![](diagram/storage.png)

<div class="ebnf">

`   `

<div>

[storage](#storage "storage")  ::= ( 'DROP' 'ALL'? | 'REUSE' ) 'STORAGE'

</div>

</div>

referenced by:

  - [truncate\_table](#truncate_table "truncate_table")

  

## update\_statement\_positioned: ##

![](diagram/update_statement_positioned.png)

<div class="ebnf">

`   `

<div>

[update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</div>

<div>

         ::= 'UPDATE' [table\_dblink](#table_dblink "table_dblink")
'SET'
[assignment\_commalist](#assignment_commalist "assignment_commalist")
'WHERE' 'CURRENT' 'OF' [cursor](#cursor "cursor")
[returning](#returning "returning")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## assignment\_commalist: ##

![](diagram/assignment_commalist.png)

<div class="ebnf">

`   `

<div>

[assignment\_commalist](#assignment_commalist "assignment_commalist")

</div>

<div>

         ::= [assignment](#assignment "assignment") ( ','
[assignment](#assignment "assignment") )\*

</div>

</div>

referenced by:

  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## assignment: ##

![](diagram/assignment.png)

<div class="ebnf">

`   `

<div>

[assignment](#assignment "assignment")

</div>

<div>

         ::= [column](#column "column") '='
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

</div>

referenced by:

  - [assignment\_commalist](#assignment_commalist "assignment_commalist")

  

## update\_statement\_searched: ##

![](diagram/update_statement_searched.png)

<div class="ebnf">

`   `

<div>

[update\_statement\_searched](#update_statement_searched "update_statement_searched")

</div>

<div>

         ::= 'UPDATE' [table\_dblink](#table_dblink "table_dblink")
'SET'
[assignment\_commalist](#assignment_commalist "assignment_commalist")
[where\_clause](#where_clause "where_clause")?
[returning](#returning "returning")?

</div>

</div>

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## target\_commalist: ##

![](diagram/target_commalist.png)

<div class="ebnf">

`   `

<div>

[target\_commalist](#target_commalist "target_commalist")

</div>

<div>

         ::= [target](#target "target") ( ',' [target](#target "target")
)\*

</div>

</div>

referenced by:

  - [fetch\_statement](#fetch_statement "fetch_statement")
  - [into](#into "into")

  

## target: ##

![](diagram/target.png)

<div class="ebnf">

`   `

<div>

[target](#target "target")   ::= [identifier](#identifier "identifier")

</div>

<div>

           | [parameter\_ref](#parameter_ref "parameter_ref")

</div>

</div>

referenced by:

  - [target\_commalist](#target_commalist "target_commalist")

  

## query\_exp: ##

![](diagram/query_exp.png)

<div class="ebnf">

`   `

<div>

[query\_exp](#query_exp "query_exp")

</div>

<div>

         ::= [query\_term](#query_term "query_term") ( ( 'UNION' 'ALL'?
| 'INTERSECT' | 'MINUS' ) [query\_term](#query_term "query_term") )\*

</div>

</div>

referenced by:

  - [cursor\_def](#cursor_def "cursor_def")
  - [query\_term](#query_term "query_term")
  - [select\_statement](#select_statement "select_statement")
  - [subquery](#subquery "subquery")

  

## returning: ##

![](diagram/returning.png)

<div class="ebnf">

`   `

<div>

[returning](#returning "returning")

</div>

<div>

         ::= ( 'RETURNING' | 'RETURN' )
[selection](#selection "selection") 'INTO'
[selection](#selection "selection")

</div>

</div>

referenced by:

  - [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
  - [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
  - [insert\_statement](#insert_statement "insert_statement")
  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## query\_term: ##

![](diagram/query_term.png)

<div class="ebnf">

`   `

<div>

[query\_term](#query_term "query_term")

</div>

<div>

         ::= [query\_spec](#query_spec "query_spec")

</div>

<div>

           | '(' [query\_exp](#query_exp "query_exp") ')'
[JSON](#JSON "JSON")?

</div>

</div>

referenced by:

  - [join\_ref](#join_ref "join_ref")
  - [query\_exp](#query_exp "query_exp")
  - [table\_ref](#table_ref "table_ref")

  

## query\_spec: ##

![](diagram/query_spec.png)

<div class="ebnf">

`   `

<div>

[query\_spec](#query_spec "query_spec")

</div>

<div>

         ::= 'SELECT' [hint](#hint "hint")? ( 'ALL' | 'DISTINCT' )?
[selection](#selection "selection") [into](#into "into")?
[table\_exp](#table_exp "table_exp")

</div>

</div>

referenced by:

  - [query\_term](#query_term "query_term")
  - [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")
  - [view\_def](#view_def "view_def")

  

## into: ##

![](diagram/into.png)

<div class="ebnf">

`   `

<div>

[into](#into "into")     ::= 'INTO'
[target\_commalist](#target_commalist "target_commalist")

</div>

</div>

referenced by:

  - [query\_spec](#query_spec "query_spec")

  

## selection: ##

![](diagram/selection.png)

<div class="ebnf">

`   `

<div>

[selection](#selection "selection")

</div>

<div>

         ::=
[select\_field\_commalist](#select_field_commalist "select_field_commalist")

</div>

</div>

referenced by:

  - [query\_spec](#query_spec "query_spec")
  - [returning](#returning "returning")

  

## select\_field: ##

![](diagram/select_field.png)

<div class="ebnf">

`   `

<div>

[select\_field](#select_field "select_field")

</div>

<div>

         ::= [case\_when\_exp](#case_when_exp "case_when_exp") ( 'AS'?
[NAME](#NAME "NAME") )?

</div>

<div>

           |
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

<div>

           | '\*'

</div>

</div>

referenced by:

  - [select\_field\_commalist](#select_field_commalist "select_field_commalist")

  

## select\_field\_commalist: ##

![](diagram/select_field_commalist.png)

<div class="ebnf">

`   `

<div>

[select\_field\_commalist](#select_field_commalist "select_field_commalist")

</div>

<div>

         ::= [select\_field](#select_field "select_field") ( ','
[select\_field](#select_field "select_field") )\*

</div>

</div>

referenced by:

  - [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
  - [selection](#selection "selection")

  

## case\_when\_opt\_as\_exp: ##

![](diagram/case_when_opt_as_exp.png)

<div class="ebnf">

`   `

<div>

[case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")

</div>

<div>

         ::= [case\_when\_exp](#case_when_exp "case_when_exp") ( 'AS'?
[NAME](#NAME "NAME") )?

</div>

</div>

no references

  

## case\_when\_exp: ##

![](diagram/case_when_exp.png)

<div class="ebnf">

`   `

<div>

[case\_when\_exp](#case_when_exp "case_when_exp")

</div>

<div>

         ::= '(' [case\_when\_exp](#case_when_exp "case_when_exp") ')'

</div>

<div>

           | 'CASE'
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")?
[case\_when\_then\_list](#case_when_then_list "case_when_then_list")
[else](#else "else")? 'END'

</div>

</div>

referenced by:

  - [case\_when\_exp](#case_when_exp "case_when_exp")
  - [case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")
  - [fun\_arg](#fun_arg "fun_arg")
  - [select\_field](#select_field "select_field")

  

## case\_when\_then\_list: ##

![](diagram/case_when_then_list.png)

<div class="ebnf">

`   `

<div>

[case\_when\_then\_list](#case_when_then_list "case_when_then_list")

</div>

<div>

         ::= [case\_when\_then](#case_when_then "case_when_then")+

</div>

</div>

referenced by:

  - [case\_when\_exp](#case_when_exp "case_when_exp")

  

## case\_when\_then: ##

![](diagram/case_when_then.png)

<div class="ebnf">

`   `

<div>

[case\_when\_then](#case_when_then "case_when_then")

</div>

<div>

         ::= 'WHEN'
[search\_condition](#search_condition "search_condition") 'THEN'
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

</div>

referenced by:

  - [case\_when\_then\_list](#case_when_then_list "case_when_then_list")

  

## else: ##

![](diagram/else.png)

<div class="ebnf">

`   `

<div>

[else](#else "else")     ::= 'ELSE'
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

</div>

referenced by:

  - [case\_when\_exp](#case_when_exp "case_when_exp")

  

## table\_exp: ##

![](diagram/table_exp.png)

<div class="ebnf">

`   `

<div>

[table\_exp](#table_exp "table_exp")

</div>

<div>

         ::= [from\_clause](#from_clause "from_clause")
[where\_clause](#where_clause "where_clause")?
[hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")?
[group\_by\_clause](#group_by_clause "group_by_clause")?
[having\_clause](#having_clause "having_clause")?
[order\_by\_clause](#order_by_clause "order_by_clause")?

</div>

</div>

referenced by:

  - [query\_spec](#query_spec "query_spec")

  

## from\_clause: ##

![](diagram/from_clause.png)

<div class="ebnf">

`   `

<div>

[from\_clause](#from_clause "from_clause")

</div>

<div>

         ::= 'FROM'
[from\_column\_commalist](#from_column_commalist "from_column_commalist")

</div>

</div>

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## from\_column: ##

![](diagram/from_column.png)

<div class="ebnf">

`   `

<div>

[from\_column](#from_column "from_column")

</div>

<div>

         ::= [table\_ref](#table_ref "table_ref")

</div>

<div>

           | '(' [join\_clause](#join_clause "join_clause") ')'

</div>

<div>

           | [join\_clause](#join_clause "join_clause")

</div>

</div>

referenced by:

  - [from\_column\_commalist](#from_column_commalist "from_column_commalist")

  

## from\_column\_commalist: ##

![](diagram/from_column_commalist.png)

<div class="ebnf">

`   `

<div>

[from\_column\_commalist](#from_column_commalist "from_column_commalist")

</div>

<div>

         ::= [from\_column](#from_column "from_column") ( ','
[from\_column](#from_column "from_column") )\*

</div>

</div>

referenced by:

  - [from\_clause](#from_clause "from_clause")

  

## join\_clause: ##

![](diagram/join_clause.png)

<div class="ebnf">

`   `

<div>

[join\_clause](#join_clause "join_clause")

</div>

<div>

         ::= [table\_ref](#table_ref "table_ref")
[join\_list](#join_list "join_list")

</div>

</div>

referenced by:

  - [from\_column](#from_column "from_column")

  

## join: ##

![](diagram/join.png)

<div class="ebnf">

`   `

<div>

[join](#join "join")     ::=
[inner\_cross\_join](#inner_cross_join "inner_cross_join")

</div>

<div>

           | [outer\_join](#outer_join "outer_join")

</div>

</div>

referenced by:

  - [join\_list](#join_list "join_list")

  

## join\_list: ##

![](diagram/join_list.png)

<div class="ebnf">

`   `

<div>

[join\_list](#join_list "join_list")

</div>

<div>

         ::= [join](#join "join")+

</div>

</div>

referenced by:

  - [join\_clause](#join_clause "join_clause")

  

## inner\_cross\_join: ##

![](diagram/inner_cross_join.png)

<div class="ebnf">

`   `

<div>

[inner\_cross\_join](#inner_cross_join "inner_cross_join")

</div>

<div>

         ::= 'INNER'? 'JOIN' [join\_ref](#join_ref "join_ref")
[join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")

</div>

<div>

           | ( 'CROSS' | 'NATURAL' 'INNER'? ) 'JOIN'
[join\_ref](#join_ref "join_ref")

</div>

</div>

referenced by:

  - [join](#join "join")

  

## join\_on\_or\_using\_clause: ##

![](diagram/join_on_or_using_clause.png)

<div class="ebnf">

`   `

<div>

[join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")

</div>

<div>

         ::= 'ON'
[search\_condition](#search_condition "search_condition")

</div>

<div>

           | 'USING' '('
[select\_field\_commalist](#select_field_commalist "select_field_commalist")
')'

</div>

</div>

referenced by:

  - [inner\_cross\_join](#inner_cross_join "inner_cross_join")
  - [outer\_join](#outer_join "outer_join")

  

## outer\_join: ##

![](diagram/outer_join.png)

<div class="ebnf">

`   `

<div>

[outer\_join](#outer_join "outer_join")

</div>

<div>

         ::=
[query\_partition\_clause](#query_partition_clause "query_partition_clause")?
'NATURAL'? [outer\_join\_type](#outer_join_type "outer_join_type")
'JOIN' [join\_ref](#join_ref "join_ref")
[query\_partition\_clause](#query_partition_clause "query_partition_clause")?
[join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")?

</div>

</div>

referenced by:

  - [join](#join "join")

  

## query\_partition\_clause: ##

![](diagram/query_partition_clause.png)

<div class="ebnf">

`   `

<div>

[query\_partition\_clause](#query_partition_clause "query_partition_clause")

</div>

<div>

         ::= 'PARTITION' 'BY' ( '('
[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
')' |
[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist") )

</div>

</div>

referenced by:

  - [outer\_join](#outer_join "outer_join")

  

## outer\_join\_type: ##

![](diagram/outer_join_type.png)

<div class="ebnf">

`   `

<div>

[outer\_join\_type](#outer_join_type "outer_join_type")

</div>

<div>

         ::= ( 'FULL' | 'LEFT' | 'RIGHT' ) 'OUTER'?

</div>

</div>

referenced by:

  - [outer\_join](#outer_join "outer_join")

  

## table\_ref: ##

![](diagram/table_ref.png)

<div class="ebnf">

`   `

<div>

[table\_ref](#table_ref "table_ref")

</div>

<div>

         ::= [table\_dblink](#table_dblink "table_dblink")

</div>

<div>

           | [query\_term](#query_term "query_term")
[NAME](#NAME "NAME")?

</div>

</div>

referenced by:

  - [from\_column](#from_column "from_column")
  - [join\_clause](#join_clause "join_clause")

  

## join\_ref: ##

![](diagram/join_ref.png)

<div class="ebnf">

`   `

<div>

[join\_ref](#join_ref "join_ref") ::=
[table\_dblink](#table_dblink "table_dblink")

</div>

<div>

           | [query\_term](#query_term "query_term")
[NAME](#NAME "NAME")?

</div>

</div>

referenced by:

  - [inner\_cross\_join](#inner_cross_join "inner_cross_join")
  - [outer\_join](#outer_join "outer_join")

  

## hierarchical\_query\_clause: ##

![](diagram/hierarchical_query_clause.png)

<div class="ebnf">

`   `

<div>

[hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")

</div>

<div>

         ::= ( 'START' 'WITH'
[search\_condition](#search_condition "search_condition") 'CONNECT' 'BY'
'NOCYCLE'? | 'CONNECT' 'BY' 'NOCYCLE'?
[search\_condition](#search_condition "search_condition") 'START' 'WITH'
) [search\_condition](#search_condition "search_condition")

</div>

</div>

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## where\_clause: ##

![](diagram/where_clause.png)

<div class="ebnf">

`   `

<div>

[where\_clause](#where_clause "where_clause")

</div>

<div>

         ::= 'WHERE'
[search\_condition](#search_condition "search_condition")

</div>

</div>

referenced by:

  - [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
  - [table\_exp](#table_exp "table_exp")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## group\_by\_clause: ##

![](diagram/group_by_clause.png)

<div class="ebnf">

`   `

<div>

[group\_by\_clause](#group_by_clause "group_by_clause")

</div>

<div>

         ::= 'GROUP' 'BY'
[column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")

</div>

</div>

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## column\_ref\_commalist: ##

![](diagram/column_ref_commalist.png)

<div class="ebnf">

`   `

<div>

[column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")

</div>

<div>

         ::= ( [column\_ref](#column_ref "column_ref") |
[function\_ref](#function_ref "function_ref") ) ( ',' (
[column\_ref](#column_ref "column_ref") |
[function\_ref](#function_ref "function_ref") ) )\*

</div>

</div>

referenced by:

  - [group\_by\_clause](#group_by_clause "group_by_clause")

  

## having\_clause: ##

![](diagram/having_clause.png)

<div class="ebnf">

`   `

<div>

[having\_clause](#having_clause "having_clause")

</div>

<div>

         ::= 'HAVING'
[search\_condition](#search_condition "search_condition")

</div>

</div>

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## search\_condition: ##

![](diagram/search_condition.png)

<div class="ebnf">

`   `

<div>

[search\_condition](#search_condition "search_condition")

</div>

<div>

         ::= ( [search\_condition](#search_condition "search_condition")
( 'AND' | 'OR' ) | 'NOT' )
[search\_condition](#search_condition "search_condition")

</div>

<div>

           | '('
[search\_condition](#search_condition "search_condition") ')'

</div>

<div>

           | [predicate](#predicate "predicate")

</div>

</div>

referenced by:

  - [case\_when\_then](#case_when_then "case_when_then")
  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [having\_clause](#having_clause "having_clause")
  - [hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")
  - [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
  - [search\_condition](#search_condition "search_condition")
  - [table\_constraint\_def](#table_constraint_def "table_constraint_def")
  - [where\_clause](#where_clause "where_clause")

  

## predicate: ##

![](diagram/predicate.png)

<div class="ebnf">

`   `

<div>

[predicate](#predicate "predicate")

</div>

<div>

         ::=
[comparison\_predicate](#comparison_predicate "comparison_predicate")

</div>

<div>

           |
[between\_predicate](#between_predicate "between_predicate")

</div>

<div>

           | [like\_predicate](#like_predicate "like_predicate")

</div>

<div>

           | [test\_for\_null](#test_for_null "test_for_null")

</div>

<div>

           | [in\_predicate](#in_predicate "in_predicate")

</div>

<div>

           |
[all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

</div>

<div>

           | [existence\_test](#existence_test "existence_test")

</div>

</div>

referenced by:

  - [search\_condition](#search_condition "search_condition")

  

## comparison\_predicate: ##

![](diagram/comparison_predicate.png)

<div class="ebnf">

`   `

<div>

[comparison\_predicate](#comparison_predicate "comparison_predicate")

</div>

<div>

         ::=
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

<div>

           | ( [scalar\_exp](#scalar_exp "scalar_exp") ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") ) 'PRIOR' | 'PRIOR'
[scalar\_exp](#scalar_exp "scalar_exp") ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") ) )
[scalar\_exp](#scalar_exp "scalar_exp")

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## COMPARISON: ##

![](diagram/COMPARISON.png)

<div class="ebnf">

`   `

<div>

[COMPARISON](#COMPARISON "COMPARISON")

</div>

<div>

         ::= '\!='

</div>

<div>

           | '^='

</div>

<div>

           | '\<\>'

</div>

<div>

           | '\<'

</div>

<div>

           | '\>'

</div>

<div>

           | '\<='

</div>

<div>

           | '\>='

</div>

</div>

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
  - [comparison\_predicate](#comparison_predicate "comparison_predicate")
  - [fun\_arg](#fun_arg "fun_arg")
  - [identifier](#identifier "identifier")
  - [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

  

## between\_predicate: ##

![](diagram/between_predicate.png)

<div class="ebnf">

`   `

<div>

[between\_predicate](#between_predicate "between_predicate")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( 'BETWEEN' |
[not\_between](#not_between "not_between") )
[scalar\_exp](#scalar_exp "scalar_exp") 'AND'
[scalar\_exp](#scalar_exp "scalar_exp")

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## not\_between: ##

![](diagram/not_between.png)

<div class="ebnf">

`   `

<div>

[not\_between](#not_between "not_between")

</div>

<div>

         ::= 'NOT' 'BETWEEN'

</div>

</div>

referenced by:

  - [between\_predicate](#between_predicate "between_predicate")

  

## like\_predicate: ##

![](diagram/like_predicate.png)

<div class="ebnf">

`   `

<div>

[like\_predicate](#like_predicate "like_predicate")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( 'LIKE' |
[not\_like](#not_like "not_like") )
[scalar\_exp](#scalar_exp "scalar_exp") [escape](#escape "escape")?

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## not\_like: ##

![](diagram/not_like.png)

<div class="ebnf">

`   `

<div>

[not\_like](#not_like "not_like") ::= 'NOT' 'LIKE'

</div>

</div>

referenced by:

  - [like\_predicate](#like_predicate "like_predicate")

  

## escape: ##

![](diagram/escape.png)

<div class="ebnf">

`   `

<div>

[escape](#escape "escape")   ::= 'ESCAPE' [atom](#atom "atom")

</div>

</div>

referenced by:

  - [like\_predicate](#like_predicate "like_predicate")

  

## test\_for\_null: ##

![](diagram/test_for_null.png)

<div class="ebnf">

`   `

<div>

[test\_for\_null](#test_for_null "test_for_null")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") (
[is\_null](#is_null "is_null") |
[is\_not\_null](#is_not_null "is_not_null") )

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## is\_not\_null: ##

![](diagram/is_not_null.png)

<div class="ebnf">

`   `

<div>

[is\_not\_null](#is_not_null "is_not_null")

</div>

<div>

         ::= 'IS' 'NOT' 'NULL'

</div>

</div>

referenced by:

  - [test\_for\_null](#test_for_null "test_for_null")

  

## is\_null: ##

![](diagram/is_null.png)

<div class="ebnf">

`   `

<div>

[is\_null](#is_null "is_null")  ::= 'IS' 'NULL'

</div>

</div>

referenced by:

  - [test\_for\_null](#test_for_null "test_for_null")

  

## in\_predicate: ##

![](diagram/in_predicate.png)

<div class="ebnf">

`   `

<div>

[in\_predicate](#in_predicate "in_predicate")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( 'IN' |
[not\_in](#not_in "not_in") ) ( '(' ( [subquery](#subquery "subquery") |
[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist") )
')' | [scalar\_exp](#scalar_exp "scalar_exp") )

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## not\_in: ##

![](diagram/not_in.png)

<div class="ebnf">

`   `

<div>

[not\_in](#not_in "not_in")   ::= 'NOT' 'IN'

</div>

</div>

referenced by:

  - [in\_predicate](#in_predicate "in_predicate")

  

## all\_or\_any\_predicate: ##

![](diagram/all_or_any_predicate.png)

<div class="ebnf">

`   `

<div>

[all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") )
[any\_all\_some](#any_all_some "any_all_some")
[subquery](#subquery "subquery")

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## any\_all\_some: ##

![](diagram/any_all_some.png)

<div class="ebnf">

`   `

<div>

[any\_all\_some](#any_all_some "any_all_some")

</div>

<div>

         ::= 'ANY'

</div>

<div>

           | 'ALL'

</div>

<div>

           | 'SOME'

</div>

</div>

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

  

## existence\_test: ##

![](diagram/existence_test.png)

<div class="ebnf">

`   `

<div>

[existence\_test](#existence_test "existence_test")

</div>

<div>

         ::= 'EXISTS' [subquery](#subquery "subquery")

</div>

</div>

referenced by:

  - [predicate](#predicate "predicate")

  

## table\_coll\_expr: ##

![](diagram/table_coll_expr.png)

<div class="ebnf">

`   `

<div>

[table\_coll\_expr](#table_coll_expr "table_coll_expr")

</div>

<div>

         ::= [TABLE](#TABLE "TABLE") '(' (
[column\_ref](#column_ref "column_ref") |
[function\_ref](#function_ref "function_ref") |
[subquery](#subquery "subquery") ) ')'

</div>

</div>

referenced by:

  - [table\_dblink](#table_dblink "table_dblink")

  

## subquery: ##

![](diagram/subquery.png)

<div class="ebnf">

`   `

<div>

[subquery](#subquery "subquery") ::=
[query\_exp](#query_exp "query_exp")

</div>

</div>

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
  - [existence\_test](#existence_test "existence_test")
  - [fun\_arg](#fun_arg "fun_arg")
  - [in\_predicate](#in_predicate "in_predicate")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
  - [table\_coll\_expr](#table_coll_expr "table_coll_expr")

  

## scalar\_opt\_as\_exp\_1: ##

![](diagram/scalar_opt_as_exp_1.png)

<div class="ebnf">

`   `

<div>

[scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

</div>

<div>

         ::= [scalar\_exp](#scalar_exp "scalar_exp") ( ( '=' |
[COMPARISON](#COMPARISON "COMPARISON") )
[scalar\_exp](#scalar_exp "scalar_exp") | [AS](#AS "AS")?
[NAME](#NAME "NAME") )?

</div>

</div>

referenced by:

  - [assignment\_statement](#assignment_statement "assignment_statement")
  - [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

  

## scalar\_opt\_as\_exp: ##

![](diagram/scalar_opt_as_exp.png)

<div class="ebnf">

`   `

<div>

[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</div>

<div>

         ::=
[scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

</div>

<div>

           |
[scalar\_opt\_as\_exp\_2](#scalar_opt_as_exp_2 "scalar_opt_as_exp_2")

</div>

</div>

referenced by:

  - [assignment](#assignment "assignment")
  - [case\_when\_exp](#case_when_exp "case_when_exp")
  - [case\_when\_then](#case_when_then "case_when_then")
  - [comparison\_predicate](#comparison_predicate "comparison_predicate")
  - [else](#else "else")
  - [insert\_atom](#insert_atom "insert_atom")
  - [scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
  - [select\_field](#select_field "select_field")

  

## scalar\_exp: ##

![](diagram/scalar_exp.png)

<div class="ebnf">

`   `

<div>

[scalar\_exp](#scalar_exp "scalar_exp")

</div>

<div>

         ::= [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp") ( '||'
[scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp") )\*

</div>

</div>

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
  - [between\_predicate](#between_predicate "between_predicate")
  - [comparison\_predicate](#comparison_predicate "comparison_predicate")
  - [function\_ref](#function_ref "function_ref")
  - [in\_predicate](#in_predicate "in_predicate")
  - [like\_predicate](#like_predicate "like_predicate")
  - [ordering\_spec](#ordering_spec "ordering_spec")
  - [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")
  - [test\_for\_null](#test_for_null "test_for_null")

  

## scalar\_sub\_exp: ##

![](diagram/scalar_sub_exp.png)

<div class="ebnf">

`   `

<div>

[scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</div>

<div>

         ::= ( [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp") (
'+' | '-' | '\*' | '/' | 'div' ) |
[unary\_add\_or\_subtract](#unary_add_or_subtract "unary_add_or_subtract")
) [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</div>

<div>

           | 'NULL'

</div>

<div>

           | [atom](#atom "atom")

</div>

<div>

           | [subquery](#subquery "subquery")

</div>

<div>

           | [column\_ref](#column_ref "column_ref")

</div>

<div>

           | [function\_ref](#function_ref "function_ref")

</div>

<div>

           | '(' [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
')' [JSON](#JSON "JSON")?

</div>

</div>

referenced by:

  - [scalar\_exp](#scalar_exp "scalar_exp")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## unary\_add\_or\_subtract: ##

![](diagram/unary_add_or_subtract.png)

<div class="ebnf">

`   `

<div>

[unary\_add\_or\_subtract](#unary_add_or_subtract "unary_add_or_subtract")

</div>

<div>

         ::= '+'

</div>

<div>

           | '-'

</div>

</div>

referenced by:

  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## scalar\_exp\_commalist: ##

![](diagram/scalar_exp_commalist.png)

<div class="ebnf">

`   `

<div>

[scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")

</div>

<div>

         ::=
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp") ( ','
[scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp") )\*

</div>

</div>

referenced by:

  - [in\_predicate](#in_predicate "in_predicate")
  - [query\_partition\_clause](#query_partition_clause "query_partition_clause")

  

## atom: ##

![](diagram/atom.png)

<div class="ebnf">

`   `

<div>

[atom](#atom "atom")     ::=
[parameter\_ref](#parameter_ref "parameter_ref")

</div>

<div>

           | [literal](#literal "literal")

</div>

<div>

           | 'USER'

</div>

</div>

referenced by:

  - [escape](#escape "escape")
  - [fun\_arg](#fun_arg "fun_arg")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## parameter\_ref: ##

![](diagram/parameter_ref.png)

<div class="ebnf">

`   `

<div>

[parameter\_ref](#parameter_ref "parameter_ref")

</div>

<div>

         ::= [parameter](#parameter "parameter") ( 'INDICATOR'?
[parameter](#parameter "parameter") )?

</div>

</div>

referenced by:

  - [atom](#atom "atom")
  - [target](#target "target")

  

## function\_ref: ##

![](diagram/function_ref.png)

<div class="ebnf">

`   `

<div>

[function\_ref](#function_ref "function_ref")

</div>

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

</div>

</div>

referenced by:

  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
  - [fun\_arg](#fun_arg "fun_arg")
  - [procedure\_call](#procedure_call "procedure_call")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
  - [statement\_pragma](#statement_pragma "statement_pragma")
  - [table\_coll\_expr](#table_coll_expr "table_coll_expr")

  

## fun\_args: ##

![](diagram/fun_args.png)

<div class="ebnf">

`   `

<div>

[fun\_args](#fun_args "fun_args") ::= [fun\_arg](#fun_arg "fun_arg") (
',' [fun\_arg](#fun_arg "fun_arg") )\*

</div>

</div>

referenced by:

  - [function\_ref](#function_ref "function_ref")

  

## fun\_arg: ##

![](diagram/fun_arg.png)

<div class="ebnf">

`   `

<div>

[fun\_arg](#fun_arg "fun_arg")  ::= '(' [fun\_arg](#fun_arg "fun_arg")
')'

</div>

<div>

           | [atom](#atom "atom")

</div>

<div>

           | [case\_when\_exp](#case_when_exp "case_when_exp")

</div>

<div>

           | [column\_ref](#column_ref "column_ref")

</div>

<div>

           | [fun\_arg](#fun_arg "fun_arg") ( 'AS'? [NAME](#NAME "NAME")
| ( '\*' | '+' | '-' | '/' | '=' | 'div' | '||' |
[COMPARISON](#COMPARISON "COMPARISON") ) [fun\_arg](#fun_arg "fun_arg")
)

</div>

<div>

           | [function\_ref](#function_ref "function_ref")

</div>

<div>

           | 'NULL'

</div>

<div>

           | [subquery](#subquery "subquery")

</div>

<div>

           | ( '+' | '-' ) [fun\_arg](#fun_arg "fun_arg")

</div>

</div>

referenced by:

  - [fun\_arg](#fun_arg "fun_arg")
  - [fun\_args](#fun_args "fun_args")

  

## fun\_args\_named: ##

![](diagram/fun_args_named.png)

<div class="ebnf">

`   `

<div>

[fun\_args\_named](#fun_args_named "fun_args_named")

</div>

<div>

         ::= [fun\_arg\_named](#fun_arg_named "fun_arg_named") ( ','
[fun\_arg\_named](#fun_arg_named "fun_arg_named") )\*

</div>

</div>

referenced by:

  - [function\_ref](#function_ref "function_ref")

  

## fun\_arg\_named: ##

![](diagram/fun_arg_named.png)

<div class="ebnf">

`   `

<div>

[fun\_arg\_named](#fun_arg_named "fun_arg_named")

</div>

<div>

         ::= [identifier](#identifier "identifier") '=\>' (
[identifier](#identifier "identifier") | [literal](#literal "literal") |
[parameter](#parameter "parameter") )

</div>

</div>

referenced by:

  - [fun\_args\_named](#fun_args_named "fun_args_named")

  

## literal: ##

![](diagram/literal.png)

<div class="ebnf">

`   `

<div>

[literal](#literal "literal")  ::= [STRING](#STRING "STRING")

</div>

<div>

           | [INTNUM](#INTNUM "INTNUM")

</div>

<div>

           | [APPROXNUM](#APPROXNUM "APPROXNUM")

</div>

</div>

referenced by:

  - [atom](#atom "atom")
  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [fun\_arg\_named](#fun_arg_named "fun_arg_named")

  

## APPROXNUM: ##

![](diagram/APPROXNUM.png)

<div class="ebnf">

`   `

<div>

[APPROXNUM](#APPROXNUM "APPROXNUM")

</div>

<div>

         ::= ( '.' \[0-9\] | \[0-9\]+ '.'? ) \[0-9\]\* ( \[eE\]
\[+\#x2D\]? \[0-9\]+ )? \[fFdD\]?

</div>

</div>

referenced by:

  - [literal](#literal "literal")

  

## table: ##

![](diagram/table.png)

<div class="ebnf">

`   `

<div>

[table](#table "table")    ::= [identifier](#identifier "identifier") (
'.' [identifier](#identifier "identifier") )?

</div>

<div>

           | [parameter](#parameter "parameter")

</div>

</div>

referenced by:

  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [create\_table\_def](#create_table_def "create_table_def")
  - [drop\_index\_def](#drop_index_def "drop_index_def")
  - [drop\_view\_def](#drop_view_def "drop_view_def")
  - [on\_obj\_clause](#on_obj_clause "on_obj_clause")
  - [table\_alias](#table_alias "table_alias")
  - [table\_constraint\_def](#table_constraint_def "table_constraint_def")
  - [table\_list](#table_list "table_list")
  - [truncate\_table](#truncate_table "truncate_table")
  - [view\_def](#view_def "view_def")

  

## table\_alias: ##

![](diagram/table_alias.png)

<div class="ebnf">

`   `

<div>

[table\_alias](#table_alias "table_alias")

</div>

<div>

         ::= ( [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? |
[parameter](#parameter "parameter") ) [NAME](#NAME "NAME")

</div>

<div>

           | [table](#table "table")

</div>

</div>

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")
  - [table\_dblink](#table_dblink "table_dblink")

  

## table\_dblink: ##

![](diagram/table_dblink.png)

<div class="ebnf">

`   `

<div>

[table\_dblink](#table_dblink "table_dblink")

</div>

<div>

         ::= ( [identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? |
[parameter](#parameter "parameter") ) [DBLINK](#DBLINK "DBLINK")
[NAME](#NAME "NAME")?

</div>

<div>

           | [table\_alias](#table_alias "table_alias")

</div>

<div>

           | [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</div>

</div>

referenced by:

  - [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
  - [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
  - [insert\_statement](#insert_statement "insert_statement")
  - [join\_ref](#join_ref "join_ref")
  - [table\_ref](#table_ref "table_ref")
  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## column\_ref: ##

![](diagram/column_ref.png)

<div class="ebnf">

`   `

<div>

[column\_ref](#column_ref "column_ref")

</div>

<div>

         ::= [identifier](#identifier "identifier") ( ( '.'
[identifier](#identifier "identifier") ( '.'
[identifier](#identifier "identifier") )? )? ( [JSON](#JSON "JSON") |
'(' '+' ')' )? | '.' ( [identifier](#identifier "identifier") '.' )?
'\*' )

</div>

</div>

referenced by:

  - [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
  - [fun\_arg](#fun_arg "fun_arg")
  - [function\_ref](#function_ref "function_ref")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
  - [table\_coll\_expr](#table_coll_expr "table_coll_expr")

  

## data\_type: ##

![](diagram/data_type.png)

<div class="ebnf">

`   `

<div>

[data\_type](#data_type "data_type")

</div>

<div>

         ::= [BFILE](#BFILE "BFILE")

</div>

<div>

           | [BINARY\_DOUBLE](#BINARY_DOUBLE "BINARY_DOUBLE")

</div>

<div>

           | [BINARY\_FLOAT](#BINARY_FLOAT "BINARY_FLOAT")

</div>

<div>

           | [BLOB](#BLOB "BLOB")

</div>

<div>

           | [CHAR](#CHAR "CHAR")

</div>

<div>

           | [CLOB](#CLOB "CLOB")

</div>

<div>

           | [DATE](#DATE "DATE")

</div>

<div>

           | [FLOAT](#FLOAT "FLOAT")

</div>

<div>

           | [LONG](#LONG "LONG") [RAW](#RAW "RAW")?

</div>

<div>

           | ( [identifier](#identifier "identifier") '.' )?
[NAME](#NAME "NAME")

</div>

<div>

           | [NCLOB](#NCLOB "NCLOB")

</div>

<div>

           | [NUMBER](#NUMBER "NUMBER")

</div>

<div>

           | [RAW](#RAW "RAW")

</div>

<div>

           | [ROWID](#ROWID "ROWID")

</div>

<div>

           | [STRING](#STRING "STRING")

</div>

<div>

           | [TIMESTAMP](#TIMESTAMP "TIMESTAMP")

</div>

<div>

           | [UROWID](#UROWID "UROWID")

</div>

<div>

           | [VARCHAR2](#VARCHAR2 "VARCHAR2")

</div>

<div>

           | [XMLTYPE](#XMLTYPE "XMLTYPE")

</div>

<div>

           | ( ( [CHAR](#CHAR "CHAR") | [FLOAT](#FLOAT "FLOAT") |
[NAME](#NAME "NAME") | [NCHAR](#NCHAR "NCHAR") |
[NUMBER](#NUMBER "NUMBER") | [NVARCHAR2](#NVARCHAR2 "NVARCHAR2")
[c](#c "c") | [RAW](#RAW "RAW") | [TIMESTAMP](#TIMESTAMP "TIMESTAMP") |
[UROWID](#UROWID "UROWID") | [VARCHAR2](#VARCHAR2 "VARCHAR2") ) '(' | (
[NAME](#NAME "NAME") | [NUMBER](#NUMBER "NUMBER") ) '('
[sgn\_num](#sgn_num "sgn_num") ',' ) [sgn\_num](#sgn_num "sgn_num") ')'

</div>

</div>

referenced by:

  - [column\_def](#column_def "column_def")

  

## sgn\_num: ##

![](diagram/sgn_num.png)

<div class="ebnf">

`   `

<div>

[sgn\_num](#sgn_num "sgn_num")  ::= '-'? [INTNUM](#INTNUM "INTNUM")

</div>

</div>

referenced by:

  - [data\_type](#data_type "data_type")

  

## column: ##

![](diagram/column.png)

<div class="ebnf">

`   `

<div>

[column](#column "column")   ::= [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [assignment](#assignment "assignment")
  - [column\_commalist](#column_commalist "column_commalist")
  - [column\_def](#column_def "column_def")

  

## cursor: ##

![](diagram/cursor.png)

<div class="ebnf">

`   `

<div>

[cursor](#cursor "cursor")   ::= [identifier](#identifier "identifier")

</div>

</div>

referenced by:

  - [close\_statement](#close_statement "close_statement")
  - [cursor\_def](#cursor_def "cursor_def")
  - [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
  - [fetch\_statement](#fetch_statement "fetch_statement")
  - [open\_statement](#open_statement "open_statement")
  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

  

## parameter: ##

![](diagram/parameter.png)

<div class="ebnf">

`   `

<div>

[parameter](#parameter "parameter")

</div>

<div>

         ::= [PARAMETER](#PARAMETER "PARAMETER")

</div>

</div>

referenced by:

  - [assignment\_statement](#assignment_statement "assignment_statement")
  - [fun\_arg\_named](#fun_arg_named "fun_arg_named")
  - [parameter\_ref](#parameter_ref "parameter_ref")
  - [table](#table "table")
  - [table\_alias](#table_alias "table_alias")
  - [table\_dblink](#table_dblink "table_dblink")

  

## PARAMETER: ##

![](diagram/PARAMETER.png)

<div class="ebnf">

`   `

<div>

[PARAMETER](#PARAMETER "PARAMETER")

</div>

<div>

         ::= ':' \[A-Za-z0-9\_\\.\]+

</div>

</div>

referenced by:

  - [parameter](#parameter "parameter")

  

## identifier: ##

![](diagram/identifier.png)

<div class="ebnf">

`   `

<div>

[identifier](#identifier "identifier")

</div>

<div>

         ::= [NAME](#NAME "NAME")

</div>

<div>

           | [ADMIN](#ADMIN "ADMIN")

</div>

<div>

           | [AUTHENTICATION](#AUTHENTICATION "AUTHENTICATION")

</div>

<div>

           | [AUTHORIZATION](#AUTHORIZATION "AUTHORIZATION")

</div>

<div>

           | [BAG](#BAG "BAG")

</div>

<div>

           | [BEGIN](#BEGIN "BEGIN")

</div>

<div>

           | [BFILE](#BFILE "BFILE")

</div>

<div>

           | [BINARY\_DOUBLE](#BINARY_DOUBLE "BINARY_DOUBLE")

</div>

<div>

           | [BINARY\_FLOAT](#BINARY_FLOAT "BINARY_FLOAT")

</div>

<div>

           | [BITMAP](#BITMAP "BITMAP")

</div>

<div>

           | [BLOB](#BLOB "BLOB")

</div>

<div>

           | [BODY](#BODY "BODY")

</div>

<div>

           | [CALL](#CALL "CALL")

</div>

<div>

           | [CASCADE](#CASCADE "CASCADE")

</div>

<div>

           | [CLOB](#CLOB "CLOB")

</div>

<div>

           | [CLOSE](#CLOSE "CLOSE")

</div>

<div>

           | [COMMIT](#COMMIT "COMMIT")

</div>

<div>

           | [COMPARISON](#COMPARISON "COMPARISON")

</div>

<div>

           | [CONSTRAINTS](#CONSTRAINTS "CONSTRAINTS")

</div>

<div>

           | [CONTENTS](#CONTENTS "CONTENTS")

</div>

<div>

           | [CONTEXT](#CONTEXT "CONTEXT")

</div>

<div>

           | [CONTINUE](#CONTINUE "CONTINUE")

</div>

<div>

           | [CROSS](#CROSS "CROSS")

</div>

<div>

           | [CURRENT](#CURRENT "CURRENT")

</div>

<div>

           | [CURSOR](#CURSOR "CURSOR")

</div>

<div>

           | [DATABASE](#DATABASE "DATABASE")

</div>

<div>

           | [DATAFILES](#DATAFILES "DATAFILES")

</div>

<div>

           | [DBLINK](#DBLINK "DBLINK")

</div>

<div>

           | [DEFERRED](#DEFERRED "DEFERRED")

</div>

<div>

           | [DELEGATE](#DELEGATE "DELEGATE")

</div>

<div>

           | [DIRECTORY](#DIRECTORY "DIRECTORY")

</div>

<div>

           | [END](#END "END")

</div>

<div>

           | [ENTERPRISE](#ENTERPRISE "ENTERPRISE")

</div>

<div>

           | [ESCAPE](#ESCAPE "ESCAPE")

</div>

<div>

           | [EXCEPT](#EXCEPT "EXCEPT")

</div>

<div>

           | [EXECUTE](#EXECUTE "EXECUTE")

</div>

<div>

           | [EXTERNALLY](#EXTERNALLY "EXTERNALLY")

</div>

<div>

           | [FETCH](#FETCH "FETCH")

</div>

<div>

           | [FILTER\_WITH](#FILTER_WITH "FILTER_WITH")

</div>

<div>

           | [FORCE](#FORCE "FORCE")

</div>

<div>

           | [FOREIGN](#FOREIGN "FOREIGN")

</div>

<div>

           | [FOUND](#FOUND "FOUND")

</div>

<div>

           | [FULL](#FULL "FULL")

</div>

<div>

           | [FUNCTION](#FUNCTION "FUNCTION")

</div>

<div>

           | [GLOBALLY](#GLOBALLY "GLOBALLY")

</div>

<div>

           | [GOTO](#GOTO "GOTO")

</div>

<div>

           | [HASHMAP](#HASHMAP "HASHMAP")

</div>

<div>

           | [HIERARCHY](#HIERARCHY "HIERARCHY")

</div>

<div>

           | [IF](#IF "IF")

</div>

<div>

           | [IMMEDIATE](#IMMEDIATE "IMMEDIATE")

</div>

<div>

           | [INCLUDING](#INCLUDING "INCLUDING")

</div>

<div>

           | [INDICATOR](#INDICATOR "INDICATOR")

</div>

<div>

           | [INNER](#INNER "INNER")

</div>

<div>

           | [INVALIDATION](#INVALIDATION "INVALIDATION")

</div>

<div>

           | [JOIN](#JOIN "JOIN")

</div>

<div>

           | [JSON](#JSON "JSON")

</div>

<div>

           | [KEEP](#KEEP "KEEP")

</div>

<div>

           | [KEY](#KEY "KEY")

</div>

<div>

           | [KEYLIST](#KEYLIST "KEYLIST")

</div>

<div>

           | [LEFT](#LEFT "LEFT")

</div>

<div>

           | [LINK](#LINK "LINK")

</div>

<div>

           | [LOCAL](#LOCAL "LOCAL")

</div>

<div>

           | [LOG](#LOG "LOG")

</div>

<div>

           | [MATERIALIZED](#MATERIALIZED "MATERIALIZED")

</div>

<div>

           | [NATURAL](#NATURAL "NATURAL")

</div>

<div>

           | [NCHAR](#NCHAR "NCHAR")

</div>

<div>

           | [NCLOB](#NCLOB "NCLOB")

</div>

<div>

           | [NO](#NO "NO")

</div>

<div>

           | [NONE](#NONE "NONE")

</div>

<div>

           | [NORM\_WITH](#NORM_WITH "NORM_WITH")

</div>

<div>

           | [NVARCHAR2](#NVARCHAR2 "NVARCHAR2")

</div>

<div>

           | [ONLINE](#ONLINE "ONLINE")

</div>

<div>

           | [OPEN](#OPEN "OPEN")

</div>

<div>

           | [ORDERED\_SET](#ORDERED_SET "ORDERED_SET")

</div>

<div>

           | [OUTER](#OUTER "OUTER")

</div>

<div>

           | [PACKAGE](#PACKAGE "PACKAGE")

</div>

<div>

           | [PARTITION](#PARTITION "PARTITION")

</div>

<div>

           | [PRESERVE](#PRESERVE "PRESERVE")

</div>

<div>

           | [PRIMARY](#PRIMARY "PRIMARY")

</div>

<div>

           | [PRIVILEGES](#PRIVILEGES "PRIVILEGES")

</div>

<div>

           | [PROCEDURE](#PROCEDURE "PROCEDURE")

</div>

<div>

           | [PROFILE](#PROFILE "PROFILE")

</div>

<div>

           | [PURGE](#PURGE "PURGE")

</div>

<div>

           | [QUOTA](#QUOTA "QUOTA")

</div>

<div>

           | [REFERENCES](#REFERENCES "REFERENCES")

</div>

<div>

           | [REQUIRED](#REQUIRED "REQUIRED")

</div>

<div>

           | [RETURN](#RETURN "RETURN")

</div>

<div>

           | [RETURNING](#RETURNING "RETURNING")

</div>

<div>

           | [REUSE](#REUSE "REUSE")

</div>

<div>

           | [RIGHT](#RIGHT "RIGHT")

</div>

<div>

           | [ROLE](#ROLE "ROLE")

</div>

<div>

           | [ROLES](#ROLES "ROLES")

</div>

<div>

           | [ROLLBACK](#ROLLBACK "ROLLBACK")

</div>

<div>

           | [ROWID](#ROWID "ROWID")

</div>

<div>

           | [SCHEMA](#SCHEMA "SCHEMA")

</div>

<div>

           | [SEQUENCE](#SEQUENCE "SEQUENCE")

</div>

<div>

           | [SQLERROR](#SQLERROR "SQLERROR")

</div>

<div>

           | [STORAGE](#STORAGE "STORAGE")

</div>

<div>

           | [TIMESTAMP](#TIMESTAMP "TIMESTAMP")

</div>

<div>

           | [TYPE](#TYPE "TYPE")

</div>

<div>

           | [UNLIMITED](#UNLIMITED "UNLIMITED")

</div>

<div>

           | [UROWID](#UROWID "UROWID")

</div>

<div>

           | [USERS](#USERS "USERS")

</div>

<div>

           | [USING](#USING "USING")

</div>

<div>

           | [VALIDATE](#VALIDATE "VALIDATE")

</div>

<div>

           | [WHENEVER](#WHENEVER "WHENEVER")

</div>

<div>

           | [WORK](#WORK "WORK")

</div>

<div>

           | [XMLTYPE](#XMLTYPE "XMLTYPE")

</div>

</div>

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")
  - [column](#column "column")
  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [column\_ref](#column_ref "column_ref")
  - [create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
  - [create\_role\_def](#create_role_def "create_role_def")
  - [create\_user\_def](#create_user_def "create_user_def")
  - [cursor](#cursor "cursor")
  - [data\_type](#data_type "data_type")
  - [drop\_context\_def](#drop_context_def "drop_context_def")
  - [drop\_directory\_def](#drop_directory_def "drop_directory_def")
  - [drop\_profile\_def](#drop_profile_def "drop_profile_def")
  - [drop\_role\_def](#drop_role_def "drop_role_def")
  - [drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")
  - [drop\_user\_def](#drop_user_def "drop_user_def")
  - [fun\_arg\_named](#fun_arg_named "fun_arg_named")
  - [function\_name](#function_name "function_name")
  - [function\_ref](#function_ref "function_ref")
  - [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
  - [grantee\_revokee](#grantee_revokee "grantee_revokee")
  - [identified](#identified "identified")
  - [index\_name](#index_name "index_name")
  - [materialized\_view\_name](#materialized_view_name "materialized_view_name")
  - [on\_obj\_clause](#on_obj_clause "on_obj_clause")
  - [package\_name](#package_name "package_name")
  - [procedure\_name](#procedure_name "procedure_name")
  - [quota](#quota "quota")
  - [schema](#schema "schema")
  - [sequence\_name](#sequence_name "sequence_name")
  - [synonym\_name](#synonym_name "synonym_name")
  - [table](#table "table")
  - [table\_alias](#table_alias "table_alias")
  - [table\_constraint\_def](#table_constraint_def "table_constraint_def")
  - [table\_dblink](#table_dblink "table_dblink")
  - [target](#target "target")
  - [trigger\_name](#trigger_name "trigger_name")
  - [type\_name](#type_name "type_name")
  - [user\_list](#user_list "user_list")
  - [user\_opt](#user_opt "user_opt")
  - [when\_action](#when_action "when_action")

  

## when\_action: ##

![](diagram/when_action.png)

<div class="ebnf">

`   `

<div>

[when\_action](#when_action "when_action")

</div>

<div>

         ::= 'GOTO' [identifier](#identifier "identifier")

</div>

<div>

           | 'CONTINUE'

</div>

</div>

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  


|  |                                                                                                                       |                                                                                               |
|  | ... generated by [RR - Railroad Diagram Generator](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui") | [![](diagram/rr-1.62.png)](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui") |
