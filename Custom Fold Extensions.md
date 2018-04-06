### 1. General Description of Custom Fold extensions ###

----------

A fold operation can be applied to a parse tree with the following function call:

`sqlparse_fold:bottom_up(Function/5, SQLParseTree, Options)`

**Types**

- `Function/5` - the custom fold extension which creates the output required by the fold operation.
- `SQLParseTree` - a SQL statement or a parse tree.
- `Options` - optional parameters to control the output of the custom fold extension.

----------

The fold function communicates with the custom fold extension as follows:

`custom_fold_extension:fold(Options, FunState, Context, ParseTree, FoldState)`

**Types**

- `Options` - any optional parameters that may have been edited in the method `init` .
- `FunState` - contains information about the fold history. `indent_lvl`shows the current indentation depth and `stmnts` contains a list showing the history of the processing depth of the parse tree. Each list element of `stmnts` is tuple of format `{Statement, Clause, Rule}`, for instance `{query_spec, fields, case_when_then}`.     

    ```Erlang
    -record(fstate, {
    indent_lvl = 0,
    stmnts = []
    }).
    ```

- `Context` - the accumulated output data that can then be changed again in the method `finalize`.
- `ParseTree` - the current parse tree element to be processed.
- `FoldState :: tuple()` is `{Rule :: atom(), Step :: atom()}` or `{Rule :: atom(), Step :: atom(), Pos :: atom()}` and contains information regarding the current fold step to be processed. `Rule` is the current grammar rule, `Step` is either `start` or `end` showing the start and end of the fold method and `Pos` is either `last` or `other` indicating the last element of a list of grammar elements.   

**Methods**

Each custom fold extension has the following methods:

- `init(Options)` - to edit the optional parameters.
- `fold(Options, FunState, Context, ParseTree, FoldState)` - to prepare the desired output.
- `finalize()` - for finalizing the output from the `fold/5` methods

### 2. The Standard Custom Fold Extensions ###

###`sqlparse_check_td_vs_bu` ###

In the previous chapter, another kind of recursive manipulation we applied on lists was to look at every element of a list one after the other and reduce them to a single answer. This is called a fold and can be used on the following functions:
```
sqlparse: drop_index_def -> DROP INDEX            FROM table 
          drop_index_def -> DROP INDEX index_name            
          drop_index_def -> DROP INDEX index_name FROM table 
```


----------
