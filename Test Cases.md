## Test Cases ##

* [ALTER](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/alter.tst)
* [CREATE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/create.tst)
* [DELETE](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/delete.tst)
* [GRANTS](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/grants.tst)
* [INDEX](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/index.tst)
* [INSERT](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/insert.tst)
* [JSON Path](https://github.com/K2InformaticsGmbH/sqlparse/blob/master/test/jsonpath.tst)

These test cases are also documentation of current support

`SQL=<test> rebar eunit skip_deps=true` to run one specific <test>.tst file  from `test/` folder
