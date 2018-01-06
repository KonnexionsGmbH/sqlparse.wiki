### 1. Formatting the code from a parse tree

Based on thre following example code:

```
SELECT column_a|:f()|, column_b 
  FROM table_a
 WHERE column_b = 'test'
 ORDER BY 2 DESC,
          1;
```

and the resulting parse tree:

```erlang
...> ParseTree.
[{{select,[{fields,[{jp,<<"column_a">>,
                        {':',{'fun',<<"f">>,[]},empty}},
                    <<"column_b">>]},
           {from,[<<"table_a">>]},
           {where,{'=',<<"column_b">>,<<"'test'">>}},
           {'hierarchical query',{}},
           {'group by',[]},
           {having,{}},
           {'order by',[{<<"2">>,<<"desc">>},{<<"1">>,<<>>}]}]},
  {extra,<<>>}}]
```

the formatted code can be compiled as follows: 

```erlang
...> io:format(sqlparse:pt_to_string_format(ParseTree)).
SELECT
    column_a|:f()|, column_b
FROM
    table_a
WHERE
    column_b = 'test'
ORDER BY
    2 DESC, 1ok
```

### 2. Applied environment variables

The following environment variables can be used to control the result of the formatting process:

|variable name|possible values|default value|description|
|:---|:---:|:---:|:---|
| CASE_IDENTIFIER           | init_cap, keep_unchanged, lower, upper | keep_unchanged | **init_cap**: if the first character of a word is a letter, it is capitalized (words are delimited by undersore characters) | 
|                           |                                        |                | **keep_unchanged**: capitalization remains unchanged | 
|                           |                                        |                | **lower**: convert all letters to lowercase letters | 
|                           |                                        |                | **upper**: convert all letters to uppercase letters | 
| CASE_KEYWORD              | init_cap, lower, upper                 | upper          | **init_cap**: if the first character of a word is a letter, it is capitalized (words are delimited by spaces and undersore characters) | 
|                           |                                        |                | **lower**: convert all letters to lowercase letters | 
|                           |                                        |                | **upper**: convert all letters to uppercase letters | 
| CR_LIMIT_ALTER_ROLES      | integer greater than zero              | 3              | **ALTER USER**: maximum number of roles in a single line | 
| CR_LIMIT_ALTER_USERS      | integer greater than zero              | 3              | **ALTER USER**: maximum number of users in a single line | 
| CR_LIMIT_CREATE_INDEX     | integer greater than zero              | 3              | **CREATE INDEX**: maximum number of column specifications in a single line | 
| CR_LIMIT_DROP_TABLE       | integer greater than zero              | 3              | **DROP TABLE**: maximum number of table names in a single line | 
| CR_LIMIT_FUNC_ARGS        | integer greater than zero              | 3              | maximum number of function arguments in a single line | 
| CR_LIMIT_GRANT_GRANTEE    | integer greater than zero              | 3              | **GRANT**: maximum number of grantees in a single line | 
| CR_LIMIT_GRANT_PRIVILEGE  | integer greater than zero              | 3              | **GRANT**: maximum number of privileges in a single line | 
| CR_LIMIT_GROUP_BY         | integer greater than zero              | 3              | **GROUP BY**: maximum number of simple columns in a single line | 
| CR_LIMIT_INSERT           | integer greater than zero              | 3              | **INSERT**: maximum number of columns or simple values in a single line | 
| CR_LIMIT_INTO             | integer greater than zero              | 3              | **INTO**: maximum number of columns in a single line | 
| CR_LIMIT_ORDER_BY         | integer greater than zero              | 3              | **ORDER BY**: maximum number of simple columns in a single line | 
| CR_LIMIT_PARTITION        | integer greater than zero              | 3              | **PARTITION BY**: maximum number of simple columns in a single line | 
| CR_LIMIT_REVOKE_PRIVILEGE | integer greater than zero              | 3              | **REVOKE**: maximum number of privileges in a single line | 
| CR_LIMIT_REVOKE_REVOKEE   | integer greater than zero              | 3              | **REVOKE**: maximum number of revokees in a single line | 
| CR_LIMIT_SELECT           | integer greater than zero              | 3              | **SELECT**: maximum number of simple columns in a single line | 
| CR_LIMIT_USING            | integer greater than zero              | 3              | **USING**: maximum number of simple columns in a single line | 
| CR_LIMIT_VIEW             | integer greater than zero              | 3              | **VIEW**: maximum number of columns in a single line | 
| INDENT_SPACES             | integer value between 1 and 8          | 4              | number of spaces used per indent step | 
| INDENT_WITH               | spaces, tab                            | spaces         | **spaces**: indent with spaces | 
|                           |                                        |                | **tab**: indent with tabulator characters | 
| WS_OPERATORS              | true, false                            | true           | **true**: operators are surrounded by spaces | 
|                           |                                        |                | **false**: operators are not surrounded by spaces | 
