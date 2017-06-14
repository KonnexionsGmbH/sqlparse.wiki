### 1. Manual created Eunit tests ###

* [ALTER](https://github.com/walter-weinmann/sqlparse/test/alter.tst)
* [CREATE](https://github.com/walter-weinmann/sqlparse/test/create.tst)
* [CURSOR Statements](https://github.com/walter-weinmann/sqlparse/test/cursor.tst)
* [DELETE](https://github.com/walter-weinmann/sqlparse/test/delete.tst)
* [DROP](https://github.com/walter-weinmann/sqlparse/test/drop.tst)
* [GRANT](https://github.com/walter-weinmann/sqlparse/test/grants.tst)
* [INDEX Statements](https://github.com/walter-weinmann/sqlparse/test/index.tst)
* [INSERT](https://github.com/walter-weinmann/sqlparse/test/insert.tst)
* [JSON Path](https://github.com/walter-weinmann/sqlparse/test/jsonpath.tst)
* [Multiple Statements](https://github.com/walter-weinmann/sqlparse/test/multiple.tst)
* [PL/SQL Conform Statements](https://github.com/walter-weinmann/sqlparse/test/plsql.tst)
* [REVOKE](https://github.com/walter-weinmann/sqlparse/test/revoke.tst)
* [ROLE Statements](https://github.com/walter-weinmann/sqlparse/test/role.tst)
* [SELECT](https://github.com/walter-weinmann/sqlparse/test/select.tst)
* [Transactional Statements](https://github.com/walter-weinmann/sqlparse/test/transaction.tst)
* [TRUNCATE](https://github.com/walter-weinmann/sqlparse/test/truncate.tst)
* [UPDATE](https://github.com/walter-weinmann/sqlparse/test/update.tst)


All the test cases are also documentation of the current support.

### 2. Running Test Cases ###

* `SET SOURCEFILES=<test>` and run with `rebar3 eunit skip_deps=true` one specific `test.tst` file from the `test/` folder.
* `SET LOG=0,1,2,3,4,5` and enable with `rebar3 eunit skip_deps=true` different types of logging, one or more of the following logging levels can be enabled (default is 0):

level|type
---|---
0|only errors
1|test cypher
2|parse tree of test cypher
3|fold cypher
4|parse tree of fold cypher
5|unused
