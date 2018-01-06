### 1. Manual created Eunit tests ###

* [ALTER](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/alter.tst)
* [CREATE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/create.tst)
* [CURSOR Statements](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/cursor.tst)
* [DELETE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/delete.tst)
* [DROP](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/drop.tst)
* [GRANT](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/grants.tst)
* [INDEX Statements](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/index.tst)
* [INSERT](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/insert.tst)
* [JSON Path](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/jsonpath.tst)
* [Multiple Statements](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/multiple.tst)
* [PL/SQL Conform Statements](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/plsql.tst)
* [REVOKE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/revoke.tst)
* [ROLE Statements](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/role.tst)
* [SELECT](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/select.tst)
* [Transactional Statements](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/transaction.tst)
* [TRUNCATE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/truncate.tst)
* [UPDATE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/update.tst)
* [VIEW](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/view.tst)


All the test cases are also documentation of the current support.

### 2. Running Test Cases ###

* `SET SOURCEFILES=<test>` and run with `rebar3 eunit skip_deps=true` one specific `test.tst` file from the `test/` folder.
* `SET LOG=0,1,2,3,4,5` and enable with `rebar3 eunit skip_deps=true` different types of logging, one or more of the following logging levels can be enabled (default is 0):

level|type
---|---
0|only errors
1|test SQL
2|parse tree of test SQL
3|fold SQL
4|parse tree of fold SQL
5|unused
