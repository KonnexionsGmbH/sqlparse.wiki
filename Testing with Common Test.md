### 1. Common Test Environment

All files related to **common test** (and **coverage analysis** and **eunit**) can be found in the directory `test`. 
The main components in directory `test` are:

- the **common test** suites:
    - for performance testing, e.g. `performance_x...x_SUITE.erl`.
    - for reliability testing, e.g. `reliability_x...x_SUITE.erl`.
- the **eunit** test file:
    - manually created eunit test cases, e.g. `alter.tst`.

Furthermore, the following files have been adjusted:

- `.travis.yml`: adds a `rebar3 ct` command.

### 2. Running Tests

**Common test**, **eunit** and **coverage analysis** can all be executed from the command line with the appropriate rebar3 commands. 
The execution of **common test** is also included in Travis CI.

### 3. Checking Test Results

The results of the **common test** execution can be checked in the following file:

file:///.../sqlparse/_build/test/logs/index.html

The results of the **coverage analysis** can be checked in the following file:

file:///.../sqlparse/_build/test/cover/index.html
