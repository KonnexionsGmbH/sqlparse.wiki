## Test Cases ##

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

These test cases are also documentation of the current support.

`SQL=<test> rebar eunit skip_deps=true` to run one specific <test>.tst file  from `test/` folder
