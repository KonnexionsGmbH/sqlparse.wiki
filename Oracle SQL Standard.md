# sqlparse - LALR grammar based SQL Parser

### Worth mentioning deviations from the Oracle SQL Standard (Version 12c):

----------

- **drop_index_def**

```
sqlparse: drop_index_def -> DROP INDEX            FROM table 
          drop_index_def -> DROP INDEX index_name            
          drop_index_def -> DROP INDEX index_name FROM table 
```

Oracle: ![](https://docs.oracle.com/database/122/SQLRF/img/drop_index.gif)

----------

- **drop_table_def**

```
sqlparse: drop_table_def -> DROP      TABLE        table_list                  
          drop_table_def -> DROP      TABLE        table_list restrict_cascade 
          drop_table_def -> DROP      TABLE exists table_list                  
          drop_table_def -> DROP      TABLE exists table_list restrict_cascade 
          drop_table_def -> DROP NAME TABLE        table_list                  
          drop_table_def -> DROP NAME TABLE        table_list restrict_cascade 
          drop_table_def -> DROP NAME TABLE exists table_list                  
          drop_table_def -> DROP NAME TABLE exists table_list restrict_cascade 
```

Oracle: ![](https://docs.oracle.com/database/122/SQLRF/img/drop_table.gif)

----------
