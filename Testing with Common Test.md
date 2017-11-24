### 1. Common Test Environment

All files related to **common test** (and **coverage analysis** and **eunit**) can be found in the directory `test`. 
The main components in directory `test` are:

- the **common test** suites for:
    - performance testing, e.g. `performance_x...x_SUITE.erl`,
    - reliability testing, e.g. `reliability_x...x_SUITE.erl`.
- the **eunit** test files:
    - generated and manually created eunit test cases, e.g. `alter.tst`.
- the **source code** of:
    - the test data generator: `sqlparse_generator.erl`,
    - the test driver: `sqlparse_test.erl`.
- the **Unix** and **Windows** scripts to:
    - generate test data. `gen_tests`,
    - generate test data and to run the tests: `gen_tests_and_run`.
    - perform stress testing: `stress_test`.

### 2. Running Tests

**Common test**, **eunit** and **coverage analysis** can all be executed from the command line with the appropriate rebar3 commands. 

### 3. Checking Test Results

The results of the **common test** execution can be checked in the following file:

file:///.../sqlparse/_build/test/logs/index.html

The results of the **coverage analysis** can be checked in the following file:

file:///.../sqlparse/_build/test/cover/index.html
