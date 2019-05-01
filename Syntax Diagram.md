## plsql\_block\_sql\_list: ##

![](diagram/plsql_block_sql_list.png)

no references

  

## plsql\_block: ##

![](diagram/plsql_block.png)

referenced by:

  - [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

  

## sql\_list: ##

![](diagram/sql_list.png)

referenced by:

  - [plsql\_block\_sql\_list](#plsql_block_sql_list "plsql_block_sql_list")

  

## extra: ##

![](diagram/extra.png)

referenced by:

  - [sql\_list](#sql_list "sql_list")

  

## DBLINK: ##

![](diagram/DBLINK.png)

referenced by:

  - [identifier](#identifier "identifier")
  - [table\_dblink](#table_dblink "table_dblink")

  

## NAME: ##

![](diagram/NAME.png)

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

referenced by:

  - [sql\_list](#sql_list "sql_list")

  

## plsql\_body: ##

![](diagram/plsql_body.png)

referenced by:

  - [plsql\_block](#plsql_block "plsql_block")

  

## statement\_pragma\_list: ##

![](diagram/statement_pragma_list.png)

referenced by:

  - [plsql\_body](#plsql_body "plsql_body")

  

## statement\_pragma: ##

![](diagram/statement_pragma.png)

referenced by:

  - [statement\_pragma\_list](#statement_pragma_list "statement_pragma_list")

  

## assignment\_statement: ##

![](diagram/assignment_statement.png)

no references

  

## procedure\_call: ##

![](diagram/procedure_call.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## schema: ##

![](diagram/schema.png)

referenced by:

  - [sql](#sql "sql")

  

## schema\_element\_list: ##

![](diagram/schema_element_list.png)

referenced by:

  - [schema](#schema "schema")

  

## schema\_element: ##

![](diagram/schema_element.png)

referenced by:

  - [schema\_element\_list](#schema_element_list "schema_element_list")

  

## create\_role\_def: ##

![](diagram/create_role_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## create\_table\_def: ##

![](diagram/create_table_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [schema\_element](#schema_element "schema_element")

  

## create\_user\_def: ##

![](diagram/create_user_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## create\_index\_def: ##

![](diagram/create_index_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## create\_index\_opts: ##

![](diagram/create_index_opts.png)

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## index\_name: ##

![](diagram/index_name.png)

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")
  - [drop\_index\_def](#drop_index_def "drop_index_def")

  

## create\_index\_spec: ##

![](diagram/create_index_spec.png)

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## create\_index\_spec\_items: ##

![](diagram/create_index_spec_items.png)

referenced by:

  - [create\_index\_spec](#create_index_spec "create_index_spec")
  - [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

  

## create\_index\_spec\_column: ##

![](diagram/create_index_spec_column.png)

referenced by:

  - [create\_index\_spec\_items](#create_index_spec_items "create_index_spec_items")

  

## JSON: ##

![](diagram/JSON.png)

referenced by:

  - [column\_ref](#column_ref "column_ref")
  - [create\_index\_spec\_column](#create_index_spec_column "create_index_spec_column")
  - [function\_ref](#function_ref "function_ref")
  - [identifier](#identifier "identifier")
  - [query\_term](#query_term "query_term")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## create\_index\_norm: ##

![](diagram/create_index_norm.png)

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## STRING: ##

![](diagram/STRING.png)

referenced by:

  - [create\_index\_filter](#create_index_filter "create_index_filter")
  - [create\_index\_norm](#create_index_norm "create_index_norm")
  - [data\_type](#data_type "data_type")
  - [grantee\_identified\_by](#grantee_identified_by "grantee_identified_by")
  - [literal](#literal "literal")

  

## create\_index\_filter: ##

![](diagram/create_index_filter.png)

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")

  

## create\_opts: ##

![](diagram/create_opts.png)

referenced by:

  - [create\_table\_def](#create_table_def "create_table_def")

  

## tbl\_scope: ##

![](diagram/tbl_scope.png)

referenced by:

  - [create\_opts](#create_opts "create_opts")

  

## tbl\_type: ##

![](diagram/tbl_type.png)

referenced by:

  - [create\_opts](#create_opts "create_opts")

  

## alter\_user\_def: ##

![](diagram/alter_user_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## user\_list: ##

![](diagram/user_list.png)

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")

  

## proxy\_clause: ##

![](diagram/proxy_clause.png)

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")

  

## db\_user\_proxy: ##

![](diagram/db_user_proxy.png)

referenced by:

  - [proxy\_clause](#proxy_clause "proxy_clause")

  

## proxy\_with: ##

![](diagram/proxy_with.png)

referenced by:

  - [db\_user\_proxy](#db_user_proxy "db_user_proxy")

  

## proxy\_auth\_req: ##

![](diagram/proxy_auth_req.png)

referenced by:

  - [db\_user\_proxy](#db_user_proxy "db_user_proxy")

  

## spec\_list: ##

![](diagram/spec_list.png)

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")

  

## spec\_item: ##

![](diagram/spec_item.png)

referenced by:

  - [spec\_list](#spec_list "spec_list")

  

## user\_role: ##

![](diagram/user_role.png)

referenced by:

  - [spec\_item](#spec_item "spec_item")

  

## role\_list: ##

![](diagram/role_list.png)

referenced by:

  - [proxy\_with](#proxy_with "proxy_with")
  - [user\_role](#user_role "user_role")

  

## identified: ##

![](diagram/identified.png)

referenced by:

  - [create\_user\_def](#create_user_def "create_user_def")
  - [spec\_item](#spec_item "spec_item")

  

## user\_opts\_list: ##

![](diagram/user_opts_list.png)

referenced by:

  - [create\_user\_def](#create_user_def "create_user_def")

  

## user\_opt: ##

![](diagram/user_opt.png)

referenced by:

  - [spec\_item](#spec_item "spec_item")
  - [user\_opts\_list](#user_opts_list "user_opts_list")

  

## quota\_list: ##

![](diagram/quota_list.png)

referenced by:

  - [user\_opt](#user_opt "user_opt")

  

## quota: ##

![](diagram/quota.png)

referenced by:

  - [quota\_list](#quota_list "quota_list")

  

## INTNUM: ##

![](diagram/INTNUM.png)

referenced by:

  - [literal](#literal "literal")
  - [quota](#quota "quota")
  - [sgn\_num](#sgn_num "sgn_num")

  

## table\_list: ##

![](diagram/table_list.png)

referenced by:

  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## exists: ##

![](diagram/exists.png)

referenced by:

  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## base\_table\_element\_commalist: ##

![](diagram/base_table_element_commalist.png)

no references

  

## base\_table\_element: ##

![](diagram/base_table_element.png)

referenced by:

  - [base\_table\_element\_commalist](#base_table_element_commalist "base_table_element_commalist")
  - [create\_table\_def](#create_table_def "create_table_def")

  

## column\_def: ##

![](diagram/column_def.png)

referenced by:

  - [base\_table\_element](#base_table_element "base_table_element")

  

## column\_def\_list: ##

![](diagram/column_def_list.png)

no references

  

## column\_def\_opt: ##

![](diagram/column_def_opt.png)

referenced by:

  - [column\_def](#column_def "column_def")
  - [column\_def\_list](#column_def_list "column_def_list")

  

## table\_constraint\_def: ##

![](diagram/table_constraint_def.png)

referenced by:

  - [base\_table\_element](#base_table_element "base_table_element")

  

## column\_commalist: ##

![](diagram/column_commalist.png)

referenced by:

  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [insert\_statement](#insert_statement "insert_statement")
  - [table\_constraint\_def](#table_constraint_def "table_constraint_def")
  - [view\_def](#view_def "view_def")

  

## view\_def: ##

![](diagram/view_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [schema\_element](#schema_element "schema_element")

  

## grant\_def: ##

![](diagram/grant_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [schema\_element](#schema_element "schema_element")

  

## revoke\_def: ##

![](diagram/revoke_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## grantee\_identified\_by: ##

![](diagram/grantee_identified_by.png)

referenced by:

  - [grant\_def](#grant_def "grant_def")

  

## grantee\_revokee: ##

![](diagram/grantee_revokee.png)

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [grantee\_revokee\_commalist](#grantee_revokee_commalist "grantee_revokee_commalist")
  - [revoke\_def](#revoke_def "revoke_def")

  

## grantee\_revokee\_commalist: ##

![](diagram/grantee_revokee_commalist.png)

no references

  

## object\_privilege: ##

![](diagram/object_privilege.png)

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [object\_privilege\_list](#object_privilege_list "object_privilege_list")
  - [revoke\_def](#revoke_def "revoke_def")

  

## object\_privilege\_list: ##

![](diagram/object_privilege_list.png)

no references

  

## object\_with\_grant\_option: ##

![](diagram/object_with_grant_option.png)

no references

  

## object\_with\_revoke\_option: ##

![](diagram/object_with_revoke_option.png)

no references

  

## on\_obj\_clause: ##

![](diagram/on_obj_clause.png)

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [revoke\_def](#revoke_def "revoke_def")

  

## system\_privilege: ##

![](diagram/system_privilege.png)

referenced by:

  - [grant\_def](#grant_def "grant_def")
  - [revoke\_def](#revoke_def "revoke_def")
  - [system\_privilege\_list](#system_privilege_list "system_privilege_list")

  

## system\_privilege\_list: ##

![](diagram/system_privilege_list.png)

no references

  

## system\_with\_grant\_option: ##

![](diagram/system_with_grant_option.png)

no references

  

## cursor\_def: ##

![](diagram/cursor_def.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## order\_by\_clause: ##

![](diagram/order_by_clause.png)

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## ordering\_spec\_commalist: ##

![](diagram/ordering_spec_commalist.png)

referenced by:

  - [order\_by\_clause](#order_by_clause "order_by_clause")

  

## ordering\_spec: ##

![](diagram/ordering_spec.png)

referenced by:

  - [ordering\_spec\_commalist](#ordering_spec_commalist "ordering_spec_commalist")

  

## asc\_desc: ##

![](diagram/asc_desc.png)

referenced by:

  - [ordering\_spec](#ordering_spec "ordering_spec")

  

## manipulative\_statement: ##

![](diagram/manipulative_statement.png)

referenced by:

  - [sql](#sql "sql")

  

## close\_statement: ##

![](diagram/close_statement.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## commit\_statement: ##

![](diagram/commit_statement.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## delete\_statement\_positioned: ##

![](diagram/delete_statement_positioned.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## delete\_statement\_searched: ##

![](diagram/delete_statement_searched.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## drop\_cluster\_def: ##

![](diagram/drop_cluster_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_cluster\_extensions: ##

![](diagram/drop_cluster_extensions.png)

referenced by:

  - [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")

  

## cluster\_name: ##

![](diagram/cluster_name.png)

referenced by:

  - [drop\_cluster\_def](#drop_cluster_def "drop_cluster_def")
  - [truncate\_cluster](#truncate_cluster "truncate_cluster")

  

## drop\_context\_def: ##

![](diagram/drop_context_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_database\_def: ##

![](diagram/drop_database_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_database\_link\_def: ##

![](diagram/drop_database_link_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_directory\_def: ##

![](diagram/drop_directory_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_function\_def: ##

![](diagram/drop_function_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## function\_name: ##

![](diagram/function_name.png)

referenced by:

  - [drop\_function\_def](#drop_function_def "drop_function_def")

  

## drop\_index\_def: ##

![](diagram/drop_index_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_index\_extensions: ##

![](diagram/drop_index_extensions.png)

referenced by:

  - [drop\_index\_def](#drop_index_def "drop_index_def")

  

## drop\_materialized\_view\_def: ##

![](diagram/drop_materialized_view_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## materialized\_view\_name: ##

![](diagram/materialized_view_name.png)

referenced by:

  - [drop\_materialized\_view\_def](#drop_materialized_view_def "drop_materialized_view_def")

  

## drop\_package\_def: ##

![](diagram/drop_package_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## package\_name: ##

![](diagram/package_name.png)

referenced by:

  - [drop\_package\_def](#drop_package_def "drop_package_def")

  

## drop\_procedure\_def: ##

![](diagram/drop_procedure_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## procedure\_name: ##

![](diagram/procedure_name.png)

referenced by:

  - [drop\_procedure\_def](#drop_procedure_def "drop_procedure_def")

  

## drop\_profile\_def: ##

![](diagram/drop_profile_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_role\_def: ##

![](diagram/drop_role_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_sequence\_def: ##

![](diagram/drop_sequence_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## sequence\_name: ##

![](diagram/sequence_name.png)

referenced by:

  - [drop\_sequence\_def](#drop_sequence_def "drop_sequence_def")

  

## drop\_synonym\_def: ##

![](diagram/drop_synonym_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## synonym\_name: ##

![](diagram/synonym_name.png)

referenced by:

  - [drop\_synonym\_def](#drop_synonym_def "drop_synonym_def")

  

## drop\_table\_def: ##

![](diagram/drop_table_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_table\_extensions: ##

![](diagram/drop_table_extensions.png)

referenced by:

  - [drop\_table\_def](#drop_table_def "drop_table_def")

  

## drop\_tablespace\_def: ##

![](diagram/drop_tablespace_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_tablespace\_extensions: ##

![](diagram/drop_tablespace_extensions.png)

referenced by:

  - [drop\_tablespace\_def](#drop_tablespace_def "drop_tablespace_def")

  

## drop\_trigger\_def: ##

![](diagram/drop_trigger_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## trigger\_name: ##

![](diagram/trigger_name.png)

referenced by:

  - [drop\_trigger\_def](#drop_trigger_def "drop_trigger_def")

  

## drop\_type\_def: ##

![](diagram/drop_type_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## type\_name: ##

![](diagram/type_name.png)

referenced by:

  - [drop\_type\_body\_def](#drop_type_body_def "drop_type_body_def")
  - [drop\_type\_def](#drop_type_def "drop_type_def")

  

## drop\_type\_body\_def: ##

![](diagram/drop_type_body_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_user\_def: ##

![](diagram/drop_user_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## drop\_view\_def: ##

![](diagram/drop_view_def.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## fetch\_statement: ##

![](diagram/fetch_statement.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## insert\_statement: ##

![](diagram/insert_statement.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## values\_or\_query\_spec: ##

![](diagram/values_or_query_spec.png)

referenced by:

  - [insert\_statement](#insert_statement "insert_statement")

  

## insert\_atom\_commalist: ##

![](diagram/insert_atom_commalist.png)

referenced by:

  - [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")

  

## insert\_atom: ##

![](diagram/insert_atom.png)

referenced by:

  - [insert\_atom\_commalist](#insert_atom_commalist "insert_atom_commalist")

  

## open\_statement: ##

![](diagram/open_statement.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## rollback\_statement: ##

![](diagram/rollback_statement.png)

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## select\_statement: ##

![](diagram/select_statement.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## hint: ##

![](diagram/hint.png)

referenced by:

  - [query\_spec](#query_spec "query_spec")

  

## HINT: ##

![](diagram/HINT.png)

referenced by:

  - [hint](#hint "hint")

  

## all\_distinct: ##

![](diagram/all_distinct.png)

no references

  

## truncate\_cluster: ##

![](diagram/truncate_cluster.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## truncate\_table: ##

![](diagram/truncate_table.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")

  

## materialized: ##

![](diagram/materialized.png)

referenced by:

  - [truncate\_table](#truncate_table "truncate_table")

  

## storage: ##

![](diagram/storage.png)

referenced by:

  - [truncate\_cluster](#truncate_cluster "truncate_cluster")
  - [truncate\_table](#truncate_table "truncate_table")

  

## update\_statement\_positioned: ##

![](diagram/update_statement_positioned.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## assignment\_commalist: ##

![](diagram/assignment_commalist.png)

referenced by:

  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## assignment: ##

![](diagram/assignment.png)

referenced by:

  - [assignment\_commalist](#assignment_commalist "assignment_commalist")

  

## update\_statement\_searched: ##

![](diagram/update_statement_searched.png)

referenced by:

  - [manipulative\_statement](#manipulative_statement "manipulative_statement")
  - [statement\_pragma](#statement_pragma "statement_pragma")

  

## target\_commalist: ##

![](diagram/target_commalist.png)

referenced by:

  - [fetch\_statement](#fetch_statement "fetch_statement")
  - [into](#into "into")

  

## target: ##

![](diagram/target.png)

referenced by:

  - [target\_commalist](#target_commalist "target_commalist")

  

## query\_exp: ##

![](diagram/query_exp.png)

referenced by:

  - [cursor\_def](#cursor_def "cursor_def")
  - [query\_term](#query_term "query_term")
  - [select\_statement](#select_statement "select_statement")
  - [subquery](#subquery "subquery")

  

## returning: ##

![](diagram/returning.png)

referenced by:

  - [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
  - [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
  - [insert\_statement](#insert_statement "insert_statement")
  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## query\_term: ##

![](diagram/query_term.png)

referenced by:

  - [join\_ref](#join_ref "join_ref")
  - [query\_exp](#query_exp "query_exp")
  - [table\_ref](#table_ref "table_ref")

  

## query\_spec: ##

![](diagram/query_spec.png)

referenced by:

  - [query\_term](#query_term "query_term")
  - [values\_or\_query\_spec](#values_or_query_spec "values_or_query_spec")
  - [view\_def](#view_def "view_def")

  

## into: ##

![](diagram/into.png)

referenced by:

  - [query\_spec](#query_spec "query_spec")

  

## selection: ##

![](diagram/selection.png)

referenced by:

  - [query\_spec](#query_spec "query_spec")
  - [returning](#returning "returning")

  

## select\_field: ##

![](diagram/select_field.png)

referenced by:

  - [select\_field\_commalist](#select_field_commalist "select_field_commalist")

  

## select\_field\_commalist: ##

![](diagram/select_field_commalist.png)

referenced by:

  - [join\_on\_or\_using\_clause](#join_on_or_using_clause "join_on_or_using_clause")
  - [selection](#selection "selection")

  

## case\_when\_opt\_as\_exp: ##

![](diagram/case_when_opt_as_exp.png)

no references

  

## case\_when\_exp: ##

![](diagram/case_when_exp.png)

referenced by:

  - [case\_when\_exp](#case_when_exp "case_when_exp")
  - [case\_when\_opt\_as\_exp](#case_when_opt_as_exp "case_when_opt_as_exp")
  - [fun\_arg](#fun_arg "fun_arg")
  - [select\_field](#select_field "select_field")

  

## case\_when\_then\_list: ##

![](diagram/case_when_then_list.png)

referenced by:

  - [case\_when\_exp](#case_when_exp "case_when_exp")

  

## case\_when\_then: ##

![](diagram/case_when_then.png)

referenced by:

  - [case\_when\_then\_list](#case_when_then_list "case_when_then_list")

  

## else: ##

![](diagram/else.png)

referenced by:

  - [case\_when\_exp](#case_when_exp "case_when_exp")

  

## table\_exp: ##

![](diagram/table_exp.png)

referenced by:

  - [query\_spec](#query_spec "query_spec")

  

## from\_clause: ##

![](diagram/from_clause.png)

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## from\_column: ##

![](diagram/from_column.png)

referenced by:

  - [from\_column\_commalist](#from_column_commalist "from_column_commalist")

  

## from\_column\_commalist: ##

![](diagram/from_column_commalist.png)

referenced by:

  - [from\_clause](#from_clause "from_clause")

  

## join\_clause: ##

![](diagram/join_clause.png)

referenced by:

  - [from\_column](#from_column "from_column")

  

## join: ##

![](diagram/join.png)

referenced by:

  - [join\_list](#join_list "join_list")

  

## join\_list: ##

![](diagram/join_list.png)

referenced by:

  - [join\_clause](#join_clause "join_clause")

  

## inner\_cross\_join: ##

![](diagram/inner_cross_join.png)

referenced by:

  - [join](#join "join")

  

## join\_on\_or\_using\_clause: ##

![](diagram/join_on_or_using_clause.png)

referenced by:

  - [inner\_cross\_join](#inner_cross_join "inner_cross_join")
  - [outer\_join](#outer_join "outer_join")

  

## outer\_join: ##

![](diagram/outer_join.png)

referenced by:

  - [join](#join "join")

  

## query\_partition\_clause: ##

![](diagram/query_partition_clause.png)

referenced by:

  - [outer\_join](#outer_join "outer_join")

  

## outer\_join\_type: ##

![](diagram/outer_join_type.png)

referenced by:

  - [outer\_join](#outer_join "outer_join")

  

## table\_ref: ##

![](diagram/table_ref.png)

referenced by:

  - [from\_column](#from_column "from_column")
  - [join\_clause](#join_clause "join_clause")

  

## join\_ref: ##

![](diagram/join_ref.png)

referenced by:

  - [inner\_cross\_join](#inner_cross_join "inner_cross_join")
  - [outer\_join](#outer_join "outer_join")

  

## hierarchical\_query\_clause: ##

![](diagram/hierarchical_query_clause.png)

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## where\_clause: ##

![](diagram/where_clause.png)

referenced by:

  - [delete\_statement\_searched](#delete_statement_searched "delete_statement_searched")
  - [table\_exp](#table_exp "table_exp")
  - [update\_statement\_searched](#update_statement_searched "update_statement_searched")

  

## group\_by\_clause: ##

![](diagram/group_by_clause.png)

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## column\_ref\_commalist: ##

![](diagram/column_ref_commalist.png)

referenced by:

  - [group\_by\_clause](#group_by_clause "group_by_clause")

  

## having\_clause: ##

![](diagram/having_clause.png)

referenced by:

  - [table\_exp](#table_exp "table_exp")

  

## search\_condition: ##

![](diagram/search_condition.png)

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

referenced by:

  - [search\_condition](#search_condition "search_condition")

  

## comparison\_predicate: ##

![](diagram/comparison_predicate.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## COMPARISON: ##

![](diagram/COMPARISON.png)

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
  - [comparison\_predicate](#comparison_predicate "comparison_predicate")
  - [fun\_arg](#fun_arg "fun_arg")
  - [identifier](#identifier "identifier")
  - [scalar\_opt\_as\_exp\_1](#scalar_opt_as_exp_1 "scalar_opt_as_exp_1")

  

## between\_predicate: ##

![](diagram/between_predicate.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## not\_between: ##

![](diagram/not_between.png)

referenced by:

  - [between\_predicate](#between_predicate "between_predicate")

  

## like\_predicate: ##

![](diagram/like_predicate.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## not\_like: ##

![](diagram/not_like.png)

referenced by:

  - [like\_predicate](#like_predicate "like_predicate")

  

## escape: ##

![](diagram/escape.png)

referenced by:

  - [like\_predicate](#like_predicate "like_predicate")

  

## test\_for\_null: ##

![](diagram/test_for_null.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## is\_not\_null: ##

![](diagram/is_not_null.png)

referenced by:

  - [test\_for\_null](#test_for_null "test_for_null")

  

## is\_null: ##

![](diagram/is_null.png)

referenced by:

  - [test\_for\_null](#test_for_null "test_for_null")

  

## in\_predicate: ##

![](diagram/in_predicate.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## not\_in: ##

![](diagram/not_in.png)

referenced by:

  - [in\_predicate](#in_predicate "in_predicate")

  

## all\_or\_any\_predicate: ##

![](diagram/all_or_any_predicate.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## any\_all\_some: ##

![](diagram/any_all_some.png)

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")

  

## existence\_test: ##

![](diagram/existence_test.png)

referenced by:

  - [predicate](#predicate "predicate")

  

## table\_coll\_expr: ##

![](diagram/table_coll_expr.png)

referenced by:

  - [table\_dblink](#table_dblink "table_dblink")

  

## subquery: ##

![](diagram/subquery.png)

referenced by:

  - [all\_or\_any\_predicate](#all_or_any_predicate "all_or_any_predicate")
  - [existence\_test](#existence_test "existence_test")
  - [fun\_arg](#fun_arg "fun_arg")
  - [in\_predicate](#in_predicate "in_predicate")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
  - [table\_coll\_expr](#table_coll_expr "table_coll_expr")

  

## scalar\_opt\_as\_exp\_1: ##

![](diagram/scalar_opt_as_exp_1.png)

referenced by:

  - [assignment\_statement](#assignment_statement "assignment_statement")
  - [scalar\_opt\_as\_exp](#scalar_opt_as_exp "scalar_opt_as_exp")

  

## scalar\_opt\_as\_exp: ##

![](diagram/scalar_opt_as_exp.png)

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

referenced by:

  - [scalar\_exp](#scalar_exp "scalar_exp")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## unary\_add\_or\_subtract: ##

![](diagram/unary_add_or_subtract.png)

referenced by:

  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## scalar\_exp\_commalist: ##

![](diagram/scalar_exp_commalist.png)

referenced by:

  - [in\_predicate](#in_predicate "in_predicate")
  - [query\_partition\_clause](#query_partition_clause "query_partition_clause")

  

## atom: ##

![](diagram/atom.png)

referenced by:

  - [escape](#escape "escape")
  - [fun\_arg](#fun_arg "fun_arg")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")

  

## parameter\_ref: ##

![](diagram/parameter_ref.png)

referenced by:

  - [atom](#atom "atom")
  - [target](#target "target")

  

## function\_ref: ##

![](diagram/function_ref.png)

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

referenced by:

  - [function\_ref](#function_ref "function_ref")

  

## fun\_arg: ##

![](diagram/fun_arg.png)

referenced by:

  - [fun\_arg](#fun_arg "fun_arg")
  - [fun\_args](#fun_args "fun_args")

  

## fun\_args\_named: ##

![](diagram/fun_args_named.png)

referenced by:

  - [function\_ref](#function_ref "function_ref")

  

## fun\_arg\_named: ##

![](diagram/fun_arg_named.png)

referenced by:

  - [fun\_args\_named](#fun_args_named "fun_args_named")

  

## literal: ##

![](diagram/literal.png)

referenced by:

  - [atom](#atom "atom")
  - [column\_def\_opt](#column_def_opt "column_def_opt")
  - [fun\_arg\_named](#fun_arg_named "fun_arg_named")

  

## APPROXNUM: ##

![](diagram/APPROXNUM.png)

referenced by:

  - [literal](#literal "literal")

  

## table: ##

![](diagram/table.png)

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

referenced by:

  - [create\_index\_def](#create_index_def "create_index_def")
  - [table\_dblink](#table_dblink "table_dblink")

  

## table\_dblink: ##

![](diagram/table_dblink.png)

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

referenced by:

  - [column\_ref\_commalist](#column_ref_commalist "column_ref_commalist")
  - [fun\_arg](#fun_arg "fun_arg")
  - [function\_ref](#function_ref "function_ref")
  - [scalar\_sub\_exp](#scalar_sub_exp "scalar_sub_exp")
  - [table\_coll\_expr](#table_coll_expr "table_coll_expr")

  

## data\_type: ##

![](diagram/data_type.png)

referenced by:

  - [column\_def](#column_def "column_def")

  

## sgn\_num: ##

![](diagram/sgn_num.png)

referenced by:

  - [data\_type](#data_type "data_type")

  

## column: ##

![](diagram/column.png)

referenced by:

  - [assignment](#assignment "assignment")
  - [column\_commalist](#column_commalist "column_commalist")
  - [column\_def](#column_def "column_def")

  

## cursor: ##

![](diagram/cursor.png)

referenced by:

  - [close\_statement](#close_statement "close_statement")
  - [cursor\_def](#cursor_def "cursor_def")
  - [delete\_statement\_positioned](#delete_statement_positioned "delete_statement_positioned")
  - [fetch\_statement](#fetch_statement "fetch_statement")
  - [open\_statement](#open_statement "open_statement")
  - [update\_statement\_positioned](#update_statement_positioned "update_statement_positioned")

  

## parameter: ##

![](diagram/parameter.png)

referenced by:

  - [assignment\_statement](#assignment_statement "assignment_statement")
  - [fun\_arg\_named](#fun_arg_named "fun_arg_named")
  - [parameter\_ref](#parameter_ref "parameter_ref")
  - [table](#table "table")
  - [table\_alias](#table_alias "table_alias")
  - [table\_dblink](#table_dblink "table_dblink")

  

## PARAMETER: ##

![](diagram/PARAMETER.png)

referenced by:

  - [parameter](#parameter "parameter")

  

## identifier: ##

![](diagram/identifier.png)

referenced by:

  - [alter\_user\_def](#alter_user_def "alter_user_def")
  - [cluster\_name](#cluster_name "cluster_name")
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
  - [drop\_table\_def](#drop_table_def "drop_table_def")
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

referenced by:

  - [statement\_pragma](#statement_pragma "statement_pragma")

  


|  |                                                                                                                  |                                                                                                    |
|  | ... generated by [Railroad Diagram Generator](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui") | [![](diagram/rr-1.59.1797.png)](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui") |
