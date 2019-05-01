[plsql\_block\_sql\_list:]{#plsql_block_sql_list}

![](diagram/plsql_block_sql_list.png){width="189" height="81"}

<map name="plsql_block_sql_list.map">
<area shape="rect" coords="49,1,139,33" href="#plsql_block" title="plsql_block">
<area shape="rect" coords="49,45,113,77" href="#sql_list" title="sql_list">
</map>

no references

\

[plsql\_block:]{#plsql_block}

![](diagram/plsql_block.png){width="147" height="37"}

<map name="plsql_block.map">
<area shape="rect" coords="29,1,117,33" href="#plsql_body" title="plsql_body">
</map>

referenced by:

-   [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

</p>

\

[sql\_list:]{#sql_list}

![](diagram/sql_list.png){width="293" height="85"}

<map name="sql_list.map">
<area shape="rect" coords="49,17,87,49" href="#sql" title="sql">
<area shape="rect" coords="171,49,223,81" href="#extra" title="extra">
</map>

referenced by:

-   [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

</p>

\

[extra:]{#extra}

![](diagram/extra.png){width="157" height="37"}

<map name="extra.map">
<area shape="rect" coords="29,1,83,33" href="#NAME" title="NAME">
</map>

referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

\

[DBLINK:]{#DBLINK}

![](diagram/DBLINK.png){width="305" height="405"}

referenced by:

-   [identifier](#identifier "identifier")
-   [table\_dblink](#table_dblink "table_dblink")

</p>

\

[NAME:]{#NAME}

![](diagram/NAME.png){width="283" height="467"}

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

</p>

\

[sql:]{#sql}

![](diagram/sql.png){width="273" height="81"}

<map name="sql.map">
<area shape="rect" coords="49,1,223,33" href="#manipulative_statement" title="manipulative_statement">
<area shape="rect" coords="49,45,117,77" href="#schema" title="schema">
</map>

referenced by:

-   [sql\_list](#sql_list "sql_list")

</p>

\

[plsql\_body:]{#plsql_body}

![](diagram/plsql_body.png){width="423" height="37"}

<map name="plsql_body.map">
<area shape="rect" coords="113,1,281,33" href="#statement_pragma_list" title="statement_pragma_list">
</map>

referenced by:

-   [plsql\_block](#plsql_block "plsql_block")

</p>

\

[statement\_pragma\_list:]{#statement_pragma_list}

![](diagram/statement_pragma_list.png){width="241" height="53"}

<map name="statement_pragma_list.map">
<area shape="rect" coords="49,17,191,49" href="#statement_pragma" title="statement_pragma">
</map>

referenced by:

-   [plsql\_body](#plsql_body "plsql_body")

</p>

\

[statement\_pragma:]{#statement_pragma}

![](diagram/statement_pragma.png){width="511" height="741"}

<map name="statement_pragma.map">
<area shape="rect" coords="49,1,183,33" href="#assign_statement" title="assign_statement">
<area shape="rect" coords="49,45,175,77" href="#close_statement" title="close_statement">
<area shape="rect" coords="49,89,187,121" href="#commit_statement" title="commit_statement">
<area shape="rect" coords="49,133,137,165" href="#cursor_def" title="cursor_def">
<area shape="rect" coords="49,177,257,209" href="#delete_statement_positioned" title="delete_statement_positioned">
<area shape="rect" coords="49,221,249,253" href="#delete_statement_searched" title="delete_statement_searched">
<area shape="rect" coords="49,265,173,297" href="#fetch_statement" title="fetch_statement">
<area shape="rect" coords="49,309,145,341" href="#function_ref" title="function_ref">
<area shape="rect" coords="49,353,179,385" href="#insert_statement" title="insert_statement">
<area shape="rect" coords="49,397,175,429" href="#open_statement" title="open_statement">
<area shape="rect" coords="49,441,161,473" href="#procedure_call" title="procedure_call">
<area shape="rect" coords="49,485,191,517" href="#rollback_statement" title="rollback_statement">
<area shape="rect" coords="49,529,179,561" href="#select_statement" title="select_statement">
<area shape="rect" coords="49,573,261,605" href="#update_statement_positioned" title="update_statement_positioned">
<area shape="rect" coords="49,617,253,649" href="#update_statement_searched" title="update_statement_searched">
<area shape="rect" coords="361,661,461,693" href="#when_action" title="when_action">
</map>

referenced by:

-   [statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")

</p>

\

[assignment\_statement:]{#assignment_statement}

![](diagram/assignment_statement.png){width="375" height="37"}

<map name="assignment_statement.map">
<area shape="rect" coords="29,1,115,33" href="#parameter" title="parameter">
<area shape="rect" coords="189,1,345,33" href="#scalar_opt_as_exp_1" title="scalar_opt_as_exp_1">
</map>

no references

\

[procedure\_call:]{#procedure_call}

![](diagram/procedure_call.png){width="229" height="37"}

<map name="procedure_call.map">
<area shape="rect" coords="103,1,199,33" href="#function_ref" title="function_ref">
</map>

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[schema:]{#schema}

![](diagram/schema.png){width="695" height="69"}

<map name="schema.map">
<area shape="rect" coords="375,1,451,33" href="#identifier" title="identifier">
<area shape="rect" coords="491,33,645,65" href="#schema_element_list" title="schema_element_list">
</map>

referenced by:

-   [sql](#sql "sql")

</p>

\

[schema\_element\_list:]{#schema_element_list}

![](diagram/schema_element_list.png){width="227" height="53"}

<map name="schema_element_list.map">
<area shape="rect" coords="49,17,177,49" href="#schema_element" title="schema_element">
</map>

referenced by:

-   [schema](#schema "schema")

</p>

\

[schema\_element:]{#schema_element}

![](diagram/schema_element.png){width="227" height="125"}

<map name="schema_element.map">
<area shape="rect" coords="49,1,177,33" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="49,45,125,77" href="#view_def" title="view_def">
<area shape="rect" coords="49,89,131,121" href="#grant_def" title="grant_def">
</map>

referenced by:

-   [schema\_element\_list](#schema_element_list "schema_element_list")

</p>

\

[create\_role\_def:]{#create_role_def}

![](diagram/create_role_def.png){width="303" height="37"}

<map name="create_role_def.map">
<area shape="rect" coords="197,1,273,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[create\_table\_def:]{#create_table_def}

![](diagram/create_table_def.png){width="783" height="113"}

<map name="create_table_def.map">
<area shape="rect" coords="141,77,237,109" href="#create_opts" title="create_opts">
<area shape="rect" coords="359,45,411,77" href="#table" title="table">
<area shape="rect" coords="517,45,667,77" href="#base_table_element" title="base_table_element">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")

</p>

\

[create\_user\_def:]{#create_user_def}

![](diagram/create_user_def.png){width="571" height="69"}

<map name="create_user_def.map">
<area shape="rect" coords="197,1,273,33" href="#identifier" title="identifier">
<area shape="rect" coords="293,1,371,33" href="#identified" title="identified">
<area shape="rect" coords="411,33,521,65" href="#user_opts_list" title="user_opts_list">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[create\_index\_def:]{#create_index_def}

![](diagram/create_index_def.png){width="935" height="155"}

<map name="create_index_def.map">
<area shape="rect" coords="141,33,279,65" href="#create_index_opts" title="create_index_opts">
<area shape="rect" coords="423,33,521,65" href="#index_name" title="index_name">
<area shape="rect" coords="621,1,711,33" href="#table_alias" title="table_alias">
<area shape="rect" coords="751,33,891,65" href="#create_index_spec" title="create_index_spec">
<area shape="rect" coords="543,119,685,151" href="#create_index_norm" title="create_index_norm">
<area shape="rect" coords="745,119,885,151" href="#create_index_filter" title="create_index_filter">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[create\_index\_opts:]{#create_index_opts}

![](diagram/create_index_opts.png){width="187" height="169"}

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")

</p>

\

[index\_name:]{#index_name}

![](diagram/index_name.png){width="315" height="69"}

<map name="index_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [drop\_index\_def](#drop_index_def "drop_index_def")

</p>

\

[create\_index\_spec:]{#create_index_spec}

![](diagram/create_index_spec.png){width="333" height="37"}

<map name="create_index_spec.map">
<area shape="rect" coords="75,1,257,33" href="#create_index_spec_items" title="create_index_spec_items">
</map>

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")

</p>

\

[create\_index\_spec\_items:]{#create_index_spec_items}

![](diagram/create_index_spec_items.png){width="577" height="69"}

<map name="create_index_spec_items.map">
<area shape="rect" coords="29,17,221,49" href="#create_index_spec_column" title="create_index_spec_column">
<area shape="rect" coords="325,17,507,49" href="#create_index_spec_items" title="create_index_spec_items">
</map>

referenced by:

-   [create\_index\_spec](#create_index_spec "create_index_spec")
-   [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

</p>

\

[create\_index\_spec\_column:]{#create_index_spec_column}

![](diagram/create_index_spec_column.png){width="247" height="69"}

<map name="create_index_spec_column.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="145,33,197,65" href="#JSON" title="JSON">
</map>

referenced by:

-   [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

</p>

\

[JSON:]{#JSON}

![](diagram/JSON.png){width="337" height="229"}

referenced by:

-   [column\_ref](#column_ref "column_ref")
-   [create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
-   [function\_ref](#function_ref "function_ref")
-   [identifier](#identifier "identifier")
-   [query\_term](#query_term "query_term")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

\

[create\_index\_norm:]{#create_index_norm}

![](diagram/create_index_norm.png){width="243" height="37"}

<map name="create_index_norm.map">
<area shape="rect" coords="29,1,127,33" href="#NORM_WITH" title="NORM_WITH">
<area shape="rect" coords="147,1,213,33" href="#STRING" title="STRING">
</map>

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")

</p>

\

[STRING:]{#STRING}

![](diagram/STRING.png){width="739" height="571"}

referenced by:

-   [create\_index\_filter](#create_index_filter "create_index_filter")
-   [create\_index\_norm](#create_index_norm "create_index_norm")
-   [data\_type](#data_type "data_type")
-   [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
-   [literal](#literal "literal")

</p>

\

[create\_index\_filter:]{#create_index_filter}

![](diagram/create_index_filter.png){width="249" height="37"}

<map name="create_index_filter.map">
<area shape="rect" coords="29,1,133,33" href="#FILTER_WITH" title="FILTER_WITH">
<area shape="rect" coords="153,1,219,33" href="#STRING" title="STRING">
</map>

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")

</p>

\

[create\_opts:]{#create_opts}

![](diagram/create_opts.png){width="313" height="113"}

<map name="create_opts.map">
<area shape="rect" coords="49,1,131,33" href="#tbl_scope" title="tbl_scope">
<area shape="rect" coords="171,33,243,65" href="#tbl_type" title="tbl_type">
<area shape="rect" coords="49,77,121,109" href="#tbl_type" title="tbl_type">
</map>

referenced by:

-   [create\_table\_def](#create_table_def "create_table_def")

</p>

\

[tbl\_scope:]{#tbl_scope}

![](diagram/tbl_scope.png){width="181" height="125"}

referenced by:

-   [create\_opts](#create_opts "create_opts")

</p>

\

[tbl\_type:]{#tbl_type}

![](diagram/tbl_type.png){width="219" height="169"}

<map name="tbl_type.map">
<area shape="rect" coords="49,133,103,165" href="#NAME" title="NAME">
</map>

referenced by:

-   [create\_opts](#create_opts "create_opts")

</p>

\

[alter\_user\_def:]{#alter_user_def}

![](diagram/alter_user_def.png){width="521" height="125"}

<map name="alter_user_def.map">
<area shape="rect" coords="207,1,281,33" href="#user_list" title="user_list">
<area shape="rect" coords="301,1,405,33" href="#proxy_clause" title="proxy_clause">
<area shape="rect" coords="207,45,283,77" href="#identifier" title="identifier">
<area shape="rect" coords="323,45,399,77" href="#spec_list" title="spec_list">
<area shape="rect" coords="323,89,377,121" href="#NAME" title="NAME">
<area shape="rect" coords="397,89,451,121" href="#NAME" title="NAME">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[user\_list:]{#user_list}

![](diagram/user_list.png){width="175" height="81"}

<map name="user_list.map">
<area shape="rect" coords="49,45,125,77" href="#identifier" title="identifier">
</map>

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")

</p>

\

[proxy\_clause:]{#proxy_clause}

![](diagram/proxy_clause.png){width="637" height="81"}

<map name="proxy_clause.map">
<area shape="rect" coords="397,45,511,77" href="#db_user_proxy" title="db_user_proxy">
</map>

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")

</p>

\

[db\_user\_proxy:]{#db_user_proxy}

![](diagram/db_user_proxy.png){width="367" height="113"}

<map name="db_user_proxy.map">
<area shape="rect" coords="49,1,137,33" href="#proxy_with" title="proxy_with">
<area shape="rect" coords="177,33,297,65" href="#proxy_auth_req" title="proxy_auth_req">
<area shape="rect" coords="49,77,169,109" href="#proxy_auth_req" title="proxy_auth_req">
</map>

referenced by:

-   [proxy\_clause](#proxy_clause "proxy_clause")

</p>

\

[proxy\_with:]{#proxy_with}

![](diagram/proxy_with.png){width="519" height="113"}

<map name="proxy_with.map">
<area shape="rect" coords="399,45,469,77" href="#role_list" title="role_list">
</map>

referenced by:

-   [db\_user\_proxy](#db_user_proxy "db_user_proxy")

</p>

\

[proxy\_auth\_req:]{#proxy_auth_req}

![](diagram/proxy_auth_req.png){width="315" height="37"}

referenced by:

-   [db\_user\_proxy](#db_user_proxy "db_user_proxy")

</p>

\

[spec\_list:]{#spec_list}

![](diagram/spec_list.png){width="183" height="53"}

<map name="spec_list.map">
<area shape="rect" coords="49,17,133,49" href="#spec_item" title="spec_item">
</map>

referenced by:

-   [alter\_user\_def](#alter_user_def "alter_user_def")

</p>

\

[spec\_item:]{#spec_item}

![](diagram/spec_item.png){width="179" height="125"}

<map name="spec_item.map">
<area shape="rect" coords="49,1,127,33" href="#identified" title="identified">
<area shape="rect" coords="49,45,125,77" href="#user_opt" title="user_opt">
<area shape="rect" coords="49,89,129,121" href="#user_role" title="user_role">
</map>

referenced by:

-   [spec\_list](#spec_list "spec_list")

</p>

\

[user\_role:]{#user_role}

![](diagram/user_role.png){width="541" height="157"}

<map name="user_role.map">
<area shape="rect" coords="401,33,471,65" href="#role_list" title="role_list">
<area shape="rect" coords="225,77,279,109" href="#NONE" title="NONE">
<area shape="rect" coords="225,121,295,153" href="#role_list" title="role_list">
</map>

referenced by:

-   [spec\_item](#spec_item "spec_item")

</p>

\

[role\_list:]{#role_list}

![](diagram/role_list.png){width="153" height="81"}

<map name="role_list.map">
<area shape="rect" coords="49,45,103,77" href="#NAME" title="NAME">
</map>

referenced by:

-   [proxy\_with](#proxy_with "proxy_with")
-   [user\_role](#user_role "user_role")

</p>

\

[identified:]{#identified}

![](diagram/identified.png){width="503" height="157"}

<map name="identified.map">
<area shape="rect" coords="29,1,121,33" href="#IDENTIFIED" title="IDENTIFIED">
<area shape="rect" coords="181,45,279,77" href="#EXTERNALLY" title="EXTERNALLY">
<area shape="rect" coords="377,1,453,33" href="#identifier" title="identifier">
<area shape="rect" coords="351,121,427,153" href="#identifier" title="identifier">
</map>

referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")
-   [spec\_item](#spec_item "spec_item")

</p>

\

[user\_opts\_list:]{#user_opts_list}

![](diagram/user_opts_list.png){width="175" height="53"}

<map name="user_opts_list.map">
<area shape="rect" coords="49,17,125,49" href="#user_opt" title="user_opt">
</map>

referenced by:

-   [create\_user\_def](#create_user_def "create_user_def")

</p>

\

[user\_opt:]{#user_opt}

![](diagram/user_opt.png){width="505" height="169"}

<map name="user_opt.map">
<area shape="rect" coords="379,1,455,33" href="#identifier" title="identifier">
<area shape="rect" coords="49,133,133,165" href="#quota_list" title="quota_list">
</map>

referenced by:

-   [spec\_item](#spec_item "spec_item")
-   [user\_opts\_list](#user_opts_list "user_opts_list")

</p>

\

[quota\_list:]{#quota_list}

![](diagram/quota_list.png){width="155" height="53"}

<map name="quota_list.map">
<area shape="rect" coords="49,17,105,49" href="#quota" title="quota">
</map>

referenced by:

-   [user\_opt](#user_opt "user_opt")

</p>

\

[quota:]{#quota}

![](diagram/quota.png){width="547" height="113"}

<map name="quota.map">
<area shape="rect" coords="137,45,205,77" href="#INTNUM" title="INTNUM">
<area shape="rect" coords="245,77,321,109" href="#identifier" title="identifier">
<area shape="rect" coords="441,1,517,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [quota\_list](#quota_list "quota_list")

</p>

\

[INTNUM:]{#INTNUM}

![](diagram/INTNUM.png){width="161" height="53"}

referenced by:

-   [literal](#literal "literal")
-   [quota](#quota "quota")
-   [sgn\_num](#sgn_num "sgn_num")

</p>

\

[table\_list:]{#table_list}

![](diagram/table_list.png){width="151" height="81"}

<map name="table_list.map">
<area shape="rect" coords="49,45,101,77" href="#table" title="table">
</map>

referenced by:

-   [drop\_table\_def](#drop_table_def "drop_table_def")

</p>

\

[exists:]{#exists}

![](diagram/exists.png){width="183" height="37"}

referenced by:

-   [drop\_table\_def](#drop_table_def "drop_table_def")

</p>

\

[base\_table\_element\_commalist:]{#base_table_element_commalist}

![](diagram/base_table_element_commalist.png){width="249" height="81"}

<map name="base_table_element_commalist.map">
<area shape="rect" coords="49,45,199,77" href="#base_table_element" title="base_table_element">
</map>

no references

\

[base\_table\_element:]{#base_table_element}

![](diagram/base_table_element.png){width="251" height="81"}

<map name="base_table_element.map">
<area shape="rect" coords="49,1,141,33" href="#column_def" title="column_def">
<area shape="rect" coords="49,45,201,77" href="#table_constraint_def" title="table_constraint_def">
</map>

referenced by:

-   [base\_table\_element\_commalist](#base_table_element_commalist "base_table_element_commalist")
-   [create\_table\_def](#create_table_def "create_table_def")

</p>

\

[column\_def:]{#column_def}

![](diagram/column_def.png){width="409" height="71"}

<map name="column_def.map">
<area shape="rect" coords="29,35,93,67" href="#column" title="column">
<area shape="rect" coords="113,35,197,67" href="#data_type" title="data_type">
<area shape="rect" coords="237,1,359,33" href="#column_def_opt" title="column_def_opt">
</map>

referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

\

[column\_def\_list:]{#column_def_list}

![](diagram/column_def_list.png){width="221" height="53"}

<map name="column_def_list.map">
<area shape="rect" coords="49,17,171,49" href="#column_def_opt" title="column_def_opt">
</map>

no references

\

[column\_def\_opt:]{#column_def_opt}

![](diagram/column_def_opt.png){width="567" height="453"}

<map name="column_def_opt.map">
<area shape="rect" coords="169,121,265,153" href="#function_ref" title="function_ref">
<area shape="rect" coords="169,165,245,197" href="#identifier" title="identifier">
<area shape="rect" coords="169,209,225,241" href="#literal" title="literal">
<area shape="rect" coords="179,341,307,373" href="#search_condition" title="search_condition">
<area shape="rect" coords="177,385,229,417" href="#table" title="table">
<area shape="rect" coords="315,417,451,449" href="#column_commalist" title="column_commalist">
</map>

referenced by:

-   [column\_def](#column_def "column_def")
-   [column\_def\_list](#column_def_list "column_def_list")

</p>

\

[table\_constraint\_def:]{#table_constraint_def}

![](diagram/table_constraint_def.png){width="983" height="233"}

<map name="table_constraint_def.map">
<area shape="rect" coords="239,33,315,65" href="#identifier" title="identifier">
<area shape="rect" coords="515,1,651,33" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="199,121,327,153" href="#search_condition" title="search_condition">
<area shape="rect" coords="263,165,399,197" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="593,165,645,197" href="#table" title="table">
<area shape="rect" coords="731,197,867,229" href="#column_commalist" title="column_commalist">
</map>

referenced by:

-   [base\_table\_element](#base_table_element "base_table_element")

</p>

\

[column\_commalist:]{#column_commalist}

![](diagram/column_commalist.png){width="163" height="81"}

<map name="column_commalist.map">
<area shape="rect" coords="49,45,113,77" href="#column" title="column">
</map>

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [insert\_statement](#insert_statement "insert_statement")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [view\_def](#view_def "view_def")

</p>

\

[view\_def:]{#view_def}

![](diagram/view_def.png){width="733" height="155"}

<map name="view_def.map">
<area shape="rect" coords="199,1,251,33" href="#table" title="table">
<area shape="rect" coords="337,33,473,65" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="617,1,709,33" href="#query_spec" title="query_spec">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")

</p>

\

[grant\_def:]{#grant_def}

![](diagram/grant_def.png){width="1087" height="323"}

<map name="grant_def.map">
<area shape="rect" coords="83,155,203,187" href="#object_privilege" title="object_privilege">
<area shape="rect" coords="265,67,377,99" href="#on_obj_clause" title="on_obj_clause">
<area shape="rect" coords="475,67,635,99" href="#grantee_identified_by" title="grantee_identified_by">
<area shape="rect" coords="495,155,623,187" href="#grantee_revokee" title="grantee_revokee">
<area shape="rect" coords="83,287,211,319" href="#system_privilege" title="system_privilege">
<area shape="rect" coords="349,199,509,231" href="#grantee_identified_by" title="grantee_identified_by">
<area shape="rect" coords="369,287,497,319" href="#grantee_revokee" title="grantee_revokee">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [schema\_element](#schema_element "schema_element")

</p>

\

[revoke\_def:]{#revoke_def}

![](diagram/revoke_def.png){width="979" height="411"}

<map name="revoke_def.map">
<area shape="rect" coords="83,199,203,231" href="#object_privilege" title="object_privilege">
<area shape="rect" coords="265,111,377,143" href="#on_obj_clause" title="on_obj_clause">
<area shape="rect" coords="497,111,625,143" href="#grantee_revokee" title="grantee_revokee">
<area shape="rect" coords="83,375,211,407" href="#system_privilege" title="system_privilege">
<area shape="rect" coords="371,287,499,319" href="#grantee_revokee" title="grantee_revokee">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[grantee\_identified\_by:]{#grantee_identified_by}

![](diagram/grantee_identified_by.png){width="401" height="37"}

<map name="grantee_identified_by.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="305,1,371,33" href="#STRING" title="STRING">
</map>

referenced by:

-   [grant\_def](#grant_def "grant_def")

</p>

\

[grantee\_revokee:]{#grantee_revokee}

![](diagram/grantee_revokee.png){width="175" height="81"}

<map name="grantee_revokee.map">
<area shape="rect" coords="49,1,125,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [grantee\_revokee\_commalist](#grantee_revokee_commalist "grantee_revokee_commalist")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

\

[grantee\_revokee\_commalist:]{#grantee_revokee_commalist}

![](diagram/grantee_revokee_commalist.png){width="227" height="81"}

<map name="grantee_revokee_commalist.map">
<area shape="rect" coords="49,45,177,77" href="#grantee_revokee" title="grantee_revokee">
</map>

no references

\

[object\_privilege:]{#object_privilege}

![](diagram/object_privilege.png){width="207" height="389"}

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [object\_privilege\_list](#object_privilege_list "object_privilege_list")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

\

[object\_privilege\_list:]{#object_privilege_list}

![](diagram/object_privilege_list.png){width="219" height="81"}

<map name="object_privilege_list.map">
<area shape="rect" coords="49,45,169,77" href="#object_privilege" title="object_privilege">
</map>

no references

\

[object\_with\_grant\_option:]{#object_with_grant_option}

![](diagram/object_with_grant_option.png){width="373" height="81"}

no references

\

[object\_with\_revoke\_option:]{#object_with_revoke_option}

![](diagram/object_with_revoke_option.png){width="323" height="81"}

no references

\

[on\_obj\_clause:]{#on_obj_clause}

![](diagram/on_obj_clause.png){width="355" height="81"}

<map name="on_obj_clause.map">
<area shape="rect" coords="109,1,161,33" href="#table" title="table">
<area shape="rect" coords="229,45,305,77" href="#identifier" title="identifier">
</map>

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")

</p>

\

[system\_privilege:]{#system_privilege}

![](diagram/system_privilege.png){width="579" height="585"}

<map name="system_privilege.map">
<area shape="rect" coords="49,549,103,581" href="#NAME" title="NAME">
</map>

referenced by:

-   [grant\_def](#grant_def "grant_def")
-   [revoke\_def](#revoke_def "revoke_def")
-   [system\_privilege\_list](#system_privilege_list "system_privilege_list")

</p>

\

[system\_privilege\_list:]{#system_privilege_list}

![](diagram/system_privilege_list.png){width="227" height="81"}

<map name="system_privilege_list.map">
<area shape="rect" coords="49,45,177,77" href="#system_privilege" title="system_privilege">
</map>

no references

\

[system\_with\_grant\_option:]{#system_with_grant_option}

![](diagram/system_with_grant_option.png){width="363" height="81"}

no references

\

[cursor\_def:]{#cursor_def}

![](diagram/cursor_def.png){width="377" height="37"}

<map name="cursor_def.map">
<area shape="rect" coords="127,1,185,33" href="#cursor" title="cursor">
<area shape="rect" coords="261,1,347,33" href="#query_exp" title="query_exp">
</map>

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[order\_by\_clause:]{#order_by_clause}

![](diagram/order_by_clause.png){width="387" height="37"}

<map name="order_by_clause.map">
<area shape="rect" coords="175,1,357,33" href="#ordering_spec_commalist" title="ordering_spec_commalist">
</map>

referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

\

[ordering\_spec\_commalist:]{#ordering_spec_commalist}

![](diagram/ordering_spec_commalist.png){width="343" height="37"}

<map name="ordering_spec_commalist.map">
<area shape="rect" coords="29,1,139,33" href="#ordering_spec" title="ordering_spec">
<area shape="rect" coords="203,1,313,33" href="#ordering_spec" title="ordering_spec">
</map>

referenced by:

-   [order\_by\_clause](#order_by_clause "order_by_clause")

</p>

\

[ordering\_spec:]{#ordering_spec}

![](diagram/ordering_spec.png){width="285" height="69"}

<map name="ordering_spec.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="157,33,235,65" href="#asc_desc" title="asc_desc">
</map>

referenced by:

-   [ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

</p>

\

[asc\_desc:]{#asc_desc}

![](diagram/asc_desc.png){width="155" height="81"}

referenced by:

-   [ordering\_spec](#ordering_spec "ordering_spec")

</p>

\

[manipulative\_statement:]{#manipulative_statement}

![](diagram/manipulative_statement.png){width="311" height="1621"}

<map name="manipulative_statement.map">
<area shape="rect" coords="49,1,163,33" href="#alter_user_def" title="alter_user_def">
<area shape="rect" coords="49,45,179,77" href="#create_index_def" title="create_index_def">
<area shape="rect" coords="49,89,169,121" href="#create_role_def" title="create_role_def">
<area shape="rect" coords="49,133,177,165" href="#create_table_def" title="create_table_def">
<area shape="rect" coords="49,177,173,209" href="#create_user_def" title="create_user_def">
<area shape="rect" coords="49,221,257,253" href="#delete_statement_positioned" title="delete_statement_positioned">
<area shape="rect" coords="49,265,249,297" href="#delete_statement_searched" title="delete_statement_searched">
<area shape="rect" coords="49,309,177,341" href="#drop_cluster_def" title="drop_cluster_def">
<area shape="rect" coords="49,353,181,385" href="#drop_context_def" title="drop_context_def">
<area shape="rect" coords="49,397,193,429" href="#drop_database_def" title="drop_database_def">
<area shape="rect" coords="49,441,223,473" href="#drop_database_link_def" title="drop_database_link_def">
<area shape="rect" coords="49,485,189,517" href="#drop_directory_def" title="drop_directory_def">
<area shape="rect" coords="49,529,185,561" href="#drop_function_def" title="drop_function_def">
<area shape="rect" coords="49,573,169,605" href="#drop_index_def" title="drop_index_def">
<area shape="rect" coords="49,617,249,649" href="#drop_materialized_view_def" title="drop_materialized_view_def">
<area shape="rect" coords="49,661,187,693" href="#drop_package_def" title="drop_package_def">
<area shape="rect" coords="49,705,199,737" href="#drop_procedure_def" title="drop_procedure_def">
<area shape="rect" coords="49,749,173,781" href="#drop_profile_def" title="drop_profile_def">
<area shape="rect" coords="49,793,159,825" href="#drop_role_def" title="drop_role_def">
<area shape="rect" coords="49,837,195,869" href="#drop_sequence_def" title="drop_sequence_def">
<area shape="rect" coords="49,881,191,913" href="#drop_synonym_def" title="drop_synonym_def">
<area shape="rect" coords="49,925,167,957" href="#drop_table_def" title="drop_table_def">
<area shape="rect" coords="49,969,203,1001" href="#drop_tablespace_def" title="drop_tablespace_def">
<area shape="rect" coords="49,1013,177,1045" href="#drop_trigger_def" title="drop_trigger_def">
<area shape="rect" coords="49,1057,161,1089" href="#drop_type_def" title="drop_type_def">
<area shape="rect" coords="49,1101,201,1133" href="#drop_type_body_def" title="drop_type_body_def">
<area shape="rect" coords="49,1145,161,1177" href="#drop_user_def" title="drop_user_def">
<area shape="rect" coords="49,1189,163,1221" href="#drop_view_def" title="drop_view_def">
<area shape="rect" coords="49,1233,131,1265" href="#grant_def" title="grant_def">
<area shape="rect" coords="49,1277,179,1309" href="#insert_statement" title="insert_statement">
<area shape="rect" coords="49,1321,141,1353" href="#revoke_def" title="revoke_def">
<area shape="rect" coords="49,1365,179,1397" href="#select_statement" title="select_statement">
<area shape="rect" coords="49,1409,173,1441" href="#truncate_cluster" title="truncate_cluster">
<area shape="rect" coords="49,1453,163,1485" href="#truncate_table" title="truncate_table">
<area shape="rect" coords="49,1497,261,1529" href="#update_statement_positioned" title="update_statement_positioned">
<area shape="rect" coords="49,1541,253,1573" href="#update_statement_searched" title="update_statement_searched">
<area shape="rect" coords="49,1585,125,1617" href="#view_def" title="view_def">
</map>

referenced by:

-   [sql](#sql "sql")

</p>

\

[close\_statement:]{#close_statement}

![](diagram/close_statement.png){width="201" height="37"}

<map name="close_statement.map">
<area shape="rect" coords="113,1,171,33" href="#cursor" title="cursor">
</map>

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[commit\_statement:]{#commit_statement}

![](diagram/commit_statement.png){width="261" height="69"}

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[delete\_statement\_positioned:]{#delete_statement_positioned}

![](diagram/delete_statement_positioned.png){width="795" height="69"}

<map name="delete_statement_positioned.map">
<area shape="rect" coords="199,1,297,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="569,1,627,33" href="#cursor" title="cursor">
<area shape="rect" coords="667,33,745,65" href="#returning" title="returning">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[delete\_statement\_searched:]{#delete_statement_searched}

![](diagram/delete_statement_searched.png){width="631" height="69"}

<map name="delete_statement_searched.map">
<area shape="rect" coords="199,1,297,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="337,33,443,65" href="#where_clause" title="where_clause">
<area shape="rect" coords="503,33,581,65" href="#returning" title="returning">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[drop\_cluster\_def:]{#drop_cluster_def}

![](diagram/drop_cluster_def.png){width="581" height="69"}

<map name="drop_cluster_def.map">
<area shape="rect" coords="209,1,315,33" href="#cluster_name" title="cluster_name">
<area shape="rect" coords="355,33,531,65" href="#drop_cluster_extensions" title="drop_cluster_extensions">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_cluster\_extensions:]{#drop_cluster_extensions}

![](diagram/drop_cluster_extensions.png){width="535" height="69"}

referenced by:

-   [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")

</p>

\

[cluster\_name:]{#cluster_name}

![](diagram/cluster_name.png){width="315" height="69"}

<map name="cluster_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")
-   [truncate\_cluster](#truncate_cluster "truncate_cluster")

</p>

\

[drop\_context\_def:]{#drop_context_def}

![](diagram/drop_context_def.png){width="317" height="37"}

<map name="drop_context_def.map">
<area shape="rect" coords="211,1,287,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_database\_def:]{#drop_database_def}

![](diagram/drop_database_def.png){width="229" height="37"}

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_database\_link\_def:]{#drop_database_link_def}

![](diagram/drop_database_link_def.png){width="525" height="69"}

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_directory\_def:]{#drop_directory_def}

![](diagram/drop_directory_def.png){width="333" height="37"}

<map name="drop_directory_def.map">
<area shape="rect" coords="227,1,303,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_function\_def:]{#drop_function_def}

![](diagram/drop_function_def.png){width="363" height="37"}

<map name="drop_function_def.map">
<area shape="rect" coords="219,1,333,33" href="#function_name" title="function_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[function\_name:]{#function_name}

![](diagram/function_name.png){width="293" height="69"}

<map name="function_name.map">
<area shape="rect" coords="49,33,125,65" href="#identifier" title="identifier">
<area shape="rect" coords="209,1,263,33" href="#NAME" title="NAME">
</map>

referenced by:

-   [drop\_function\_def](#drop_function_def "drop_function_def")

</p>

\

[drop\_index\_def:]{#drop_index_def}

![](diagram/drop_index_def.png){width="779" height="113"}

<map name="drop_index_def.map">
<area shape="rect" coords="211,1,309,33" href="#index_name" title="index_name">
<area shape="rect" coords="429,33,481,65" href="#table" title="table">
<area shape="rect" coords="291,77,343,109" href="#table" title="table">
<area shape="rect" coords="561,33,729,65" href="#drop_index_extensions" title="drop_index_extensions">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_index\_extensions:]{#drop_index_extensions}

![](diagram/drop_index_extensions.png){width="643" height="321"}

referenced by:

-   [drop\_index\_def](#drop_index_def "drop_index_def")

</p>

\

[drop\_materialized\_view\_def:]{#drop_materialized_view_def}

![](diagram/drop_materialized_view_def.png){width="767" height="69"}

<map name="drop_materialized_view_def.map">
<area shape="rect" coords="327,1,505,33" href="#materialized_view_name" title="materialized_view_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[materialized\_view\_name:]{#materialized_view_name}

![](diagram/materialized_view_name.png){width="315" height="69"}

<map name="materialized_view_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

</p>

\

[drop\_package\_def:]{#drop_package_def}

![](diagram/drop_package_def.png){width="475" height="69"}

<map name="drop_package_def.map">
<area shape="rect" coords="329,1,445,33" href="#package_name" title="package_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[package\_name:]{#package_name}

![](diagram/package_name.png){width="315" height="69"}

<map name="package_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_package\_def](#drop_package_def "drop_package_def")

</p>

\

[drop\_procedure\_def:]{#drop_procedure_def}

![](diagram/drop_procedure_def.png){width="389" height="37"}

<map name="drop_procedure_def.map">
<area shape="rect" coords="231,1,359,33" href="#procedure_name" title="procedure_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[procedure\_name:]{#procedure_name}

![](diagram/procedure_name.png){width="315" height="69"}

<map name="procedure_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

</p>

\

[drop\_profile\_def:]{#drop_profile_def}

![](diagram/drop_profile_def.png){width="457" height="69"}

<map name="drop_profile_def.map">
<area shape="rect" coords="207,1,283,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_role\_def:]{#drop_role_def}

![](diagram/drop_role_def.png){width="289" height="37"}

<map name="drop_role_def.map">
<area shape="rect" coords="183,1,259,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_sequence\_def:]{#drop_sequence_def}

![](diagram/drop_sequence_def.png){width="373" height="37"}

<map name="drop_sequence_def.map">
<area shape="rect" coords="219,1,343,33" href="#sequence_name" title="sequence_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[sequence\_name:]{#sequence_name}

![](diagram/sequence_name.png){width="315" height="69"}

<map name="sequence_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

</p>

\

[drop\_synonym\_def:]{#drop_synonym_def}

![](diagram/drop_synonym_def.png){width="621" height="69"}

<map name="drop_synonym_def.map">
<area shape="rect" coords="345,1,465,33" href="#synonym_name" title="synonym_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[synonym\_name:]{#synonym_name}

![](diagram/synonym_name.png){width="315" height="69"}

<map name="synonym_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

</p>

\

[drop\_table\_def:]{#drop_table_def}

![](diagram/drop_table_def.png){width="775" height="69"}

<map name="drop_table_def.map">
<area shape="rect" coords="127,33,203,65" href="#identifier" title="identifier">
<area shape="rect" coords="345,33,401,65" href="#exists" title="exists">
<area shape="rect" coords="441,1,519,33" href="#table_list" title="table_list">
<area shape="rect" coords="559,33,725,65" href="#drop_table_extensions" title="drop_table_extensions">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_table\_extensions:]{#drop_table_extensions}

![](diagram/drop_table_extensions.png){width="449" height="113"}

referenced by:

-   [drop\_table\_def](#drop_table_def "drop_table_def")

</p>

\

[drop\_tablespace\_def:]{#drop_tablespace_def}

![](diagram/drop_tablespace_def.png){width="603" height="69"}

<map name="drop_tablespace_def.map">
<area shape="rect" coords="233,1,309,33" href="#identifier" title="identifier">
<area shape="rect" coords="349,33,553,65" href="#drop_tablespace_extensions" title="drop_tablespace_extensions">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_tablespace\_extensions:]{#drop_tablespace_extensions}

![](diagram/drop_tablespace_extensions.png){width="783" height="199"}

referenced by:

-   [drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

</p>

\

[drop\_trigger\_def:]{#drop_trigger_def}

![](diagram/drop_trigger_def.png){width="343" height="37"}

<map name="drop_trigger_def.map">
<area shape="rect" coords="207,1,313,33" href="#trigger_name" title="trigger_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[trigger\_name:]{#trigger_name}

![](diagram/trigger_name.png){width="315" height="69"}

<map name="trigger_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

</p>

\

[drop\_type\_def:]{#drop_type_def}

![](diagram/drop_type_def.png){width="451" height="113"}

<map name="drop_type_def.map">
<area shape="rect" coords="181,1,273,33" href="#type_name" title="type_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[type\_name:]{#type_name}

![](diagram/type_name.png){width="315" height="69"}

<map name="type_name.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="189,33,265,65" href="#identifier" title="identifier">
</map>

referenced by:

-   [drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")
-   [drop\_type\_def](#drop_type_def "drop_type_def")

</p>

\

[drop\_type\_body\_def:]{#drop_type_body_def}

![](diagram/drop_type_body_def.png){width="381" height="37"}

<map name="drop_type_body_def.map">
<area shape="rect" coords="259,1,351,33" href="#type_name" title="type_name">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_user\_def:]{#drop_user_def}

![](diagram/drop_user_def.png){width="433" height="69"}

<map name="drop_user_def.map">
<area shape="rect" coords="183,1,259,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[drop\_view\_def:]{#drop_view_def}

![](diagram/drop_view_def.png){width="551" height="69"}

<map name="drop_view_def.map">
<area shape="rect" coords="185,1,237,33" href="#table" title="table">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[fetch\_statement:]{#fetch_statement}

![](diagram/fetch_statement.png){width="425" height="37"}

<map name="fetch_statement.map">
<area shape="rect" coords="111,1,169,33" href="#cursor" title="cursor">
<area shape="rect" coords="265,1,395,33" href="#target_commalist" title="target_commalist">
</map>

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[insert\_statement:]{#insert_statement}

![](diagram/insert_statement.png){width="973" height="101"}

<map name="insert_statement.map">
<area shape="rect" coords="195,1,293,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="399,65,535,97" href="#column_commalist" title="column_commalist">
<area shape="rect" coords="621,33,785,65" href="#values_or_query_spec" title="values_or_query_spec">
<area shape="rect" coords="845,33,923,65" href="#returning" title="returning">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[values\_or\_query\_spec:]{#values_or_query_spec}

![](diagram/values_or_query_spec.png){width="491" height="125"}

<map name="values_or_query_spec.map">
<area shape="rect" coords="207,1,375,33" href="#insert_atom_commalist" title="insert_atom_commalist">
<area shape="rect" coords="115,45,207,77" href="#query_spec" title="query_spec">
<area shape="rect" coords="49,89,141,121" href="#query_spec" title="query_spec">
</map>

referenced by:

-   [insert\_statement](#insert_statement "insert_statement")

</p>

\

[insert\_atom\_commalist:]{#insert_atom_commalist}

![](diagram/insert_atom_commalist.png){width="195" height="81"}

<map name="insert_atom_commalist.map">
<area shape="rect" coords="49,45,145,77" href="#insert_atom" title="insert_atom">
</map>

referenced by:

-   [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")

</p>

\

[insert\_atom:]{#insert_atom}

![](diagram/insert_atom.png){width="199" height="37"}

<map name="insert_atom.map">
<area shape="rect" coords="29,1,169,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

referenced by:

-   [insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")

</p>

\

[open\_statement:]{#open_statement}

![](diagram/open_statement.png){width="195" height="37"}

<map name="open_statement.map">
<area shape="rect" coords="107,1,165,33" href="#cursor" title="cursor">
</map>

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[rollback\_statement:]{#rollback_statement}

![](diagram/rollback_statement.png){width="275" height="69"}

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[select\_statement:]{#select_statement}

![](diagram/select_statement.png){width="145" height="37"}

<map name="select_statement.map">
<area shape="rect" coords="29,1,115,33" href="#query_exp" title="query_exp">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[hint:]{#hint}

![](diagram/hint.png){width="109" height="37"}

<map name="hint.map">
<area shape="rect" coords="29,1,79,33" href="#HINT" title="HINT">
</map>

referenced by:

-   [query\_spec](#query_spec "query_spec")

</p>

\

[HINT:]{#HINT}

![](diagram/HINT.png){width="319" height="69"}

referenced by:

-   [hint](#hint "hint")

</p>

\

[all\_distinct:]{#all_distinct}

![](diagram/all_distinct.png){width="185" height="81"}

no references

\

[truncate\_cluster:]{#truncate_cluster}

![](diagram/truncate_cluster.png){width="507" height="69"}

<map name="truncate_cluster.map">
<area shape="rect" coords="243,1,349,33" href="#cluster_name" title="cluster_name">
<area shape="rect" coords="389,33,457,65" href="#storage" title="storage">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[truncate\_table:]{#truncate_table}

![](diagram/truncate_table.png){width="735" height="69"}

<map name="truncate_table.map">
<area shape="rect" coords="223,1,275,33" href="#table" title="table">
<area shape="rect" coords="315,33,413,65" href="#materialized" title="materialized">
<area shape="rect" coords="473,33,541,65" href="#storage" title="storage">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")

</p>

\

[materialized:]{#materialized}

![](diagram/materialized.png){width="477" height="81"}

referenced by:

-   [truncate\_table](#truncate_table "truncate_table")

</p>

\

[storage:]{#storage}

![](diagram/storage.png){width="365" height="113"}

referenced by:

-   [truncate\_cluster](#truncate_cluster "truncate_cluster")
-   [truncate\_table](#truncate_table "truncate_table")

</p>

\

[update\_statement\_positioned:]{#update_statement_positioned}

![](diagram/update_statement_positioned.png){width="969" height="69"}

<map name="update_statement_positioned.map">
<area shape="rect" coords="123,1,221,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="305,1,471,33" href="#assignment_commalist" title="assignment_commalist">
<area shape="rect" coords="743,1,801,33" href="#cursor" title="cursor">
<area shape="rect" coords="841,33,919,65" href="#returning" title="returning">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[assignment\_commalist:]{#assignment_commalist}

![](diagram/assignment_commalist.png){width="193" height="81"}

<map name="assignment_commalist.map">
<area shape="rect" coords="49,45,143,77" href="#assignment" title="assignment">
</map>

referenced by:

-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

\

[assignment:]{#assignment}

![](diagram/assignment.png){width="333" height="37"}

<map name="assignment.map">
<area shape="rect" coords="29,1,93,33" href="#column" title="column">
<area shape="rect" coords="163,1,303,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

referenced by:

-   [assignment\_commalist](#assignment_commalist "assignment_commalist")

</p>

\

[update\_statement\_searched:]{#update_statement_searched}

![](diagram/update_statement_searched.png){width="805" height="69"}

<map name="update_statement_searched.map">
<area shape="rect" coords="123,1,221,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="305,1,471,33" href="#assignment_commalist" title="assignment_commalist">
<area shape="rect" coords="511,33,617,65" href="#where_clause" title="where_clause">
<area shape="rect" coords="677,33,755,65" href="#returning" title="returning">
</map>

referenced by:

-   [manipulative\_statement](#manipulative_statement "manipulative_statement")
-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\

[target\_commalist:]{#target_commalist}

![](diagram/target_commalist.png){width="157" height="81"}

<map name="target_commalist.map">
<area shape="rect" coords="49,45,107,77" href="#target" title="target">
</map>

referenced by:

-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [into](#into "into")

</p>

\

[target:]{#target}

![](diagram/target.png){width="211" height="81"}

<map name="target.map">
<area shape="rect" coords="49,1,125,33" href="#identifier" title="identifier">
<area shape="rect" coords="49,45,161,77" href="#parameter_ref" title="parameter_ref">
</map>

referenced by:

-   [target\_commalist](#target_commalist "target_commalist")

</p>

\

[query\_exp:]{#query_exp}

![](diagram/query_exp.png){width="269" height="201"}

<map name="query_exp.map">
<area shape="rect" coords="49,165,143,197" href="#query_term" title="query_term">
</map>

referenced by:

-   [cursor\_def](#cursor_def "cursor_def")
-   [query\_term](#query_term "query_term")
-   [select\_statement](#select_statement "select_statement")
-   [subquery](#subquery "subquery")

</p>

\

[returning:]{#returning}

![](diagram/returning.png){width="467" height="81"}

<map name="returning.map">
<area shape="rect" coords="189,1,265,33" href="#selection" title="selection">
<area shape="rect" coords="361,1,437,33" href="#selection" title="selection">
</map>

referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [insert\_statement](#insert_statement "insert_statement")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

\

[query\_term:]{#query_term}

![](diagram/query_term.png){width="389" height="113"}

<map name="query_term.map">
<area shape="rect" coords="49,1,141,33" href="#query_spec" title="query_spec">
<area shape="rect" coords="95,45,181,77" href="#query_exp" title="query_exp">
<area shape="rect" coords="267,77,319,109" href="#JSON" title="JSON">
</map>

referenced by:

-   [join\_ref](#join_ref "join_ref")
-   [query\_exp](#query_exp "query_exp")
-   [table\_ref](#table_ref "table_ref")

</p>

\

[query\_spec:]{#query_spec}

![](diagram/query_spec.png){width="681" height="113"}

<map name="query_spec.map">
<area shape="rect" coords="139,33,183,65" href="#hint" title="hint">
<area shape="rect" coords="369,1,445,33" href="#selection" title="selection">
<area shape="rect" coords="485,33,529,65" href="#into" title="into">
<area shape="rect" coords="569,1,651,33" href="#table_exp" title="table_exp">
</map>

referenced by:

-   [query\_term](#query_term "query_term")
-   [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")
-   [view\_def](#view_def "view_def")

</p>

\

[into:]{#into}

![](diagram/into.png){width="265" height="37"}

<map name="into.map">
<area shape="rect" coords="105,1,235,33" href="#target_commalist" title="target_commalist">
</map>

referenced by:

-   [query\_spec](#query_spec "query_spec")

</p>

\

[selection:]{#selection}

![](diagram/selection.png){width="223" height="37"}

<map name="selection.map">
<area shape="rect" coords="29,1,193,33" href="#select_field_commalist" title="select_field_commalist">
</map>

referenced by:

-   [query\_spec](#query_spec "query_spec")
-   [returning](#returning "returning")

</p>

\

[select\_field:]{#select_field}

![](diagram/select_field.png){width="433" height="189"}

<map name="select_field.map">
<area shape="rect" coords="49,1,171,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="309,33,363,65" href="#NAME" title="NAME">
<area shape="rect" coords="49,109,189,141" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

referenced by:

-   [select\_field\_commalist](#select_field_commalist "select_field_commalist")

</p>

\

[select\_field\_commalist:]{#select_field_commalist}

![](diagram/select_field_commalist.png){width="191" height="81"}

<map name="select_field_commalist.map">
<area shape="rect" coords="49,45,141,77" href="#select_field" title="select_field">
</map>

referenced by:

-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [selection](#selection "selection")

</p>

\

[case\_when\_opt\_as\_exp:]{#case_when_opt_as_exp}

![](diagram/case_when_opt_as_exp.png){width="393" height="101"}

<map name="case_when_opt_as_exp.map">
<area shape="rect" coords="29,1,151,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="289,33,343,65" href="#NAME" title="NAME">
</map>

no references

\

[case\_when\_exp:]{#case_when_exp}

![](diagram/case_when_exp.png){width="703" height="113"}

<map name="case_when_exp.map">
<area shape="rect" coords="95,1,217,33" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="145,77,285,109" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="325,45,479,77" href="#case_when_then_list" title="case_when_then_list">
<area shape="rect" coords="519,77,565,109" href="#else" title="else">
</map>

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")
-   [fun\_arg](#fun_arg "fun_arg")
-   [select\_field](#select_field "select_field")

</p>

\

[case\_when\_then\_list:]{#case_when_then_list}

![](diagram/case_when_then_list.png){width="227" height="53"}

<map name="case_when_then_list.map">
<area shape="rect" coords="49,17,177,49" href="#case_when_then" title="case_when_then">
</map>

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")

</p>

\

[case\_when\_then:]{#case_when_then}

![](diagram/case_when_then.png){width="505" height="37"}

<map name="case_when_then.map">
<area shape="rect" coords="111,1,239,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="335,1,475,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

referenced by:

-   [case\_when\_then\_list](#case_when_then_list "case_when_then_list")

</p>

\

[else:]{#else}

![](diagram/else.png){width="271" height="37"}

<map name="else.map">
<area shape="rect" coords="101,1,241,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

referenced by:

-   [case\_when\_exp](#case_when_exp "case_when_exp")

</p>

\

[table\_exp:]{#table_exp}

![](diagram/table_exp.png){width="917" height="155"}

<map name="table_exp.map">
<area shape="rect" coords="29,1,125,33" href="#from_clause" title="from_clause">
<area shape="rect" coords="165,33,271,65" href="#where_clause" title="where_clause">
<area shape="rect" coords="331,33,515,65" href="#hierarchical_query_clause" title="hierarchical_query_clause">
<area shape="rect" coords="575,33,703,65" href="#group_by_clause" title="group_by_clause">
<area shape="rect" coords="763,33,873,65" href="#having_clause" title="having_clause">
<area shape="rect" coords="741,119,867,151" href="#order_by_clause" title="order_by_clause">
</map>

referenced by:

-   [query\_spec](#query_spec "query_spec")

</p>

\

[from\_clause:]{#from_clause}

![](diagram/from_clause.png){width="313" height="37"}

<map name="from_clause.map">
<area shape="rect" coords="109,1,283,33" href="#from_column_commalist" title="from_column_commalist">
</map>

referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

\

[from\_column:]{#from_column}

![](diagram/from_column.png){width="283" height="125"}

<map name="from_column.map">
<area shape="rect" coords="49,1,127,33" href="#table_ref" title="table_ref">
<area shape="rect" coords="95,45,187,77" href="#join_clause" title="join_clause">
<area shape="rect" coords="49,89,141,121" href="#join_clause" title="join_clause">
</map>

referenced by:

-   [from\_column\_commalist](#from_column_commalist "from_column_commalist")

</p>

\

[from\_column\_commalist:]{#from_column_commalist}

![](diagram/from_column_commalist.png){width="201" height="81"}

<map name="from_column_commalist.map">
<area shape="rect" coords="49,45,151,77" href="#from_column" title="from_column">
</map>

referenced by:

-   [from\_clause](#from_clause "from_clause")

</p>

\

[join\_clause:]{#join_clause}

![](diagram/join_clause.png){width="227" height="37"}

<map name="join_clause.map">
<area shape="rect" coords="29,1,107,33" href="#table_ref" title="table_ref">
<area shape="rect" coords="127,1,197,33" href="#join_list" title="join_list">
</map>

referenced by:

-   [from\_column](#from_column "from_column")

</p>

\

[join:]{#join}

![](diagram/join.png){width="223" height="81"}

<map name="join.map">
<area shape="rect" coords="49,1,173,33" href="#inner_cross_join" title="inner_cross_join">
<area shape="rect" coords="49,45,135,77" href="#outer_join" title="outer_join">
</map>

referenced by:

-   [join\_list](#join_list "join_list")

</p>

\

[join\_list:]{#join_list}

![](diagram/join_list.png){width="141" height="53"}

<map name="join_list.map">
<area shape="rect" coords="49,17,91,49" href="#join" title="join">
</map>

referenced by:

-   [join\_clause](#join_clause "join_clause")

</p>

\

[inner\_cross\_join:]{#inner_cross_join}

![](diagram/inner_cross_join.png){width="563" height="189"}

<map name="inner_cross_join.map">
<area shape="rect" coords="247,1,315,33" href="#join_ref" title="join_ref">
<area shape="rect" coords="335,1,513,33" href="#join_on_or_using_clause" title="join_on_or_using_clause">
<area shape="rect" coords="391,77,459,109" href="#join_ref" title="join_ref">
</map>

referenced by:

-   [join](#join "join")

</p>

\

[join\_on\_or\_using\_clause:]{#join_on_or_using_clause}

![](diagram/join_on_or_using_clause.png){width="439" height="81"}

<map name="join_on_or_using_clause.map">
<area shape="rect" coords="109,1,237,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="179,45,343,77" href="#select_field_commalist" title="select_field_commalist">
</map>

referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")

</p>

\

[outer\_join:]{#outer_join}

![](diagram/outer_join.png){width="933" height="155"}

<map name="outer_join.map">
<area shape="rect" coords="49,33,215,65" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="399,1,521,33" href="#outer_join_type" title="outer_join_type">
<area shape="rect" coords="615,1,683,33" href="#join_ref" title="join_ref">
<area shape="rect" coords="723,33,889,65" href="#query_partition_clause" title="query_partition_clause">
<area shape="rect" coords="705,119,883,151" href="#join_on_or_using_clause" title="join_on_or_using_clause">
</map>

referenced by:

-   [join](#join "join")

</p>

\

[query\_partition\_clause:]{#query_partition_clause}

![](diagram/query_partition_clause.png){width="527" height="81"}

<map name="query_partition_clause.map">
<area shape="rect" coords="271,1,431,33" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="225,45,385,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
</map>

referenced by:

-   [outer\_join](#outer_join "outer_join")

</p>

\

[outer\_join\_type:]{#outer_join_type}

![](diagram/outer_join_type.png){width="289" height="125"}

referenced by:

-   [outer\_join](#outer_join "outer_join")

</p>

\

[table\_ref:]{#table_ref}

![](diagram/table_ref.png){width="307" height="113"}

<map name="table_ref.map">
<area shape="rect" coords="49,1,147,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="49,45,143,77" href="#query_term" title="query_term">
<area shape="rect" coords="183,77,237,109" href="#NAME" title="NAME">
</map>

referenced by:

-   [from\_column](#from_column "from_column")
-   [join\_clause](#join_clause "join_clause")

</p>

\

[join\_ref:]{#join_ref}

![](diagram/join_ref.png){width="307" height="113"}

<map name="join_ref.map">
<area shape="rect" coords="49,1,147,33" href="#table_dblink" title="table_dblink">
<area shape="rect" coords="49,45,143,77" href="#query_term" title="query_term">
<area shape="rect" coords="183,77,237,109" href="#NAME" title="NAME">
</map>

referenced by:

-   [inner\_cross\_join](#inner_cross_join "inner_cross_join")
-   [outer\_join](#outer_join "outer_join")

</p>

\

[hierarchical\_query\_clause:]{#hierarchical_query_clause}

![](diagram/hierarchical_query_clause.png){width="845" height="145"}

<map name="hierarchical_query_clause.map">
<area shape="rect" coords="211,1,339,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="357,77,485,109" href="#search_condition" title="search_condition">
<area shape="rect" coords="687,1,815,33" href="#search_condition" title="search_condition">
</map>

referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

\

[where\_clause:]{#where_clause}

![](diagram/where_clause.png){width="277" height="37"}

<map name="where_clause.map">
<area shape="rect" coords="119,1,247,33" href="#search_condition" title="search_condition">
</map>

referenced by:

-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [table\_exp](#table_exp "table_exp")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

\

[group\_by\_clause:]{#group_by_clause}

![](diagram/group_by_clause.png){width="367" height="37"}

<map name="group_by_clause.map">
<area shape="rect" coords="175,1,337,33" href="#column_ref_commalist" title="column_ref_commalist">
</map>

referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

\

[column\_ref\_commalist:]{#column_ref_commalist}

![](diagram/column_ref_commalist.png){width="235" height="125"}

<map name="column_ref_commalist.map">
<area shape="rect" coords="69,45,159,77" href="#column_ref" title="column_ref">
<area shape="rect" coords="69,89,165,121" href="#function_ref" title="function_ref">
</map>

referenced by:

-   [group\_by\_clause](#group_by_clause "group_by_clause")

</p>

\

[having\_clause:]{#having_clause}

![](diagram/having_clause.png){width="281" height="37"}

<map name="having_clause.map">
<area shape="rect" coords="123,1,251,33" href="#search_condition" title="search_condition">
</map>

referenced by:

-   [table\_exp](#table_exp "table_exp")

</p>

\

[search\_condition:]{#search_condition}

![](diagram/search_condition.png){width="523" height="213"}

<map name="search_condition.map">
<area shape="rect" coords="69,1,197,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="345,1,473,33" href="#search_condition" title="search_condition">
<area shape="rect" coords="95,133,223,165" href="#search_condition" title="search_condition">
<area shape="rect" coords="49,177,129,209" href="#predicate" title="predicate">
</map>

referenced by:

-   [case\_when\_then](#case_when_then "case_when_then")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [having\_clause](#having_clause "having_clause")
-   [hierarchical\_query\_clause](#hierarchical_query_clause "hierarchical_query_clause")
-   [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
-   [search\_condition](#search_condition "search_condition")
-   [table\_constraint\_def](#table_constraint_def "table_constraint_def")
-   [where\_clause](#where_clause "where_clause")

</p>

\

[predicate:]{#predicate}

![](diagram/predicate.png){width="259" height="301"}

<map name="predicate.map">
<area shape="rect" coords="49,1,209,33" href="#comparison_predicate" title="comparison_predicate">
<area shape="rect" coords="49,45,191,77" href="#between_predicate" title="between_predicate">
<area shape="rect" coords="49,89,157,121" href="#like_predicate" title="like_predicate">
<area shape="rect" coords="49,133,149,165" href="#test_for_null" title="test_for_null">
<area shape="rect" coords="49,177,147,209" href="#in_predicate" title="in_predicate">
<area shape="rect" coords="49,221,203,253" href="#all_or_any_predicate" title="all_or_any_predicate">
<area shape="rect" coords="49,265,163,297" href="#existence_test" title="existence_test">
</map>

referenced by:

-   [search\_condition](#search_condition "search_condition")

</p>

\

[comparison\_predicate:]{#comparison_predicate}

![](diagram/comparison_predicate.png){width="583" height="213"}

<map name="comparison_predicate.map">
<area shape="rect" coords="49,1,189,33" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
<area shape="rect" coords="69,45,157,77" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="197,89,301,121" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="153,133,241,165" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="281,177,385,209" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="445,45,533,77" href="#scalar_exp" title="scalar_exp">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[COMPARISON:]{#COMPARISON}

![](diagram/COMPARISON.png){width="139" height="301"}

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [fun\_arg](#fun_arg "fun_arg")
-   [identifier](#identifier "identifier")
-   [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

</p>

\

[between\_predicate:]{#between_predicate}

![](diagram/between_predicate.png){width="595" height="81"}

<map name="between_predicate.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="157,45,261,77" href="#not_between" title="not_between">
<area shape="rect" coords="301,1,389,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="477,1,565,33" href="#scalar_exp" title="scalar_exp">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[not\_between:]{#not_between}

![](diagram/not_between.png){width="213" height="37"}

referenced by:

-   [between\_predicate](#between_predicate "between_predicate")

</p>

\

[like\_predicate:]{#like_predicate}

![](diagram/like_predicate.png){width="509" height="81"}

<map name="like_predicate.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="157,45,227,77" href="#not_like" title="not_like">
<area shape="rect" coords="267,1,355,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="395,33,459,65" href="#escape" title="escape">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[not\_like:]{#not_like}

![](diagram/not_like.png){width="179" height="37"}

referenced by:

-   [like\_predicate](#like_predicate "like_predicate")

</p>

\

[escape:]{#escape}

![](diagram/escape.png){width="203" height="37"}

<map name="escape.map">
<area shape="rect" coords="121,1,173,33" href="#atom" title="atom">
</map>

referenced by:

-   [like\_predicate](#like_predicate "like_predicate")

</p>

\

[test\_for\_null:]{#test_for_null}

![](diagram/test_for_null.png){width="297" height="81"}

<map name="test_for_null.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="157,1,217,33" href="#is_null" title="is_null">
<area shape="rect" coords="157,45,247,77" href="#is_not_null" title="is_not_null">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[is\_not\_null:]{#is_not_null}

![](diagram/is_not_null.png){width="239" height="37"}

referenced by:

-   [test\_for\_null](#test_for_null "test_for_null")

</p>

\

[is\_null:]{#is_null}

![](diagram/is_null.png){width="171" height="37"}

referenced by:

-   [test\_for\_null](#test_for_null "test_for_null")

</p>

\

[in\_predicate:]{#in_predicate}

![](diagram/in_predicate.png){width="619" height="125"}

<map name="in_predicate.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="157,45,217,77" href="#not_in" title="not_in">
<area shape="rect" coords="343,1,421,33" href="#subquery" title="subquery">
<area shape="rect" coords="343,45,503,77" href="#scalar_exp_commalist" title="scalar_exp_commalist">
<area shape="rect" coords="277,89,365,121" href="#scalar_exp" title="scalar_exp">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[not\_in:]{#not_in}

![](diagram/not_in.png){width="163" height="37"}

referenced by:

-   [in\_predicate](#in_predicate "in_predicate")

</p>

\

[all\_or\_any\_predicate:]{#all_or_any_predicate}

![](diagram/all_or_any_predicate.png){width="537" height="81"}

<map name="all_or_any_predicate.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="157,45,261,77" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="301,1,409,33" href="#any_all_some" title="any_all_some">
<area shape="rect" coords="429,1,507,33" href="#subquery" title="subquery">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[any\_all\_some:]{#any_all_some}

![](diagram/any_all_some.png){width="159" height="125"}

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

</p>

\

[existence\_test:]{#existence_test}

![](diagram/existence_test.png){width="227" height="37"}

<map name="existence_test.map">
<area shape="rect" coords="119,1,197,33" href="#subquery" title="subquery">
</map>

referenced by:

-   [predicate](#predicate "predicate")

</p>

\

[table\_coll\_expr:]{#table_coll_expr}

![](diagram/table_coll_expr.png){width="365" height="125"}

<map name="table_coll_expr.map">
<area shape="rect" coords="29,1,87,33" href="#TABLE" title="TABLE">
<area shape="rect" coords="173,1,263,33" href="#column_ref" title="column_ref">
<area shape="rect" coords="173,45,269,77" href="#function_ref" title="function_ref">
<area shape="rect" coords="173,89,251,121" href="#subquery" title="subquery">
</map>

referenced by:

-   [table\_dblink](#table_dblink "table_dblink")

</p>

\

[subquery:]{#subquery}

![](diagram/subquery.png){width="145" height="37"}

<map name="subquery.map">
<area shape="rect" coords="29,1,115,33" href="#query_exp" title="query_exp">
</map>

referenced by:

-   [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
-   [existence\_test](#existence_test "existence_test")
-   [fun\_arg](#fun_arg "fun_arg")
-   [in\_predicate](#in_predicate "in_predicate")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</p>

\

[scalar\_opt\_as\_exp\_1:]{#scalar_opt_as_exp_1}

![](diagram/scalar_opt_as_exp_1.png){width="459" height="189"}

<map name="scalar_opt_as_exp_1.map">
<area shape="rect" coords="29,1,117,33" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="177,77,281,109" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="321,33,409,65" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="177,153,213,185" href="#AS" title="AS">
<area shape="rect" coords="253,121,307,153" href="#NAME" title="NAME">
</map>

referenced by:

-   [assignment\_statement](#assignment_statement "assignment_statement")
-   [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

</p>

\

[scalar\_opt\_as\_exp:]{#scalar_opt_as_exp}

![](diagram/scalar_opt_as_exp.png){width="255" height="81"}

<map name="scalar_opt_as_exp.map">
<area shape="rect" coords="49,1,205,33" href="#scalar_opt_as_exp_1" title="scalar_opt_as_exp_1">
<area shape="rect" coords="49,45,205,77" href="#scalar_opt_as_exp_2" title="scalar_opt_as_exp_2">
</map>

referenced by:

-   [assignment](#assignment "assignment")
-   [case\_when\_exp](#case_when_exp "case_when_exp")
-   [case\_when\_then](#case_when_then "case_when_then")
-   [comparison\_predicate](#comparison_predicate "comparison_predicate")
-   [else](#else "else")
-   [insert\_atom](#insert_atom "insert_atom")
-   [scalar\_exp\_commalist](#scalar_exp_commalist "scalar_exp_commalist")
-   [select\_field](#select_field "select_field")

</p>

\

[scalar\_exp:]{#scalar_exp}

![](diagram/scalar_exp.png){width="219" height="81"}

<map name="scalar_exp.map">
<area shape="rect" coords="49,45,169,77" href="#scalar_sub_exp" title="scalar_sub_exp">
</map>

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

</p>

\

[scalar\_sub\_exp:]{#scalar_sub_exp}

![](diagram/scalar_sub_exp.png){width="499" height="553"}

<map name="scalar_sub_exp.map">
<area shape="rect" coords="69,1,189,33" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="69,221,239,253" href="#unary_add_or_subtract" title="unary_add_or_subtract">
<area shape="rect" coords="329,1,449,33" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="49,309,101,341" href="#atom" title="atom">
<area shape="rect" coords="49,353,127,385" href="#subquery" title="subquery">
<area shape="rect" coords="49,397,139,429" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,441,145,473" href="#function_ref" title="function_ref">
<area shape="rect" coords="95,485,215,517" href="#scalar_sub_exp" title="scalar_sub_exp">
<area shape="rect" coords="301,517,353,549" href="#JSON" title="JSON">
</map>

referenced by:

-   [scalar\_exp](#scalar_exp "scalar_exp")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

\

[unary\_add\_or\_subtract:]{#unary_add_or_subtract}

![](diagram/unary_add_or_subtract.png){width="129" height="81"}

referenced by:

-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

\

[scalar\_exp\_commalist:]{#scalar_exp_commalist}

![](diagram/scalar_exp_commalist.png){width="239" height="81"}

<map name="scalar_exp_commalist.map">
<area shape="rect" coords="49,45,189,77" href="#scalar_opt_as_exp" title="scalar_opt_as_exp">
</map>

referenced by:

-   [in\_predicate](#in_predicate "in_predicate")
-   [query\_partition\_clause](#query_partition_clause "query_partition_clause")

</p>

\

[atom:]{#atom}

![](diagram/atom.png){width="211" height="125"}

<map name="atom.map">
<area shape="rect" coords="49,1,161,33" href="#parameter_ref" title="parameter_ref">
<area shape="rect" coords="49,45,105,77" href="#literal" title="literal">
</map>

referenced by:

-   [escape](#escape "escape")
-   [fun\_arg](#fun_arg "fun_arg")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

</p>

\

[parameter\_ref:]{#parameter_ref}

![](diagram/parameter_ref.png){width="451" height="101"}

<map name="parameter_ref.map">
<area shape="rect" coords="29,1,115,33" href="#parameter" title="parameter">
<area shape="rect" coords="315,33,401,65" href="#parameter" title="parameter">
</map>

referenced by:

-   [atom](#atom "atom")
-   [target](#target "target")

</p>

\

[function\_ref:]{#function_ref}

![](diagram/function_ref.png){width="927" height="431"}

<map name="function_ref.map">
<area shape="rect" coords="49,35,125,67" href="#identifier" title="identifier">
<area shape="rect" coords="209,67,285,99" href="#identifier" title="identifier">
<area shape="rect" coords="369,99,445,131" href="#identifier" title="identifier">
<area shape="rect" coords="571,67,647,99" href="#fun_args" title="fun_args">
<area shape="rect" coords="571,111,699,143" href="#fun_args_named" title="fun_args_named">
<area shape="rect" coords="211,219,287,251" href="#fun_args" title="fun_args">
<area shape="rect" coords="211,263,339,295" href="#fun_args_named" title="fun_args_named">
<area shape="rect" coords="317,351,407,383" href="#column_ref" title="column_ref">
<area shape="rect" coords="275,395,363,427" href="#scalar_exp" title="scalar_exp">
<area shape="rect" coords="825,1,877,33" href="#JSON" title="JSON">
</map>

referenced by:

-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [procedure\_call](#procedure_call "procedure_call")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [statement\_pragma](#statement_pragma "statement_pragma")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</p>

\

[fun\_args:]{#fun_args}

![](diagram/fun_args.png){width="167" height="81"}

<map name="fun_args.map">
<area shape="rect" coords="49,45,117,77" href="#fun_arg" title="fun_arg">
</map>

referenced by:

-   [function\_ref](#function_ref "function_ref")

</p>

\

[fun\_arg:]{#fun_arg}

![](diagram/fun_arg.png){width="459" height="817"}

<map name="fun_arg.map">
<area shape="rect" coords="95,1,163,33" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="49,45,101,77" href="#atom" title="atom">
<area shape="rect" coords="49,89,171,121" href="#case_when_exp" title="case_when_exp">
<area shape="rect" coords="49,133,139,165" href="#column_ref" title="column_ref">
<area shape="rect" coords="49,177,117,209" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="255,177,309,209" href="#NAME" title="NAME">
<area shape="rect" coords="177,561,281,593" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="321,253,389,285" href="#fun_arg" title="fun_arg">
<area shape="rect" coords="49,605,145,637" href="#function_ref" title="function_ref">
<area shape="rect" coords="49,693,127,725" href="#subquery" title="subquery">
<area shape="rect" coords="139,737,207,769" href="#fun_arg" title="fun_arg">
</map>

referenced by:

-   [fun\_arg](#fun_arg "fun_arg")
-   [fun\_args](#fun_args "fun_args")

</p>

\

[fun\_args\_named:]{#fun_args_named}

![](diagram/fun_args_named.png){width="219" height="81"}

<map name="fun_args_named.map">
<area shape="rect" coords="49,45,169,77" href="#fun_arg_named" title="fun_arg_named">
</map>

referenced by:

-   [function\_ref](#function_ref "function_ref")

</p>

\

[fun\_arg\_named:]{#fun_arg_named}

![](diagram/fun_arg_named.png){width="341" height="125"}

<map name="fun_arg_named.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="205,1,281,33" href="#identifier" title="identifier">
<area shape="rect" coords="205,45,261,77" href="#literal" title="literal">
<area shape="rect" coords="205,89,291,121" href="#parameter" title="parameter">
</map>

referenced by:

-   [fun\_args\_named](#fun_args_named "fun_args_named")

</p>

\

[literal:]{#literal}

![](diagram/literal.png){width="197" height="125"}

<map name="literal.map">
<area shape="rect" coords="49,1,115,33" href="#STRING" title="STRING">
<area shape="rect" coords="49,45,117,77" href="#INTNUM" title="INTNUM">
<area shape="rect" coords="49,89,147,121" href="#APPROXNUM" title="APPROXNUM">
</map>

referenced by:

-   [atom](#atom "atom")
-   [column\_def\_opt](#column_def_opt "column_def_opt")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")

</p>

\

[APPROXNUM:]{#APPROXNUM}

![](diagram/APPROXNUM.png){width="837" height="235"}

referenced by:

-   [literal](#literal "literal")

</p>

\

[table:]{#table}

![](diagram/table.png){width="355" height="113"}

<map name="table.map">
<area shape="rect" coords="49,1,125,33" href="#identifier" title="identifier">
<area shape="rect" coords="209,33,285,65" href="#identifier" title="identifier">
<area shape="rect" coords="49,77,135,109" href="#parameter" title="parameter">
</map>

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

</p>

\

[table\_alias:]{#table_alias}

![](diagram/table_alias.png){width="469" height="157"}

<map name="table_alias.map">
<area shape="rect" coords="69,1,145,33" href="#identifier" title="identifier">
<area shape="rect" coords="229,33,305,65" href="#identifier" title="identifier">
<area shape="rect" coords="69,77,155,109" href="#parameter" title="parameter">
<area shape="rect" coords="365,1,419,33" href="#NAME" title="NAME">
<area shape="rect" coords="49,121,101,153" href="#table" title="table">
</map>

referenced by:

-   [create\_index\_def](#create_index_def "create_index_def")
-   [table\_dblink](#table_dblink "table_dblink")

</p>

\

[table\_dblink:]{#table_dblink}

![](diagram/table_dblink.png){width="595" height="201"}

<map name="table_dblink.map">
<area shape="rect" coords="69,1,145,33" href="#identifier" title="identifier">
<area shape="rect" coords="229,33,305,65" href="#identifier" title="identifier">
<area shape="rect" coords="69,77,155,109" href="#parameter" title="parameter">
<area shape="rect" coords="365,1,431,33" href="#DBLINK" title="DBLINK">
<area shape="rect" coords="471,33,525,65" href="#NAME" title="NAME">
<area shape="rect" coords="49,121,139,153" href="#table_alias" title="table_alias">
<area shape="rect" coords="49,165,165,197" href="#table_coll_expr" title="table_coll_expr">
</map>

referenced by:

-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
-   [insert\_statement](#insert_statement "insert_statement")
-   [join\_ref](#join_ref "join_ref")
-   [table\_ref](#table_ref "table_ref")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
-   [update\_statement\_searched](#update_statement_searched "update_statement_searched")

</p>

\

[column\_ref:]{#column_ref}

![](diagram/column_ref.png){width="717" height="189"}

<map name="column_ref.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
<area shape="rect" coords="209,33,285,65" href="#identifier" title="identifier">
<area shape="rect" coords="369,65,445,97" href="#identifier" title="identifier">
<area shape="rect" coords="525,33,577,65" href="#JSON" title="JSON">
<area shape="rect" coords="209,153,285,185" href="#identifier" title="identifier">
</map>

referenced by:

-   [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
-   [fun\_arg](#fun_arg "fun_arg")
-   [function\_ref](#function_ref "function_ref")
-   [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
-   [table\_coll\_expr](#table_coll_expr "table_coll_expr")

</p>

\

[data\_type:]{#data_type}

![](diagram/data_type.png){width="583" height="1421"}

<map name="data_type.map">
<area shape="rect" coords="49,1,103,33" href="#BFILE" title="BFILE">
<area shape="rect" coords="49,45,173,77" href="#BINARY_DOUBLE" title="BINARY_DOUBLE">
<area shape="rect" coords="49,89,161,121" href="#BINARY_FLOAT" title="BINARY_FLOAT">
<area shape="rect" coords="49,133,101,165" href="#BLOB" title="BLOB">
<area shape="rect" coords="49,177,103,209" href="#CHAR" title="CHAR">
<area shape="rect" coords="49,221,103,253" href="#CLOB" title="CLOB">
<area shape="rect" coords="49,265,101,297" href="#DATE" title="DATE">
<area shape="rect" coords="49,309,107,341" href="#FLOAT" title="FLOAT">
<area shape="rect" coords="49,353,103,385" href="#LONG" title="LONG">
<area shape="rect" coords="143,385,193,417" href="#RAW" title="RAW">
<area shape="rect" coords="69,461,145,493" href="#identifier" title="identifier">
<area shape="rect" coords="229,429,283,461" href="#NAME" title="NAME">
<area shape="rect" coords="49,505,111,537" href="#NCLOB" title="NCLOB">
<area shape="rect" coords="49,549,121,581" href="#NUMBER" title="NUMBER">
<area shape="rect" coords="49,593,99,625" href="#RAW" title="RAW">
<area shape="rect" coords="49,637,113,669" href="#ROWID" title="ROWID">
<area shape="rect" coords="49,681,115,713" href="#STRING" title="STRING">
<area shape="rect" coords="49,725,141,757" href="#TIMESTAMP" title="TIMESTAMP">
<area shape="rect" coords="49,769,123,801" href="#UROWID" title="UROWID">
<area shape="rect" coords="49,813,135,845" href="#VARCHAR2" title="VARCHAR2">
<area shape="rect" coords="49,857,125,889" href="#XMLTYPE" title="XMLTYPE">
<area shape="rect" coords="89,901,143,933" href="#CHAR" title="CHAR">
<area shape="rect" coords="89,945,147,977" href="#FLOAT" title="FLOAT">
<area shape="rect" coords="89,989,143,1021" href="#NAME" title="NAME">
<area shape="rect" coords="89,1033,153,1065" href="#NCHAR" title="NCHAR">
<area shape="rect" coords="89,1077,161,1109" href="#NUMBER" title="NUMBER">
<area shape="rect" coords="89,1121,185,1153" href="#NVARCHAR2" title="NVARCHAR2">
<area shape="rect" coords="205,1121,231,1153" href="#c" title="c">
<area shape="rect" coords="89,1165,139,1197" href="#RAW" title="RAW">
<area shape="rect" coords="89,1209,181,1241" href="#TIMESTAMP" title="TIMESTAMP">
<area shape="rect" coords="89,1253,163,1285" href="#UROWID" title="UROWID">
<area shape="rect" coords="89,1297,175,1329" href="#VARCHAR2" title="VARCHAR2">
<area shape="rect" coords="89,1341,143,1373" href="#NAME" title="NAME">
<area shape="rect" coords="89,1385,161,1417" href="#NUMBER" title="NUMBER">
<area shape="rect" coords="247,1341,325,1373" href="#sgn_num" title="sgn_num">
<area shape="rect" coords="409,901,487,933" href="#sgn_num" title="sgn_num">
</map>

referenced by:

-   [column\_def](#column_def "column_def")

</p>

\

[sgn\_num:]{#sgn_num}

![](diagram/sgn_num.png){width="213" height="69"}

<map name="sgn_num.map">
<area shape="rect" coords="115,1,183,33" href="#INTNUM" title="INTNUM">
</map>

referenced by:

-   [data\_type](#data_type "data_type")

</p>

\

[column:]{#column}

![](diagram/column.png){width="135" height="37"}

<map name="column.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [assignment](#assignment "assignment")
-   [column\_commalist](#column_commalist "column_commalist")
-   [column\_def](#column_def "column_def")

</p>

\

[cursor:]{#cursor}

![](diagram/cursor.png){width="135" height="37"}

<map name="cursor.map">
<area shape="rect" coords="29,1,105,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [close\_statement](#close_statement "close_statement")
-   [cursor\_def](#cursor_def "cursor_def")
-   [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
-   [fetch\_statement](#fetch_statement "fetch_statement")
-   [open\_statement](#open_statement "open_statement")
-   [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

</p>

\

[parameter:]{#parameter}

![](diagram/parameter.png){width="153" height="37"}

<map name="parameter.map">
<area shape="rect" coords="29,1,123,33" href="#PARAMETER" title="PARAMETER">
</map>

referenced by:

-   [assignment\_statement](#assignment_statement "assignment_statement")
-   [fun\_arg\_named](#fun_arg_named "fun_arg_named")
-   [parameter\_ref](#parameter_ref "parameter_ref")
-   [table](#table "table")
-   [table\_alias](#table_alias "table_alias")
-   [table\_dblink](#table_dblink "table_dblink")

</p>

\

[PARAMETER:]{#PARAMETER}

![](diagram/PARAMETER.png){width="245" height="273"}

referenced by:

-   [parameter](#parameter "parameter")

</p>

\

[identifier:]{#identifier}

![](diagram/identifier.png){width="229" height="4745"}

<map name="identifier.map">
<area shape="rect" coords="49,1,103,33" href="#NAME" title="NAME">
<area shape="rect" coords="49,45,111,77" href="#ADMIN" title="ADMIN">
<area shape="rect" coords="49,89,179,121" href="#AUTHENTICATION" title="AUTHENTICATION">
<area shape="rect" coords="49,133,171,165" href="#AUTHORIZATION" title="AUTHORIZATION">
<area shape="rect" coords="49,177,95,209" href="#BAG" title="BAG">
<area shape="rect" coords="49,221,109,253" href="#BEGIN" title="BEGIN">
<area shape="rect" coords="49,265,103,297" href="#BFILE" title="BFILE">
<area shape="rect" coords="49,309,173,341" href="#BINARY_DOUBLE" title="BINARY_DOUBLE">
<area shape="rect" coords="49,353,161,385" href="#BINARY_FLOAT" title="BINARY_FLOAT">
<area shape="rect" coords="49,397,115,429" href="#BITMAP" title="BITMAP">
<area shape="rect" coords="49,441,101,473" href="#BLOB" title="BLOB">
<area shape="rect" coords="49,485,103,517" href="#BODY" title="BODY">
<area shape="rect" coords="49,529,99,561" href="#CALL" title="CALL">
<area shape="rect" coords="49,573,129,605" href="#CASCADE" title="CASCADE">
<area shape="rect" coords="49,617,103,649" href="#CLOB" title="CLOB">
<area shape="rect" coords="49,661,111,693" href="#CLOSE" title="CLOSE">
<area shape="rect" coords="49,705,119,737" href="#COMMIT" title="COMMIT">
<area shape="rect" coords="49,749,153,781" href="#COMPARISON" title="COMPARISON">
<area shape="rect" coords="49,793,157,825" href="#CONSTRAINTS" title="CONSTRAINTS">
<area shape="rect" coords="49,837,135,869" href="#CONTENTS" title="CONTENTS">
<area shape="rect" coords="49,881,127,913" href="#CONTEXT" title="CONTEXT">
<area shape="rect" coords="49,925,133,957" href="#CONTINUE" title="CONTINUE">
<area shape="rect" coords="49,969,111,1001" href="#CROSS" title="CROSS">
<area shape="rect" coords="49,1013,127,1045" href="#CURRENT" title="CURRENT">
<area shape="rect" coords="49,1057,121,1089" href="#CURSOR" title="CURSOR">
<area shape="rect" coords="49,1101,133,1133" href="#DATABASE" title="DATABASE">
<area shape="rect" coords="49,1145,137,1177" href="#DATAFILES" title="DATAFILES">
<area shape="rect" coords="49,1189,115,1221" href="#DBLINK" title="DBLINK">
<area shape="rect" coords="49,1233,135,1265" href="#DEFERRED" title="DEFERRED">
<area shape="rect" coords="49,1277,133,1309" href="#DELEGATE" title="DELEGATE">
<area shape="rect" coords="49,1321,141,1353" href="#DIRECTORY" title="DIRECTORY">
<area shape="rect" coords="49,1365,95,1397" href="#END" title="END">
<area shape="rect" coords="49,1409,147,1441" href="#ENTERPRISE" title="ENTERPRISE">
<area shape="rect" coords="49,1453,117,1485" href="#ESCAPE" title="ESCAPE">
<area shape="rect" coords="49,1497,117,1529" href="#EXCEPT" title="EXCEPT">
<area shape="rect" coords="49,1541,125,1573" href="#EXECUTE" title="EXECUTE">
<area shape="rect" coords="49,1585,147,1617" href="#EXTERNALLY" title="EXTERNALLY">
<area shape="rect" coords="49,1629,109,1661" href="#FETCH" title="FETCH">
<area shape="rect" coords="49,1673,153,1705" href="#FILTER_WITH" title="FILTER_WITH">
<area shape="rect" coords="49,1717,111,1749" href="#FORCE" title="FORCE">
<area shape="rect" coords="49,1761,125,1793" href="#FOREIGN" title="FOREIGN">
<area shape="rect" coords="49,1805,113,1837" href="#FOUND" title="FOUND">
<area shape="rect" coords="49,1849,99,1881" href="#FULL" title="FULL">
<area shape="rect" coords="49,1893,133,1925" href="#FUNCTION" title="FUNCTION">
<area shape="rect" coords="49,1937,131,1969" href="#GLOBALLY" title="GLOBALLY">
<area shape="rect" coords="49,1981,103,2013" href="#GOTO" title="GOTO">
<area shape="rect" coords="49,2025,129,2057" href="#HASHMAP" title="HASHMAP">
<area shape="rect" coords="49,2069,141,2101" href="#HIERARCHY" title="HIERARCHY">
<area shape="rect" coords="49,2113,81,2145" href="#IF" title="IF">
<area shape="rect" coords="49,2157,139,2189" href="#IMMEDIATE" title="IMMEDIATE">
<area shape="rect" coords="49,2201,141,2233" href="#INCLUDING" title="INCLUDING">
<area shape="rect" coords="49,2245,139,2277" href="#INDICATOR" title="INDICATOR">
<area shape="rect" coords="49,2289,107,2321" href="#INNER" title="INNER">
<area shape="rect" coords="49,2333,159,2365" href="#INVALIDATION" title="INVALIDATION">
<area shape="rect" coords="49,2377,97,2409" href="#JOIN" title="JOIN">
<area shape="rect" coords="49,2421,101,2453" href="#JSON" title="JSON">
<area shape="rect" coords="49,2465,101,2497" href="#KEEP" title="KEEP">
<area shape="rect" coords="49,2509,93,2541" href="#KEY" title="KEY">
<area shape="rect" coords="49,2553,119,2585" href="#KEYLIST" title="KEYLIST">
<area shape="rect" coords="49,2597,97,2629" href="#LEFT" title="LEFT">
<area shape="rect" coords="49,2641,97,2673" href="#LINK" title="LINK">
<area shape="rect" coords="49,2685,109,2717" href="#LOCAL" title="LOCAL">
<area shape="rect" coords="49,2729,95,2761" href="#LOG" title="LOG">
<area shape="rect" coords="49,2773,161,2805" href="#MATERIALIZED" title="MATERIALIZED">
<area shape="rect" coords="49,2817,125,2849" href="#NATURAL" title="NATURAL">
<area shape="rect" coords="49,2861,113,2893" href="#NCHAR" title="NCHAR">
<area shape="rect" coords="49,2905,111,2937" href="#NCLOB" title="NCLOB">
<area shape="rect" coords="49,2949,87,2981" href="#NO" title="NO">
<area shape="rect" coords="49,2993,103,3025" href="#NONE" title="NONE">
<area shape="rect" coords="49,3037,147,3069" href="#NORM_WITH" title="NORM_WITH">
<area shape="rect" coords="49,3081,145,3113" href="#NVARCHAR2" title="NVARCHAR2">
<area shape="rect" coords="49,3125,115,3157" href="#ONLINE" title="ONLINE">
<area shape="rect" coords="49,3169,103,3201" href="#OPEN" title="OPEN">
<area shape="rect" coords="49,3213,161,3245" href="#ORDERED_SET" title="ORDERED_SET">
<area shape="rect" coords="49,3257,111,3289" href="#OUTER" title="OUTER">
<area shape="rect" coords="49,3301,127,3333" href="#PACKAGE" title="PACKAGE">
<area shape="rect" coords="49,3345,135,3377" href="#PARTITION" title="PARTITION">
<area shape="rect" coords="49,3389,133,3421" href="#PRESERVE" title="PRESERVE">
<area shape="rect" coords="49,3433,123,3465" href="#PRIMARY" title="PRIMARY">
<area shape="rect" coords="49,3477,143,3509" href="#PRIVILEGES" title="PRIVILEGES">
<area shape="rect" coords="49,3521,145,3553" href="#PROCEDURE" title="PROCEDURE">
<area shape="rect" coords="49,3565,121,3597" href="#PROFILE" title="PROFILE">
<area shape="rect" coords="49,3609,111,3641" href="#PURGE" title="PURGE">
<area shape="rect" coords="49,3653,111,3685" href="#QUOTA" title="QUOTA">
<area shape="rect" coords="49,3697,151,3729" href="#REFERENCES" title="REFERENCES">
<area shape="rect" coords="49,3741,133,3773" href="#REQUIRED" title="REQUIRED">
<area shape="rect" coords="49,3785,119,3817" href="#RETURN" title="RETURN">
<area shape="rect" coords="49,3829,141,3861" href="#RETURNING" title="RETURNING">
<area shape="rect" coords="49,3873,109,3905" href="#REUSE" title="REUSE">
<area shape="rect" coords="49,3917,107,3949" href="#RIGHT" title="RIGHT">
<area shape="rect" coords="49,3961,101,3993" href="#ROLE" title="ROLE">
<area shape="rect" coords="49,4005,109,4037" href="#ROLES" title="ROLES">
<area shape="rect" coords="49,4049,133,4081" href="#ROLLBACK" title="ROLLBACK">
<area shape="rect" coords="49,4093,113,4125" href="#ROWID" title="ROWID">
<area shape="rect" coords="49,4137,121,4169" href="#SCHEMA" title="SCHEMA">
<area shape="rect" coords="49,4181,137,4213" href="#SEQUENCE" title="SEQUENCE">
<area shape="rect" coords="49,4225,135,4257" href="#SQLERROR" title="SQLERROR">
<area shape="rect" coords="49,4269,127,4301" href="#STORAGE" title="STORAGE">
<area shape="rect" coords="49,4313,141,4345" href="#TIMESTAMP" title="TIMESTAMP">
<area shape="rect" coords="49,4357,99,4389" href="#TYPE" title="TYPE">
<area shape="rect" coords="49,4401,137,4433" href="#UNLIMITED" title="UNLIMITED">
<area shape="rect" coords="49,4445,123,4477" href="#UROWID" title="UROWID">
<area shape="rect" coords="49,4489,111,4521" href="#USERS" title="USERS">
<area shape="rect" coords="49,4533,109,4565" href="#USING" title="USING">
<area shape="rect" coords="49,4577,129,4609" href="#VALIDATE" title="VALIDATE">
<area shape="rect" coords="49,4621,141,4653" href="#WHENEVER" title="WHENEVER">
<area shape="rect" coords="49,4665,107,4697" href="#WORK" title="WORK">
<area shape="rect" coords="49,4709,125,4741" href="#XMLTYPE" title="XMLTYPE">
</map>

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

</p>

\

[when\_action:]{#when_action}

![](diagram/when_action.png){width="255" height="81"}

<map name="when_action.map">
<area shape="rect" coords="129,1,205,33" href="#identifier" title="identifier">
</map>

referenced by:

-   [statement\_pragma](#statement_pragma "statement_pragma")

</p>

\


      <nobr class="signature">\... generated by [Railroad Diagram Generator](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui"){#Railroad-Diagram-Generator .signature}</nobr>   [![](diagram/rr-1.59.1797.png){width="16" height="16"}](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui"){#Railroad-Diagram-Generator}

</p>
