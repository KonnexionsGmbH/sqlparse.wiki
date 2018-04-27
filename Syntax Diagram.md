## sql\_list: ##

![](diagram/sql_list.png)

<map name="sql_list.map">
<area shape="rect" coords="49,17,85,49" href="#sql" title="sql">
<area shape="rect" coords="169,49,219,81" href="#extra" title="extra">
</map>

````sql

    sql_list ::= ( sql ';' extra? )+

````

</p>
referenced by:

-   [procedure\_call](#procedure_call "procedure_call")

</p>

## extra: ##

![](diagram/extra.png)

<map name="extra.map">
<area shape="rect" coords="29,1,83,33" href="#NAME" title="NAME">
</map>

````sql

    extra    ::= NAME ';'

````

</p>
referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

## DBLINK: ##

![](diagram/DBLINK.png)

````sql

    DBLINK   ::= '"@' [A-Za-z0-9_\$#.@]+ '"'

````

</p>
referenced by:

-   [table\_dblink](#table_dblink "table_dblink")

</p>

## NAME: ##

![](diagram/NAME.png)

````sql

    NAME     ::= [A-Za-z] [A-Za-z0-9_\$#@~]*

````

</p>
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
-   [table\_dblink](#table_dblink "table_dblink")
-   [table\_ref](#table_ref "table_ref")
-   [target](#target "target")
-   [tbl\_type](#tbl_type "tbl_type")
-   [user\_opt](#user_opt "user_opt")
-   [when\_action](#when_action "when_action")

</p>

## sql: ##

![](diagram/sql.png)

<map name="sql.map">
<area shape="rect" coords="49,1,155,33" href="#procedure_call" title="procedure_call">
<area shape="rect" coords="49,45,115,77" href="#schema" title="schema">
<area shape="rect" coords="49,89,133,121" href="#cursor_def" title="cursor_def">
<area shape="rect" coords="49,133,213,165" href="#manipulative_statement" title="manipulative_statement">
<area shape="rect" coords="357,177,453,209" href="#when_action" title="when_action">
</map>

````sql

    sql      ::= procedure_call
               | schema
               | cursor_def
               | manipulative_statement
               | 'WHENEVER' ( 'NOT' 'FOUND' | 'SQLERROR' ) when_action

````

</p>
referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

## procedure\_call: ##

![](diagram/procedure_call.png)

<map name="procedure_call.map">
<area shape="rect" coords="171,17,261,49" href="#function_ref" title="function_ref">
<area shape="rect" coords="151,61,211,93" href="#sql_list" title="sql_list">
<area shape="rect" coords="123,105,213,137" href="#function_ref" title="function_ref">
</map>

````sql

    procedure_call
             ::= 'BEGIN' ( ( function_ref ';' )+ | sql_list ) 'END'
               | 'CALL' function_ref

````

</p>
referenced by:

-   [sql](#sql "sql")

</p>

## schema: ##

![](diagram/schema.png)

<map name="schema.map">
<area shape="rect" coords="371,35,425,67" href="#NAME" title="NAME">
<area shape="rect" coords="465,1,587,33" href="#schema_element" title="schema_element">
</map>

````sql

    schema   ::= 'CREATE' 'SCHEMA' 'AUTHORIZATION' NAME schema_element*

````

</p>
referenced by:

-   [sql](#sql "sql")

</p>

## schema\_element: ##

![](diagram/schema_element.png)

<map name="schema_element.map">
<area shape="rect" coords="49,1,169,33" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="49,45,123,77" href="#view_def" title="view_def">
<area shape="rect" coords="49,89,127,121" href="#grant_def" title="grant_def">
</map>

````sql

    schema_element
             ::= create_table_def
               | view_def
               | grant_def

````

</p>
referenced by:

-   [schema](#schema "schema")

</p>

## create\_role\_def: ##

![](diagram/create_role_def.png)

<map name="create_role_def.map">
<area shape="rect" coords="197,1,251,33" href="#NAME" title="NAME">
</map>

````sql

    create_role_def
             ::= 'CREATE' 'ROLE' NAME

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## create\_table\_def: ##

![](diagram/create_table_def.png)

<map name="create_table_def.map">
<area shape="rect" coords="141,77,219,109" href="#tbl_scope" title="tbl_scope">
<area shape="rect" coords="279,77,347,109" href="#tbl_type" title="tbl_type">
<area shape="rect" coords="469,45,517,77" href="#table" title="table">
<area shape="rect" coords="623,45,763,77" href="#base_table_element" title="base_table_element">
</map>

````sql

    create_table_def
             ::= 'CREATE' tbl_scope? tbl_type? 'TABLE' table '(' ( base_table_element ( ',' base_table_element )* )? ')'

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")

</p>

## create\_user\_def: ##

![](diagram/create_user_def.png)

<map name="create_user_def.map">
<area shape="rect" coords="197,35,251,67" href="#NAME" title="NAME">
<area shape="rect" coords="271,35,343,67" href="#identified" title="identified">
<area shape="rect" coords="383,1,457,33" href="#user_opt" title="user_opt">
</map>

````sql

    create_user_def
             ::= 'CREATE' 'USER' NAME identified user_opt*

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_table\_def: ##

![](diagram/drop_table_def.png)

<map name="drop_table_def.map">
<area shape="rect" coords="127,77,181,109" href="#NAME" title="NAME">
<area shape="rect" coords="505,45,553,77" href="#table" title="table">
</map>

````sql

    drop_table_def
             ::= 'DROP' NAME? 'TABLE' ( 'IF' 'EXISTS' )? table ( ',' table )* ( 'RESTRICT' | 'CASCADE' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_role\_def: ##

![](diagram/drop_role_def.png)

<map name="drop_role_def.map">
<area shape="rect" coords="183,1,237,33" href="#NAME" title="NAME">
</map>

````sql

    drop_role_def
             ::= 'DROP' 'ROLE' NAME

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_index\_def: ##

![](diagram/drop_index_def.png)

<map name="drop_index_def.map">
<area shape="rect" coords="229,33,321,65" href="#index_name" title="index_name">
<area shape="rect" coords="439,1,487,33" href="#table" title="table">
<area shape="rect" coords="209,77,301,109" href="#index_name" title="index_name">
</map>

````sql

    drop_index_def
             ::= 'DROP' 'INDEX' ( index_name? 'FROM' table | index_name )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## index\_name: ##

![](diagram/index_name.png)

<map name="index_name.map">
<area shape="rect" coords="29,1,83,33" href="#NAME" title="NAME">
<area shape="rect" coords="167,33,221,65" href="#NAME" title="NAME">
</map>

````sql

    index_name
             ::= NAME ( '.' NAME )?

````

</p>
referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [drop\_index\_def](#drop_index_def "drop_index_def")

</p>

## create\_index\_def: ##

![](diagram/create_index_def.png)

<map name="create_index_def.map">
<area shape="rect" coords="371,33,463,65" href="#index_name" title="index_name">
<area shape="rect" coords="563,1,645,33" href="#table_alias" title="table_alias">
<area shape="rect" coords="109,275,163,307" href="#NAME" title="NAME">
<area shape="rect" coords="203,307,255,339" href="#JSON" title="JSON">
<area shape="rect" coords="527,307,591,339" href="#STRING" title="STRING">
<area shape="rect" coords="785,307,849,339" href="#STRING" title="STRING">
</map>

````sql

    create_index_def
             ::= 'CREATE' ( 'BITMAP' | 'KEYLIST' | 'HASHMAP' | 'UNIQUE' )? 'INDEX' index_name? 'ON' table_alias ( '(' NAME JSON? ( ',' NAME JSON? )* ')' )? ( 'NORM_WITH' STRING )? ( 'FILTER_WITH' STRING )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## JSON: ##

![](diagram/JSON.png)

````sql

    JSON     ::= '|' [:{\[#] [^|]+ '|'

````

</p>
referenced by:

-   [column\_ref](#column_ref "column_ref")
-   [create\_index\_def](#create_index_def "create_index_def")
-   [function\_ref](#function_ref "function_ref")
-   [query\_term](#query_term "query_term")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## STRING: ##

![](diagram/STRING.png)

````sql

    STRING   ::= 'fun' [A-Za-z0-9,_]* '.'* '->' '.'* 'end.'
               | 'fun\s' ['A-Za-z0-9_]+ ':' ['A-Za-z0-9_]+ '/' [0-9]+ '.'
               | "'" [^\']* "''**"

````

</p>
referenced by:

-   [column](#column "column")
-   [create\_index\_def](#create_index_def "create_index_def")
-   [data\_type](#data_type "data_type")
-   [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
-   [literal](#literal "literal")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")

</p>

## tbl\_scope: ##

![](diagram/tbl_scope.png)

````sql

    tbl_scope
             ::= 'LOCAL'
               | 'CLUSTER'
               | 'SCHEMA'

````

</p>
referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")

</p>

## tbl\_type: ##

![](diagram/tbl_type.png)

<map name="tbl_type.map">
<area shape="rect" coords="49,133,103,165" href="#NAME" title="NAME">
</map>

````sql

    tbl_type ::= 'SET'
               | 'ORDERED_SET'
               | 'BAG'
               | NAME

````

</p>
referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")

</p>

## alter\_user\_def: ##

![](diagram/alter_user_def.png)

<map name="alter_user_def.map">
<area shape="rect" coords="187,17,241,49" href="#NAME" title="NAME">
<area shape="rect" coords="365,17,419,49" href="#NAME" title="NAME">
<area shape="rect" coords="479,17,577,49" href="#proxy_clause" title="proxy_clause">
<area shape="rect" coords="301,99,383,131" href="#spec_item" title="spec_item">
<area shape="rect" coords="281,143,335,175" href="#NAME" title="NAME">
<area shape="rect" coords="355,143,409,175" href="#NAME" title="NAME">
</map>

````sql

    alter_user_def
             ::= 'ALTER' 'USER' NAME ( ( ',' NAME )* proxy_clause | spec_item+ | NAME NAME )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## drop\_user\_def: ##

![](diagram/drop_user_def.png)

<map name="drop_user_def.map">
<area shape="rect" coords="183,1,237,33" href="#NAME" title="NAME">
</map>

````sql

    drop_user_def
             ::= 'DROP' 'USER' NAME 'CASCADE'?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## proxy\_clause: ##

![](diagram/proxy_clause.png)

<map name="proxy_clause.map">
<area shape="rect" coords="391,45,501,77" href="#db_user_proxy" title="db_user_proxy">
</map>

````sql

    proxy_clause
             ::= ( 'GRANT' | 'REVOKE' ) 'CONNECT' 'THROUGH' ( 'ENTERPRISE' 'USERS' | db_user_proxy )

````

</p>
referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")

</p>

## db\_user\_proxy: ##

![](diagram/db_user_proxy.png)

<map name="db_user_proxy.map">
<area shape="rect" coords="49,1,135,33" href="#proxy_with" title="proxy_with">
<area shape="rect" coords="69,77,155,109" href="#proxy_with" title="proxy_with">
</map>

````sql

    db_user_proxy
             ::= proxy_with
               | proxy_with? 'AUTHENTICATION' 'REQUIRED'

````

</p>
referenced by:

-   [proxy\_clause](#proxy_clause "proxy_clause")

</p>

## proxy\_with: ##

![](diagram/proxy_with.png)

<map name="proxy_with.map">
<area shape="rect" coords="397,45,463,77" href="#role_list" title="role_list">
</map>

````sql

    proxy_with
             ::= 'WITH' ( 'NO' 'ROLES' | 'ROLE' ( 'ALL' 'EXCEPT' )? role_list )

````

</p>
referenced by:

-   [db\_user\_proxy](#db_user_proxy "db_user_proxy")

</p>

## spec\_item: ##

![](diagram/spec_item.png)

<map name="spec_item.map">
<area shape="rect" coords="49,1,121,33" href="#identified" title="identified">
<area shape="rect" coords="49,45,123,77" href="#user_opt" title="user_opt">
<area shape="rect" coords="49,89,125,121" href="#user_role" title="user_role">
</map>

````sql

    spec_item
             ::= identified
               | user_opt
               | user_role

````

</p>
referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")

</p>

## user\_role: ##

![](diagram/user_role.png)

<map name="user_role.map">
<area shape="rect" coords="401,33,467,65" href="#role_list" title="role_list">
<area shape="rect" coords="225,77,279,109" href="#NONE" title="NONE">
<area shape="rect" coords="225,121,291,153" href="#role_list" title="role_list">
</map>

````sql

    user_role
             ::= 'DEFAULT' 'ROLE' ( 'ALL' ( 'EXCEPT' role_list )? | NONE | role_list )

````

</p>
referenced by:

-   [spec\_item](#spec_item "spec_item")

</p>

## role\_list: ##

![](diagram/role_list.png)

<map name="role_list.map">
<area shape="rect" coords="49,45,103,77" href="#NAME" title="NAME">
</map>

````sql

    role_list
             ::= NAME ( ',' NAME )*

````

</p>
referenced by:

-   [proxy\_with](#proxy_with "proxy_with")
-   [user\_role](#user_role "user_role")

</p>

## identified: ##

![](diagram/identified.png)

<map name="identified.map">
<area shape="rect" coords="29,1,115,33" href="#IDENTIFIED" title="IDENTIFIED">
<area shape="rect" coords="175,45,269,77" href="#EXTERNALLY" title="EXTERNALLY">
<area shape="rect" coords="367,1,421,33" href="#NAME" title="NAME">
<area shape="rect" coords="343,121,397,153" href="#NAME" title="NAME">
</map>

````sql

    identified
             ::= IDENTIFIED ( ( 'BY' | EXTERNALLY 'AS' ) NAME | 'GLOBALLY' ( 'AS' NAME )? )

````

</p>
referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")
-   [spec\_item](#spec_item "spec_item")

</p>

## user\_opt: ##

![](diagram/user_opt.png)

<map name="user_opt.map">
<area shape="rect" coords="379,1,433,33" href="#NAME" title="NAME">
<area shape="rect" coords="69,155,123,187" href="#quota" title="quota">
</map>

````sql

    user_opt ::= ( ( 'DEFAULT' | 'TEMPORARY' ) 'TABLESPACE' | 'PROFILE' ) NAME
               | quota+

````

</p>
referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")
-   [spec\_item](#spec_item "spec_item")

</p>

## quota: ##

![](diagram/quota.png)

<map name="quota.map">
<area shape="rect" coords="137,45,203,77" href="#INTNUM" title="INTNUM">
<area shape="rect" coords="243,77,297,109" href="#NAME" title="NAME">
<area shape="rect" coords="417,1,471,33" href="#NAME" title="NAME">
</map>

````sql

    quota    ::= 'QUOTA' ( 'UNLIMITED' | INTNUM NAME? ) 'ON' NAME

````

</p>
referenced by:

-   [user\_opt](#user_opt "user_opt")

</p>

## INTNUM: ##

![](diagram/INTNUM.png)

````sql

    INTNUM   ::= [0-9]+

````

</p>
referenced by:

-   [literal](#literal "literal")
-   [quota](#quota "quota")
-   [sgn\_num](#sgn_num "sgn_num")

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
<area shape="rect" coords="29,35,91,67" href="#column" title="column">
<area shape="rect" coords="111,35,191,67" href="#data_type" title="data_type">
<area shape="rect" coords="231,1,349,33" href="#column_def_opt" title="column_def_opt">
</map>

````sql

    column_def
             ::= column data_type column_def_opt*

````

</p>
referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

## column\_def\_opt: ##

![](diagram/column_def_opt.png)

<map name="column_def_opt.map">
<area shape="rect" coords="169,121,259,153" href="#function_ref" title="function_ref">
<area shape="rect" coords="169,165,219,197" href="#literal" title="literal">
<area shape="rect" coords="169,209,223,241" href="#NAME" title="NAME">
<area shape="rect" coords="179,341,299,373" href="#search_condition" title="search_condition">
<area shape="rect" coords="175,385,223,417" href="#table" title="table">
<area shape="rect" coords="309,417,441,449" href="#column_commalist" title="column_commalist">
</map>

````sql

    column_def_opt
             ::= 'NOT' 'NULL' ( 'UNIQUE' | 'PRIMARY' 'KEY' )?
               | 'DEFAULT' ( function_ref | literal | NAME | 'NULL' | 'USER' )
               | 'CHECK' '(' search_condition ')'
               | 'REFERENCES' table ( '(' column_commalist ')' )?

````

</p>
referenced by:

-   [column\_def](#column_def "column_def")

</p>

## table\_constraint\_def: ##

![](diagram/table_constraint_def.png)

<map name="table_constraint_def.map">
<area shape="rect" coords="325,1,457,33" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="199,89,319,121" href="#search_condition" title="search_condition">
<area shape="rect" coords="263,133,395,165" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="587,133,635,165" href="#table" title="table">
<area shape="rect" coords="721,165,853,197" href="#column_commalist" title="column_commalist">
</map>

````sql

    table_constraint_def
             ::= ( ( 'UNIQUE' | 'PRIMARY' 'KEY' ) '(' column_commalist | 'CHECK' '(' search_condition ) ')'
               | 'FOREIGN' 'KEY' '(' column_commalist ')' 'REFERENCES' table ( '(' column_commalist ')' )?

````

</p>
referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

## column\_commalist: ##

![](diagram/column_commalist.png)

<map name="column_commalist.map">
<area shape="rect" coords="49,45,111,77" href="#column" title="column">
</map>

````sql

    column_commalist
             ::= column ( ',' column )*

````

</p>
referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [insert\_statement](#insert_statement "insert_statement")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [view\_def](#view_def "view_def")

</p>

## view\_def: ##

![](diagram/view_def.png)

<map name="view_def.map">
<area shape="rect" coords="197,1,245,33" href="#table" title="table">
<area shape="rect" coords="331,33,463,65" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="607,1,695,33" href="#query_spec" title="query_spec">
</map>

````sql

    view_def ::= 'CREATE' 'VIEW' table ( '(' column_commalist ')' )? 'AS' query_spec ( 'WITH' 'CHECK' 'OPTION' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")

</p>

## grant\_def: ##

![](diagram/grant_def.png)

<map name="grant_def.map">
<area shape="rect" coords="83,155,197,187" href="#object_privilege" title="object_privilege">
<area shape="rect" coords="261,67,367,99" href="#on_obj_clause" title="on_obj_clause">
<area shape="rect" coords="465,67,613,99" href="#grantee_identified_by" title="grantee_identified_by">
<area shape="rect" coords="485,155,607,187" href="#grantee_revokee" title="grantee_revokee">
<area shape="rect" coords="83,287,203,319" href="#system_privilege" title="system_privilege">
<area shape="rect" coords="341,199,489,231" href="#grantee_identified_by" title="grantee_identified_by">
<area shape="rect" coords="361,287,483,319" href="#grantee_revokee" title="grantee_revokee">
</map>

````sql

    grant_def
             ::= 'GRANT' ( ( 'All' 'PRIVILEGES' | object_privilege ( ',' object_privilege )* ) on_obj_clause 'TO' ( grantee_identified_by | grantee_revokee ( ',' grantee_revokee )* ) ( 'WITH' ( 'GRANT' | 'HIERARCHY' ) 'OPTION' )? | ( 'All' 'PRIVILEGES' | system_privilege ( ',' system_privilege )* ) 'TO' ( grantee_identified_by | grantee_revokee ( ',' grantee_revokee )* ) ( 'WITH' ( 'ADMIN' | 'DELEGATE' ) 'OPTION' )? )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")

</p>

## revoke\_def: ##

![](diagram/revoke_def.png)

<map name="revoke_def.map">
<area shape="rect" coords="83,199,197,231" href="#object_privilege" title="object_privilege">
<area shape="rect" coords="261,111,367,143" href="#on_obj_clause" title="on_obj_clause">
<area shape="rect" coords="485,111,607,143" href="#grantee_revokee" title="grantee_revokee">
<area shape="rect" coords="83,375,203,407" href="#system_privilege" title="system_privilege">
<area shape="rect" coords="361,287,483,319" href="#grantee_revokee" title="grantee_revokee">
</map>

````sql

    revoke_def
             ::= 'REVOKE' ( ( 'All' 'PRIVILEGES' | object_privilege ( ',' object_privilege )* ) on_obj_clause 'FROM' grantee_revokee ( ',' grantee_revokee )* ( 'CASCADE' 'CONSTRAINTS' | 'FORCE' )? | ( 'All' 'PRIVILEGES' | system_privilege ( ',' system_privilege )* ) 'FROM' grantee_revokee ( ',' grantee_revokee )* )

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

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

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## on\_obj\_clause: ##

![](diagram/on_obj_clause.png)

<map name="on_obj_clause.map">
<area shape="rect" coords="109,1,157,33" href="#table" title="table">
<area shape="rect" coords="227,45,281,77" href="#NAME" title="NAME">
</map>

````sql

    on_obj_clause
             ::= 'ON' ( table | 'DIRECTORY' NAME )

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## system\_privilege: ##

![](diagram/system_privilege.png)

<map name="system_privilege.map">
<area shape="rect" coords="49,549,103,581" href="#NAME" title="NAME">
</map>

````sql

    system_privilege
             ::= 'ADMIN'
               | 'ALL'
               | ( 'ALTER' | 'CREATE' | 'DROP' ) 'ANY' ( 'INDEX' | 'MATERIALIZED'? 'VIEW' | 'TABLE' )
               | 'CREATE' ( 'MATERIALIZED'? 'VIEW' | 'TABLE' )
               | ( 'DELETE' | 'INSERT' | 'SELECT' | 'UPDATE' ) 'ANY' 'TABLE'
               | NAME

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## grantee\_revokee: ##

![](diagram/grantee_revokee.png)

<map name="grantee_revokee.map">
<area shape="rect" coords="49,1,103,33" href="#NAME" title="NAME">
</map>

````sql

    grantee_revokee
             ::= NAME
               | 'PUBLIC'

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

## grantee\_identified\_by: ##

![](diagram/grantee_identified_by.png)

<map name="grantee_identified_by.map">
<area shape="rect" coords="29,1,83,33" href="#NAME" title="NAME">
<area shape="rect" coords="281,1,345,33" href="#STRING" title="STRING">
</map>

````sql

    grantee_identified_by
             ::= NAME 'IDENTIFIED' 'BY' STRING

````

</p>
referenced by:

-   [grant\_def](#grant_def "grant_def")

</p>

## cursor\_def: ##

![](diagram/cursor_def.png)

<map name="cursor_def.map">
<area shape="rect" coords="125,1,183,33" href="#cursor" title="cursor">
<area shape="rect" coords="257,1,339,33" href="#query_exp" title="query_exp">
</map>

````sql

    cursor_def
             ::= 'CURSOR' cursor 'IS' query_exp

````

</p>
referenced by:

-   [sql](#sql "sql")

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

-   [table\_exp](#table_exp "table_exp")

</p>

## ordering\_spec: ##

![](diagram/ordering_spec.png)

<map name="ordering_spec.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    ordering_spec
             ::= scalar_exp ( 'ASC' | 'DESC' )?

````

</p>
referenced by:

-   [order\_by\_clause](#order_by_clause "order_by_clause")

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

-   [sql](#sql "sql")

</p>

## truncate\_table: ##

![](diagram/truncate_table.png)

<map name="truncate_table.map">
<area shape="rect" coords="221,1,269,33" href="#table" title="table">
</map>

````sql

    truncate_table
             ::= 'TRUNCATE' 'TABLE' table ( ( 'PRESERVE' | 'PURGE' ) 'MATERIALIZED' 'VIEW' 'LOG' )? ( ( 'DROP' | 'REUSE' ) 'STORAGE' )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## close\_statement: ##

![](diagram/close_statement.png)

<map name="close_statement.map">
<area shape="rect" coords="113,1,171,33" href="#cursor" title="cursor">
</map>

````sql

    close_statement
             ::= 'CLOSE' cursor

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
<area shape="rect" coords="197,1,287,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="555,1,613,33" href="#cursor" title="cursor">
<area shape="rect" coords="653,33,725,65" href="#returning" title="returning">
</map>

````sql

    delete_statement_positioned
             ::= 'DELETE' 'FROM' table_dblink 'WHERE' 'CURRENT' 'OF' cursor returning?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## delete\_statement\_searched: ##

![](diagram/delete_statement_searched.png)

<map name="delete_statement_searched.map">
<area shape="rect" coords="197,1,287,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="327,33,429,65" href="#where_clause" title="where_clause">
<area shape="rect" coords="489,33,561,65" href="#returning" title="returning">
</map>

````sql

    delete_statement_searched
             ::= 'DELETE' 'FROM' table_dblink where_clause? returning?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## fetch\_statement: ##

![](diagram/fetch_statement.png)

<map name="fetch_statement.map">
<area shape="rect" coords="111,1,169,33" href="#cursor" title="cursor">
<area shape="rect" coords="263,1,389,33" href="#target_commalist" title="target_commalist">
</map>

````sql

    fetch_statement
             ::= 'FETCH' cursor 'INTO' target_commalist

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## insert\_statement: ##

![](diagram/insert_statement.png)

<map name="insert_statement.map">
<area shape="rect" coords="195,1,313,33" href="#table_table_alias" title="table_table_alias">
<area shape="rect" coords="109,143,241,175" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="505,111,639,143" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="347,155,435,187" href="#query_spec" title="query_spec">
<area shape="rect" coords="765,143,837,175" href="#returning" title="returning">
</map>

````sql

    insert_statement
             ::= 'INSERT' 'INTO' table_table_alias ( ( '(' column_commalist ')' )? ( 'VALUES' '(' scalar_opt_as_exp ( ',' scalar_opt_as_exp )* ')' | query_spec ) returning? )?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## open\_statement: ##

![](diagram/open_statement.png)

<map name="open_statement.map">
<area shape="rect" coords="105,1,163,33" href="#cursor" title="cursor">
</map>

````sql

    open_statement
             ::= 'OPEN' cursor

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
<area shape="rect" coords="123,1,213,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="297,1,455,33" href="#assignment_commalist" title="assignment_commalist">
<area shape="rect" coords="723,1,781,33" href="#cursor" title="cursor">
<area shape="rect" coords="821,33,893,65" href="#returning" title="returning">
</map>

````sql

    update_statement_positioned
             ::= 'UPDATE' table_dblink 'SET' assignment_commalist 'WHERE' 'CURRENT' 'OF' cursor returning?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## assignment\_commalist: ##

![](diagram/assignment_commalist.png)

<map name="assignment_commalist.map">
<area shape="rect" coords="49,45,137,77" href="#assignment" title="assignment">
</map>

````sql

    assignment_commalist
             ::= assignment ( ',' assignment )*

````

</p>
referenced by:

-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

## assignment: ##

![](diagram/assignment.png)

<map name="assignment.map">
<area shape="rect" coords="29,1,91,33" href="#column" title="column">
<area shape="rect" coords="161,1,295,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

````sql

    assignment
             ::= column '=' scalar_opt_as_exp

````

</p>
referenced by:

-   [assignment\_commalist](#assignment_commalist "assignment_commalist")

</p>

## update\_statement\_searched: ##

![](diagram/update_statement_searched.png)

<map name="update_statement_searched.map">
<area shape="rect" coords="123,1,213,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="297,1,455,33" href="#assignment_commalist" title="assignment_commalist">
<area shape="rect" coords="495,33,597,65" href="#where_clause" title="where_clause">
<area shape="rect" coords="657,33,729,65" href="#returning" title="returning">
</map>

````sql

    update_statement_searched
             ::= 'UPDATE' table_dblink 'SET' assignment_commalist where_clause? returning?

````

</p>
referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

## target\_commalist: ##

![](diagram/target_commalist.png)

<map name="target_commalist.map">
<area shape="rect" coords="49,45,105,77" href="#target" title="target">
</map>

````sql

    target_commalist
             ::= target ( ',' target )*

````

</p>
referenced by:

-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [query\_spec](#query_spec "query_spec")

</p>

## target: ##

![](diagram/target.png)

<map name="target.map">
<area shape="rect" coords="49,1,103,33" href="#NAME" title="NAME">
<area shape="rect" coords="49,45,155,77" href="#parameter_ref" title="parameter_ref">
</map>

````sql

    target   ::= NAME
               | parameter_ref

````

</p>
referenced by:

-   [target\_commalist](#target_commalist "target_commalist")

</p>

## query\_exp: ##

![](diagram/query_exp.png)

<map name="query_exp.map">
<area shape="rect" coords="49,165,139,197" href="#query_term" title="query_term">
</map>

````sql

    query_exp
             ::= query_term ( ( 'UNION' 'ALL'? | 'INTERSECT' | 'MINUS' ) query_term )*

````

</p>
referenced by:

-   [cursor\_def](#cursor_def "cursor_def")
-   [query\_term](#query_term "query_term")
-   [select\_statement](#select_statement "select_statement")
-   [subquery](#subquery "subquery")

</p>

## returning: ##

![](diagram/returning.png)

<map name="returning.map">
<area shape="rect" coords="189,1,261,33" href="#selection" title="selection">
<area shape="rect" coords="355,1,427,33" href="#selection" title="selection">
</map>

````sql

    returning
             ::= ( 'RETURNING' | 'RETURN' ) selection 'INTO' selection

````

</p>
referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [insert\_statement](#insert_statement "insert_statement")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

## query\_term: ##

![](diagram/query_term.png)

<map name="query_term.map">
<area shape="rect" coords="49,1,137,33" href="#query_spec" title="query_spec">
<area shape="rect" coords="95,45,177,77" href="#query_exp" title="query_exp">
<area shape="rect" coords="263,77,315,109" href="#JSON" title="JSON">
</map>

````sql

    query_term
             ::= query_spec
               | '(' query_exp ')' JSON?

````

</p>
referenced by:

-   [join\_ref](#join_ref "join_ref")
-   [query\_exp](#query_exp "query_exp")
-   [table\_ref](#table_ref "table_ref")

</p>

## query\_spec: ##

![](diagram/query_spec.png)

<map name="query_spec.map">
<area shape="rect" coords="139,33,187,65" href="#HINT" title="HINT">
<area shape="rect" coords="373,1,445,33" href="#selection" title="selection">
<area shape="rect" coords="559,33,685,65" href="#target_commalist" title="target_commalist">
<area shape="rect" coords="725,1,803,33" href="#table_exp" title="table_exp">
</map>

````sql

    query_spec
             ::= 'SELECT' HINT? ( 'ALL' | 'DISTINCT' )? selection ( 'INTO' target_commalist )? table_exp

````

</p>
referenced by:

-   [insert\_statement](#insert_statement "insert_statement")
-   [query\_term](#query_term "query_term")
-   [view\_def](#view_def "view_def")

</p>

## HINT: ##

![](diagram/HINT.png)

````sql

    HINT     ::= '/*' [^\*/]* '*/'

````

</p>
referenced by:

-   [query\_spec](#query_spec "query_spec")

</p>

## selection: ##

![](diagram/selection.png)

<map name="selection.map">
<area shape="rect" coords="29,1,183,33" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    selection
             ::= select_field_commalist

````

</p>
referenced by:

-   [query\_spec](#query_spec "query_spec")
-   [returning](#returning "returning")

</p>

## select\_field: ##

![](diagram/select_field.png)

<map name="select_field.map">
<area shape="rect" coords="49,1,165,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="303,33,357,65" href="#NAME" title="NAME">
<area shape="rect" coords="49,109,183,141" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

````sql

    select_field
             ::= case_when_exp ( 'AS'? NAME )?
               | scalar_opt_as_exp
               | '*'

````

</p>
referenced by:

-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")

</p>

## select\_field\_commalist: ##

![](diagram/select_field_commalist.png)

<map name="select_field_commalist.map">
<area shape="rect" coords="49,45,135,77" href="#select_field" title="select_field">
</map>

````sql

    select_field_commalist
             ::= select_field ( ',' select_field )*

````

</p>
referenced by:

-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [selection](#selection "selection")

</p>

## case\_when\_exp: ##

![](diagram/case_when_exp.png)

<map name="case_when_exp.map">
<area shape="rect" coords="95,1,211,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="143,77,277,109" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="317,45,463,77" href="#case_when_then_list" title="case_when_then_list">
<area shape="rect" coords="575,77,709,109" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

````sql

    case_when_exp
             ::= '(' case_when_exp ')'
               | 'CASE' scalar_opt_as_exp? case_when_then_list ( 'ELSE' scalar_opt_as_exp )? 'END'

````

</p>
referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [fun\_arg](#fun_arg "fun_arg")
-   [select\_field](#select_field "select_field")

</p>

## case\_when\_then\_list: ##

![](diagram/case_when_then_list.png)

<map name="case_when_then_list.map">
<area shape="rect" coords="49,17,171,49" href="#case_when_then" title="case_when_then">
</map>

````sql

    case_when_then_list
             ::= case_when_then+

````

</p>
referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")

</p>

## case\_when\_then: ##

![](diagram/case_when_then.png)

<map name="case_when_then.map">
<area shape="rect" coords="109,1,229,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="323,1,457,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

````sql

    case_when_then
             ::= 'WHEN' search_condition 'THEN' scalar_opt_as_exp

````

</p>
referenced by:

-   [case\_when\_then\_list](#case_when_then_list "case_when_then_list")

</p>

## from\_column: ##

![](diagram/from_column.png)

<map name="from_column.map">
<area shape="rect" coords="49,1,121,33" href="#table_ref" title="table_ref">
<area shape="rect" coords="95,45,181,77" href="#join_clause" title="join_clause">
<area shape="rect" coords="49,89,135,121" href="#join_clause" title="join_clause">
</map>

````sql

    from_column
             ::= table_ref
               | '(' join_clause ')'
               | join_clause

````

</p>
referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

## table\_exp: ##

![](diagram/table_exp.png)

<map name="table_exp.map">
<area shape="rect" coords="129,17,229,49" href="#from_column" title="from_column">
<area shape="rect" coords="289,49,391,81" href="#where_clause" title="where_clause">
<area shape="rect" coords="451,49,623,81" href="#hierarchical_query_clause" title="hierarchical_query_clause">
<area shape="rect" coords="189,135,345,167" href="#column_ref_commalist" title="column_ref_commalist">
<area shape="rect" coords="499,135,619,167" href="#search_condition" title="search_condition">
<area shape="rect" coords="679,135,797,167" href="#order_by_clause" title="order_by_clause">
</map>

````sql

    table_exp
             ::= 'FROM' from_column+ where_clause? hierarchical_query_clause? ( 'GROUP' 'BY' column_ref_commalist )? ( 'HAVING' search_condition )? order_by_clause?

````

</p>
referenced by:

-   [query\_spec](#query_spec "query_spec")

</p>

## join: ##

![](diagram/join.png)

<map name="join.map">
<area shape="rect" coords="49,1,167,33" href="#inner_cross_join" title="inner_cross_join">
<area shape="rect" coords="49,45,131,77" href="#outer_join" title="outer_join">
</map>

````sql

    join     ::= inner_cross_join
               | outer_join

````

</p>
referenced by:

-   [join\_clause](#join_clause "join_clause")

</p>

## join\_clause: ##

![](diagram/join_clause.png)

<map name="join_clause.map">
<area shape="rect" coords="29,17,101,49" href="#table_ref" title="table_ref">
<area shape="rect" coords="141,17,183,49" href="#join" title="join">
</map>

````sql

    join_clause
             ::= table_ref join+

````

</p>
referenced by:

-   [from\_column](#from_column "from_column")

</p>

## inner\_cross\_join: ##

![](diagram/inner_cross_join.png)

<map name="inner_cross_join.map">
<area shape="rect" coords="243,1,309,33" href="#join_ref" title="join_ref">
<area shape="rect" coords="329,1,497,33" href="#join_on_or_using_clause" title="join_on_or_using_clause">
<area shape="rect" coords="387,77,453,109" href="#join_ref" title="join_ref">
</map>

````sql

    inner_cross_join
             ::= 'INNER'? 'JOIN' join_ref join_on_or_using_clause
               | ( 'CROSS' | 'NATURAL' 'INNER'? ) 'JOIN' join_ref

````

</p>
referenced by:

-   [join](#join "join")

</p>

## join\_on\_or\_using\_clause: ##

![](diagram/join_on_or_using_clause.png)

<map name="join_on_or_using_clause.map">
<area shape="rect" coords="109,1,229,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="179,45,333,77" href="#select_field_commalist" title="select_field_commalist">
</map>

````sql

    join_on_or_using_clause
             ::= 'ON' search_condition
               | 'USING' '(' select_field_commalist ')'

````

</p>
referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")

</p>

## outer\_join: ##

![](diagram/outer_join.png)

<map name="outer_join.map">
<area shape="rect" coords="49,33,203,65" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="387,1,503,33" href="#outer_join_type" title="outer_join_type">
<area shape="rect" coords="595,1,661,33" href="#join_ref" title="join_ref">
<area shape="rect" coords="701,33,855,65" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="681,119,849,151" href="#join_on_or_using_clause" title="join_on_or_using_clause">
</map>

````sql

    outer_join
             ::= query_partition_clause? 'NATURAL'? outer_join_type 'JOIN' join_ref query_partition_clause? join_on_or_using_clause?

````

</p>
referenced by:

-   [join](#join "join")

</p>

## query\_partition\_clause: ##

![](diagram/query_partition_clause.png)

<map name="query_partition_clause.map">
<area shape="rect" coords="269,1,423,33" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="223,45,377,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
</map>

````sql

    query_partition_clause
             ::= 'PARTITION' 'BY' ( '(' scalar_exp_commalist ')' | scalar_exp_commalist )

````

</p>
referenced by:

-   [outer\_join](#outer_join "outer_join")

</p>

## outer\_join\_type: ##

![](diagram/outer_join_type.png)

````sql

    outer_join_type
             ::= ( 'FULL' | 'LEFT' | 'RIGHT' ) 'OUTER'?

````

</p>
referenced by:

-   [outer\_join](#outer_join "outer_join")

</p>

## table\_ref: ##

![](diagram/table_ref.png)

<map name="table_ref.map">
<area shape="rect" coords="49,1,139,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="49,45,139,77" href="#query_term" title="query_term">
<area shape="rect" coords="179,77,233,109" href="#NAME" title="NAME">
</map>

````sql

    table_ref
             ::= table_dblink
               | query_term NAME?

````

</p>
referenced by:

-   [from\_column](#from_column "from_column")
-   [join\_clause](#join_clause "join_clause")

</p>

## join\_ref: ##

![](diagram/join_ref.png)

<map name="join_ref.map">
<area shape="rect" coords="49,1,139,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="49,45,139,77" href="#query_term" title="query_term">
<area shape="rect" coords="179,77,233,109" href="#NAME" title="NAME">
</map>

````sql

    join_ref ::= table_dblink
               | query_term NAME?

````

</p>
referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")

</p>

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

## where\_clause: ##

![](diagram/where_clause.png)

<map name="where_clause.map">
<area shape="rect" coords="117,1,237,33" href="#search_condition" title="search_condition">
</map>

````sql

    where_clause
             ::= 'WHERE' search_condition

````

</p>
referenced by:

-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [table\_exp](#table_exp "table_exp")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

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
             ::= ( search_condition ( 'AND' | 'OR' ) | 'NOT' ) search_condition
               | '(' search_condition ')'
               | predicate

````

</p>
referenced by:

-   [case\_when\_then](#case_when_then "case_when_then")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")
-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [search\_condition](#search_condition "search_condition")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [table\_exp](#table_exp "table_exp")
-   [where\_clause](#where_clause "where_clause")

</p>

## predicate: ##

![](diagram/predicate.png)

<map name="predicate.map">
<area shape="rect" coords="49,1,201,33" href="#comparison_predicate" title="comparison_predicate">
<area shape="rect" coords="49,45,183,77" href="#between_predicate" title="between_predicate">
<area shape="rect" coords="49,89,151,121" href="#like_predicate" title="like_predicate">
<area shape="rect" coords="49,133,143,165" href="#test_for_null" title="test_for_null">
<area shape="rect" coords="49,177,141,209" href="#in_predicate" title="in_predicate">
<area shape="rect" coords="49,221,193,253" href="#all_or_any_predicate" title="all_or_any_predicate">
<area shape="rect" coords="49,265,155,297" href="#existence_test" title="existence_test">
</map>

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

</p>
referenced by:

-   [search\_condition](#search_condition "search_condition")

</p>

## comparison\_predicate: ##

![](diagram/comparison_predicate.png)

<map name="comparison_predicate.map">
<area shape="rect" coords="49,1,183,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="69,45,153,77" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="193,89,295,121" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="153,133,237,165" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="277,177,379,209" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="439,45,523,77" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    comparison_predicate
             ::= scalar_opt_as_exp
               | ( scalar_exp ( '=' | COMPARISON ) 'PRIOR' | 'PRIOR' scalar_exp ( '=' | COMPARISON ) ) scalar_exp

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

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

</p>
referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [fun\_arg](#fun_arg "fun_arg")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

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
             ::= scalar_exp 'IS' 'NOT'? 'NULL'

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## in\_predicate: ##

![](diagram/in_predicate.png)

<map name="in_predicate.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="383,1,457,33" href="#subquery" title="subquery">
<area shape="rect" coords="383,45,537,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="317,89,401,121" href="#scalar_exp" title="scalar_exp">
</map>

````sql

    in_predicate
             ::= scalar_exp 'NOT'? 'IN' ( '(' ( subquery | scalar_exp_commalist ) ')' | scalar_exp )

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## all\_or\_any\_predicate: ##

![](diagram/all_or_any_predicate.png)

<map name="all_or_any_predicate.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="153,45,255,77" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="413,1,487,33" href="#subquery" title="subquery">
</map>

````sql

    all_or_any_predicate
             ::= scalar_exp ( '=' | COMPARISON ) ( 'ANY' | 'ALL' | 'SOME' ) subquery

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## existence\_test: ##

![](diagram/existence_test.png)

<map name="existence_test.map">
<area shape="rect" coords="117,1,191,33" href="#subquery" title="subquery">
</map>

````sql

    existence_test
             ::= 'EXISTS' subquery

````

</p>
referenced by:

-   [predicate](#predicate "predicate")

</p>

## table\_coll\_expr: ##

![](diagram/table_coll_expr.png)

<map name="table_coll_expr.map">
<area shape="rect" coords="29,1,85,33" href="#TABLE" title="TABLE">
<area shape="rect" coords="171,1,257,33" href="#column_ref" title="column_ref">
<area shape="rect" coords="171,45,261,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="171,89,245,121" href="#subquery" title="subquery">
</map>

````sql

    table_coll_expr
             ::= TABLE '(' ( column_ref | function_ref | subquery ) ')'

````

</p>
referenced by:

-   [table\_dblink](#table_dblink "table_dblink")

</p>

## subquery: ##

![](diagram/subquery.png)

<map name="subquery.map">
<area shape="rect" coords="29,1,111,33" href="#query_exp" title="query_exp">
</map>

````sql

    subquery ::= query_exp

````

</p>
referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [existence\_test](#existence_test "existence_test")
-   [fun\_arg](#fun_arg "fun_arg")
-   [in\_predicate](#in_predicate "in_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</p>

## scalar\_opt\_as\_exp: ##

![](diagram/scalar_opt_as_exp.png)

<map name="scalar_opt_as_exp.map">
<area shape="rect" coords="29,1,113,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="173,77,275,109" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="315,33,399,65" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="173,153,209,185" href="#AS" title="AS">
<area shape="rect" coords="249,121,303,153" href="#NAME" title="NAME">
</map>

````sql

    scalar_opt_as_exp
             ::= scalar_exp ( ( '=' | COMPARISON ) scalar_exp | AS? NAME )?

````

</p>
referenced by:

-   [assignment](#assignment "assignment")
-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [case\_when\_then](#case_when_then "case_when_then")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [insert\_statement](#insert_statement "insert_statement")
-   [scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
-   [select\_field](#select_field "select_field")

</p>

## scalar\_exp: ##

![](diagram/scalar_exp.png)

<map name="scalar_exp.map">
<area shape="rect" coords="49,45,161,77" href="#scalar_sub_exp" title="scalar_sub_exp">
</map>

````sql

    scalar_exp
             ::= scalar_sub_exp ( '||' scalar_sub_exp )*

````

</p>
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

</p>

## scalar\_sub\_exp: ##

![](diagram/scalar_sub_exp.png)

<map name="scalar_sub_exp.map">
<area shape="rect" coords="69,1,181,33" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="319,1,431,33" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="49,353,101,385" href="#atom" title="atom">
<area shape="rect" coords="49,397,123,429" href="#subquery" title="subquery">
<area shape="rect" coords="49,441,135,473" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,485,139,517" href="#function_ref" title="function_ref">
<area shape="rect" coords="95,529,207,561" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="293,561,345,593" href="#JSON" title="JSON">
</map>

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

</p>
referenced by:

-   [scalar\_exp](#scalar_exp "scalar_exp")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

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

## atom: ##

![](diagram/atom.png)

<map name="atom.map">
<area shape="rect" coords="49,1,155,33" href="#parameter_ref" title="parameter_ref">
<area shape="rect" coords="49,45,99,77" href="#literal" title="literal">
</map>

````sql

    atom     ::= parameter_ref
               | literal
               | 'USER'

````

</p>
referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [like\_predicate](#like_predicate "like_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

## parameter\_ref: ##

![](diagram/parameter_ref.png)

<map name="parameter_ref.map">
<area shape="rect" coords="29,1,111,33" href="#parameter" title="parameter">
<area shape="rect" coords="309,33,391,65" href="#parameter" title="parameter">
</map>

````sql

    parameter_ref
             ::= parameter ( 'INDICATOR'? parameter )?

````

</p>
referenced by:

-   [atom](#atom "atom")
-   [target](#target "target")

</p>

## function\_ref: ##

![](diagram/function_ref.png)

<map name="function_ref.map">
<area shape="rect" coords="49,35,103,67" href="#NAME" title="NAME">
<area shape="rect" coords="187,67,241,99" href="#NAME" title="NAME">
<area shape="rect" coords="325,99,379,131" href="#NAME" title="NAME">
<area shape="rect" coords="485,35,557,67" href="#fun_args" title="fun_args">
<area shape="rect" coords="211,175,283,207" href="#fun_args" title="fun_args">
<area shape="rect" coords="317,263,403,295" href="#column_ref" title="column_ref">
<area shape="rect" coords="277,307,361,339" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="663,1,715,33" href="#JSON" title="JSON">
</map>

````sql

    function_ref
             ::= ( NAME ( '.' NAME ( '.' NAME )? )? '(' fun_args ')' | 'FUNS' ( '(' ( fun_args | '*' | 'DISTINCT' column_ref | 'ALL' scalar_exp ) ')' )? ) JSON*

````

</p>
referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [procedure\_call](#procedure_call "procedure_call")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</p>

## fun\_args: ##

![](diagram/fun_args.png)

<map name="fun_args.map">
<area shape="rect" coords="49,45,115,77" href="#fun_arg" title="fun_arg">
</map>

````sql

    fun_args ::= fun_arg ( ',' fun_arg )*

````

</p>
referenced by:

-   [function\_ref](#function_ref "function_ref")

</p>

## fun\_arg: ##

![](diagram/fun_arg.png)

<map name="fun_arg.map">
<area shape="rect" coords="95,1,161,33" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="49,45,139,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="49,89,135,121" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,133,115,165" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="175,441,277,473" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="317,133,383,165" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="213,485,267,517" href="#NAME" title="NAME">
<area shape="rect" coords="139,529,205,561" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="49,661,101,693" href="#atom" title="atom">
<area shape="rect" coords="49,705,123,737" href="#subquery" title="subquery">
<area shape="rect" coords="49,749,165,781" href="#case_when_exp" title="case_when_exp">
</map>

````sql

    fun_arg  ::= '(' fun_arg ')'
               | function_ref
               | column_ref
               | fun_arg ( ( '+' | '-' | '*' | '/' | 'div' | '||' | '=' | COMPARISON ) fun_arg | 'AS' NAME )
               | ( '+' | '-' ) fun_arg
               | 'NULL'
               | atom
               | subquery
               | case_when_exp

````

</p>
referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [fun\_args](#fun_args "fun_args")

</p>

## literal: ##

![](diagram/literal.png)

<map name="literal.map">
<area shape="rect" coords="49,1,113,33" href="#STRING" title="STRING">
<area shape="rect" coords="49,45,115,77" href="#INTNUM" title="INTNUM">
<area shape="rect" coords="49,89,145,121" href="#APPROXNUM" title="APPROXNUM">
</map>

````sql

    literal  ::= STRING
               | INTNUM
               | APPROXNUM

````

</p>
referenced by:

-   [atom](#atom "atom")
-   [column\_def\_opt](#column_def_opt "column_def_opt")

</p>

## APPROXNUM: ##

![](diagram/APPROXNUM.png)

````sql

    APPROXNUM
             ::= ( '.' [0-9] | [0-9]+ '.'? ) [0-9]* ( [eE] [+#x2D]? [0-9]+ )? [fFdD]?

````

</p>
referenced by:

-   [literal](#literal "literal")

</p>

## table: ##

![](diagram/table.png)

<map name="table.map">
<area shape="rect" coords="49,1,103,33" href="#NAME" title="NAME">
<area shape="rect" coords="187,33,241,65" href="#NAME" title="NAME">
<area shape="rect" coords="49,77,131,109" href="#parameter" title="parameter">
<area shape="rect" coords="49,121,113,153" href="#STRING" title="STRING">
</map>

````sql

    table    ::= NAME ( '.' NAME )?
               | parameter
               | STRING

````

</p>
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

</p>

## table\_alias: ##

![](diagram/table_alias.png)

<map name="table_alias.map">
<area shape="rect" coords="69,1,123,33" href="#NAME" title="NAME">
<area shape="rect" coords="207,33,261,65" href="#NAME" title="NAME">
<area shape="rect" coords="69,77,151,109" href="#parameter" title="parameter">
<area shape="rect" coords="69,121,133,153" href="#STRING" title="STRING">
<area shape="rect" coords="321,1,375,33" href="#NAME" title="NAME">
<area shape="rect" coords="49,165,97,197" href="#table" title="table">
</map>

````sql

    table_alias
             ::= ( NAME ( '.' NAME )? | parameter | STRING ) NAME
               | table

````

</p>
referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [table\_dblink](#table_dblink "table_dblink")

</p>

## table\_dblink: ##

![](diagram/table_dblink.png)

<map name="table_dblink.map">
<area shape="rect" coords="69,1,123,33" href="#NAME" title="NAME">
<area shape="rect" coords="207,33,261,65" href="#NAME" title="NAME">
<area shape="rect" coords="69,77,151,109" href="#parameter" title="parameter">
<area shape="rect" coords="321,1,385,33" href="#DBLINK" title="DBLINK">
<area shape="rect" coords="425,33,479,65" href="#NAME" title="NAME">
<area shape="rect" coords="49,121,131,153" href="#table_alias" title="table_alias">
<area shape="rect" coords="49,165,159,197" href="#table_coll_expr" title="table_coll_expr">
</map>

````sql

    table_dblink
             ::= ( NAME ( '.' NAME )? | parameter ) DBLINK NAME?
               | table_alias
               | table_coll_expr

````

</p>
referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [join\_ref](#join_ref "join_ref")
-   [table\_ref](#table_ref "table_ref")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

## column\_ref: ##

![](diagram/column_ref.png)

<map name="column_ref.map">
<area shape="rect" coords="69,33,123,65" href="#NAME" title="NAME">
<area shape="rect" coords="207,65,261,97" href="#NAME" title="NAME">
<area shape="rect" coords="345,97,399,129" href="#NAME" title="NAME">
<area shape="rect" coords="479,1,531,33" href="#JSON" title="JSON">
<area shape="rect" coords="49,141,103,173" href="#NAME" title="NAME">
<area shape="rect" coords="207,173,261,205" href="#NAME" title="NAME">
<area shape="rect" coords="345,205,399,237" href="#NAME" title="NAME">
<area shape="rect" coords="207,281,261,313" href="#NAME" title="NAME">
</map>

````sql

    column_ref
             ::= ( NAME ( '.' NAME ( '.' NAME )? )? )? JSON
               | NAME ( ( '.' NAME ( '.' NAME )? )? ( '(' '+' ')' )? | '.' ( NAME '.' )? '*' )

````

</p>
referenced by:

-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [function\_ref](#function_ref "function_ref")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</p>

## data\_type: ##

![](diagram/data_type.png)

<map name="data_type.map">
<area shape="rect" coords="49,1,113,33" href="#STRING" title="STRING">
<area shape="rect" coords="49,45,103,77" href="#NAME" title="NAME">
<area shape="rect" coords="189,77,263,109" href="#sgn_num" title="sgn_num">
<area shape="rect" coords="347,109,421,141" href="#sgn_num" title="sgn_num">
</map>

````sql

    data_type
             ::= STRING
               | NAME ( '(' sgn_num ( ',' sgn_num )? ')' )?

````

</p>
referenced by:

-   [column\_def](#column_def "column_def")

</p>

## sgn\_num: ##

![](diagram/sgn_num.png)

<map name="sgn_num.map">
<area shape="rect" coords="115,1,181,33" href="#INTNUM" title="INTNUM">
</map>

````sql

    sgn_num  ::= '-'? INTNUM

````

</p>
referenced by:

-   [data\_type](#data_type "data_type")

</p>

## column: ##

![](diagram/column.png)

<map name="column.map">
<area shape="rect" coords="49,1,103,33" href="#NAME" title="NAME">
<area shape="rect" coords="49,45,113,77" href="#STRING" title="STRING">
</map>

````sql

    column   ::= NAME
               | STRING

````

</p>
referenced by:

-   [assignment](#assignment "assignment")
-   [column\_commalist](#column_commalist "column_commalist")
-   [column\_def](#column_def "column_def")

</p>

## cursor: ##

![](diagram/cursor.png)

<map name="cursor.map">
<area shape="rect" coords="29,1,83,33" href="#NAME" title="NAME">
</map>

````sql

    cursor   ::= NAME

````

</p>
referenced by:

-   [close\_statement](#close_statement "close_statement")
-   [cursor\_def](#cursor_def "cursor_def")
-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [open\_statement](#open_statement "open_statement")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</p>

## parameter: ##

![](diagram/parameter.png)

<map name="parameter.map">
<area shape="rect" coords="29,1,119,33" href="#PARAMETER" title="PARAMETER">
</map>

````sql

    parameter
             ::= PARAMETER

````

</p>
referenced by:

-   [parameter\_ref](#parameter_ref "parameter_ref")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")
-   [table\_dblink](#table_dblink "table_dblink")

</p>

## PARAMETER: ##

![](diagram/PARAMETER.png)

````sql

    PARAMETER
             ::= ':' [A-Za-z0-9_\.]+

````

</p>
referenced by:

-   [parameter](#parameter "parameter")

</p>

## when\_action: ##

![](diagram/when_action.png)

<map name="when_action.map">
<area shape="rect" coords="127,1,181,33" href="#NAME" title="NAME">
</map>

````sql

    when_action
             ::= 'GOTO' NAME
               | 'CONTINUE'

````

</p>
referenced by:

-   [sql](#sql "sql")

</p>

------------------------------------------------------------------------

  --- ----------------------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------
      <nobr class="signature">... generated by [Railroad Diagram Generator](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")</nobr>   [![](diagram/rr-1.48.1593.png)](http://www.bottlecaps.de/rr/ui "http://www.bottlecaps.de/rr/ui")
  --- ----------------------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------------------------------

</p>

