## plsqlScript: ##

![](diagram/plsqlScript.png)

````sql

`                                `
<div>

[plsqlScript](#plsqlScript "plsqlScript")

````

<div>

         ::= [plsqlUnit](#plsqlUnit "plsqlUnit")+

````

````

no references


## plsqlUnit: ##

![](diagram/plsqlUnit.png)

````sql

`                                `
<div>

[plsqlUnit](#plsqlUnit "plsqlUnit")

````

<div>

         ::= [sqlplusCommand](#sqlplusCommand "sqlplusCommand")?
[createPackage](#createPackage "createPackage")

````

````

referenced by:

-   [plsqlScript](#plsqlScript "plsqlScript")


## createPackage: ##

![](diagram/createPackage.png)

````sql

`                                `
<div>

[createPackage](#createPackage "createPackage")

````

<div>

         ::= 'CREATE' ( 'OR' 'REPLACE' )? ( 'EDITIONABLE' |
'NONEDITIONABLE' )? 'PACKAGE'
[plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource") ';' '/'?

````

````

referenced by:

-   [plsqlUnit](#plsqlUnit "plsqlUnit")


## sqlplusCommand: ##

![](diagram/sqlplusCommand.png)

````sql

`                                `
<div>

[sqlplusCommand](#sqlplusCommand "sqlplusCommand")

````

<div>

         ::= 'SET' 'DEFINE' ( 'OFF' | 'ON' )

````

````

referenced by:

-   [plsqlUnit](#plsqlUnit "plsqlUnit")


## plsqlPackageSource: ##

![](diagram/plsqlPackageSource.png)

````sql

`                                `
<div>

[plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")

````

<div>

         ::= [NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") )?
[sharingClause](#sharingClause "sharingClause")?
[plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")\*
( 'IS' | 'AS' ) [MAN\_PAGE](#MAN_PAGE "MAN_PAGE")? (
[packageItemSimple](#packageItemSimple "packageItemSimple") |
[packageItemConditional](#packageItemConditional "packageItemConditional")
)\* 'END' [NAME](#NAME "NAME")?

````

````

referenced by:

-   [createPackage](#createPackage "createPackage")


## privilegeRoleAnnotationList: ##

![](diagram/privilegeRoleAnnotationList.png)

````sql

`                                `
<div>

[privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")

````

<div>

         ::= (
[apiGroupAnnotation](#apiGroupAnnotation "apiGroupAnnotation") |
[objectPrivilegeAnnotation](#objectPrivilegeAnnotation "objectPrivilegeAnnotation")
|
[systemPrivilegeAnnotation](#systemPrivilegeAnnotation "systemPrivilegeAnnotation")
)+

````

````

referenced by:

-   [functionAnnotation](#functionAnnotation "functionAnnotation")
-   [procedureAnnotation](#procedureAnnotation "procedureAnnotation")


## apiGroupAnnotation: ##

![](diagram/apiGroupAnnotation.png)

````sql

`                                `
<div>

[apiGroupAnnotation](#apiGroupAnnotation "apiGroupAnnotation")

````

<div>

         ::= '--&lt;&gt;' 'API\_GROUP' '=' [NAME](#NAME "NAME")

````

````

referenced by:

-   [privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")


## as\_is: ##

![](diagram/as_is.png)

````sql

`                                `
<div>

[as\_is](#as_is "as_is")    ::= 'AS'

````

<div>

           | 'IS'

````

````

no references


## objectPrivilegeAnnotation: ##

![](diagram/objectPrivilegeAnnotation.png)

````sql

`                                `
<div>

[objectPrivilegeAnnotation](#objectPrivilegeAnnotation "objectPrivilegeAnnotation")

````

<div>

         ::= '--&lt;&gt;' 'OBJECT\_PRIVILEGE'
[objectPrivilegeType](#objectPrivilegeType "objectPrivilegeType") '='
[NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") )?

````

````

referenced by:

-   [privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")


## systemPrivilegeAnnotation: ##

![](diagram/systemPrivilegeAnnotation.png)

````sql

`                                `
<div>

[systemPrivilegeAnnotation](#systemPrivilegeAnnotation "systemPrivilegeAnnotation")

````

<div>

         ::= '--&lt;&gt;' 'SYSTEM\_PRIVILEGE' '='
[systemPrivilegeType](#systemPrivilegeType "systemPrivilegeType")

````

````

referenced by:

-   [privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")


## objectPrivilegeType: ##

![](diagram/objectPrivilegeType.png)

````sql

`                                `
<div>

[objectPrivilegeType](#objectPrivilegeType "objectPrivilegeType")

````

<div>

         ::= 'INDEX'

````

<div>

           | [NAME](#NAME "NAME") ( [NAME](#NAME "NAME")
[NAME](#NAME "NAME")? )?

````

<div>

           | 'ON' 'COMMIT' 'REFRESH'

````

````

referenced by:

-   [objectPrivilegeAnnotation](#objectPrivilegeAnnotation "objectPrivilegeAnnotation")


## packageItem: ##

![](diagram/packageItem.png)

````sql

`                                `
<div>

[packageItem](#packageItem "packageItem")

````

<div>

         ::= [itemDeclaration](#itemDeclaration "itemDeclaration")

````

<div>

           |
[packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")

````

<div>

           |
[packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")

````

<div>

           | [typeDefinition](#typeDefinition "typeDefinition")

````

````

referenced by:

-   [packageItemConditional](#packageItemConditional "packageItemConditional")
-   [packageItemSimple](#packageItemSimple "packageItemSimple")


## sharingClause: ##

![](diagram/sharingClause.png)

````sql

`                                `
<div>

[sharingClause](#sharingClause "sharingClause")

````

<div>

         ::= 'SHARING' '=' ( 'METADATA' | 'NONE' )

````

````

referenced by:

-   [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")


## systemPrivilegeType: ##

![](diagram/systemPrivilegeType.png)

````sql

`                                `
<div>

[systemPrivilegeType](#systemPrivilegeType "systemPrivilegeType")

````

<div>

         ::= [NAME](#NAME "NAME") ( ( ( 'ANY' | [NAME](#NAME "NAME") )
[NAME](#NAME "NAME") )? [NAME](#NAME "NAME")? | 'ANY' 'TABLE' )

````

<div>

           | 'CREATE' ( ( 'ANY' | [NAME](#NAME "NAME") )?
[NAME](#NAME "NAME") | 'PROCEDURE' | 'TABLE' | 'TRIGGER' | 'TYPE' )

````

<div>

           | 'SET' 'CONTAINER'

````

````

referenced by:

-   [systemPrivilegeAnnotation](#systemPrivilegeAnnotation "systemPrivilegeAnnotation")


## accessibleByClause: ##

![](diagram/accessibleByClause.png)

````sql

`                                `
<div>

[accessibleByClause](#accessibleByClause "accessibleByClause")

````

<div>

         ::= 'ACCESSIBLE' 'BY' '(' [accessor](#accessor "accessor")+ ')'

````

````

referenced by:

-   [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")
-   [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")
-   [plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")


## defaultCollationClause: ##

![](diagram/defaultCollationClause.png)

````sql

`                                `
<div>

[defaultCollationClause](#defaultCollationClause "defaultCollationClause")

````

<div>

         ::= 'DEFAULT' 'COLLATION' 'USING\_NLS\_COMP'

````

````

referenced by:

-   [plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")


## invokerRightsClause: ##

![](diagram/invokerRightsClause.png)

````sql

`                                `
<div>

[invokerRightsClause](#invokerRightsClause "invokerRightsClause")

````

<div>

         ::= 'AUTHID' ( 'CURRENT\_USER' | 'DEFINER' )

````

````

referenced by:

-   [plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")


## itemDeclaration: ##

![](diagram/itemDeclaration.png)

````sql

`                                `
<div>

[itemDeclaration](#itemDeclaration "itemDeclaration")

````

<div>

         ::=
[constantDeclaration](#constantDeclaration "constantDeclaration")

````

<div>

           |
[exceptionDeclaration](#exceptionDeclaration "exceptionDeclaration")

````

<div>

           | [pragmaDeclaration](#pragmaDeclaration "pragmaDeclaration")

````

<div>

           |
[variableDeclaration](#variableDeclaration "variableDeclaration")

````

````

referenced by:

-   [packageItem](#packageItem "packageItem")


## packageFunctionDeclaration: ##

![](diagram/packageFunctionDeclaration.png)

````sql

`                                `
<div>

[packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")

````

<div>

         ::=
[apiHiddenAnnotation](#apiHiddenAnnotation "apiHiddenAnnotation")?
[functionAnnotation](#functionAnnotation "functionAnnotation")?
[functionHeading](#functionHeading "functionHeading")
[packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")\*
'MAN\_PAGE'? ';'

````

````

referenced by:

-   [packageItem](#packageItem "packageItem")


## packageItemConditional: ##

![](diagram/packageItemConditional.png)

````sql

`                                `
<div>

[packageItemConditional](#packageItemConditional "packageItemConditional")

````

<div>

         ::= ( '\$IF' | '\$ELSIF' )
[expression](#expression "expression") '\$THEN'
[packageItem](#packageItem "packageItem") '\$END'?

````

<div>

           | '\$ELSE' [packageItem](#packageItem "packageItem") '\$END'

````

````

referenced by:

-   [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")


## packageItemSimple: ##

![](diagram/packageItemSimple.png)

````sql

`                                `
<div>

[packageItemSimple](#packageItemSimple "packageItemSimple")

````

<div>

         ::= [packageItem](#packageItem "packageItem")

````

````

referenced by:

-   [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")


## plsqlPackageSourceAttribute: ##

![](diagram/plsqlPackageSourceAttribute.png)

````sql

`                                `
<div>

[plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")

````

<div>

         ::=
[accessibleByClause](#accessibleByClause "accessibleByClause")

````

<div>

           |
[defaultCollationClause](#defaultCollationClause "defaultCollationClause")

````

<div>

           |
[invokerRightsClause](#invokerRightsClause "invokerRightsClause")

````

````

referenced by:

-   [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")


## packageProcedureDeclaration: ##

![](diagram/packageProcedureDeclaration.png)

````sql

`                                `
<div>

[packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")

````

<div>

         ::=
[apiHiddenAnnotation](#apiHiddenAnnotation "apiHiddenAnnotation")?
[procedureAnnotation](#procedureAnnotation "procedureAnnotation")?
[procedureHeading](#procedureHeading "procedureHeading")
[accessibleByClause](#accessibleByClause "accessibleByClause")?
'MAN\_PAGE'? ';'

````

````

referenced by:

-   [packageItem](#packageItem "packageItem")


## typeDefinition: ##

![](diagram/typeDefinition.png)

````sql

`                                `
<div>

[typeDefinition](#typeDefinition "typeDefinition")

````

<div>

         ::=
[collectionTypeDefinition](#collectionTypeDefinition "collectionTypeDefinition")

````

<div>

           |
[recordTypeDefinition](#recordTypeDefinition "recordTypeDefinition")

````

<div>

           |
[refCursorTypeDefinition](#refCursorTypeDefinition "refCursorTypeDefinition")

````

<div>

           | [subtypeDefinition](#subtypeDefinition "subtypeDefinition")

````

````

referenced by:

-   [packageItem](#packageItem "packageItem")


## collectionTypeDefinition: ##

![](diagram/collectionTypeDefinition.png)

````sql

`                                `
<div>

[collectionTypeDefinition](#collectionTypeDefinition "collectionTypeDefinition")

````

<div>

         ::= 'TYPE' [NAME](#NAME "NAME") 'IS' (
[assocArrayTypeDef](#assocArrayTypeDef "assocArrayTypeDef") |
[varrayTypeDef](#varrayTypeDef "varrayTypeDef") ) ';'

````

````

referenced by:

-   [typeDefinition](#typeDefinition "typeDefinition")


## constantDeclaration: ##

![](diagram/constantDeclaration.png)

````sql

`                                `
<div>

[constantDeclaration](#constantDeclaration "constantDeclaration")

````

<div>

         ::= [NAME](#NAME "NAME") 'CONSTANT' (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) ( 'NOT' 'NULL' )?
[default](#default "default") ';'

````

````

referenced by:

-   [itemDeclaration](#itemDeclaration "itemDeclaration")


## exceptionDeclaration: ##

![](diagram/exceptionDeclaration.png)

````sql

`                                `
<div>

[exceptionDeclaration](#exceptionDeclaration "exceptionDeclaration")

````

<div>

         ::= [NAME](#NAME "NAME") 'EXCEPTION' ';'

````

````

referenced by:

-   [itemDeclaration](#itemDeclaration "itemDeclaration")


## functionAnnotation: ##

![](diagram/functionAnnotation.png)

````sql

`                                `
<div>

[functionAnnotation](#functionAnnotation "functionAnnotation")

````

<div>

         ::=
[privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")

````

````

referenced by:

-   [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")


## functionHeading: ##

![](diagram/functionHeading.png)

````sql

`                                `
<div>

[functionHeading](#functionHeading "functionHeading")

````

<div>

         ::= 'FUNCTION' [nameExtended](#nameExtended "nameExtended") (
'(' ( [parameterAnnotation](#parameterAnnotation "parameterAnnotation")?
[parameterDeclaration](#parameterDeclaration "parameterDeclaration") )+
')' )? 'RETURN' ( [dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") )

````

````

referenced by:

-   [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")


## pragmaDeclaration: ##

![](diagram/pragmaDeclaration.png)

````sql

`                                `
<div>

[pragmaDeclaration](#pragmaDeclaration "pragmaDeclaration")

````

<div>

         ::= 'PRAGMA' ( ( 'EXCEPTION\_INIT' | 'RESTRICT\_REFERENCES' )
[pragmaParameter](#pragmaParameter "pragmaParameter") |
'SERIALLY\_REUSABLE' | 'UDF' )

````

````

referenced by:

-   [itemDeclaration](#itemDeclaration "itemDeclaration")


## procedureAnnotation: ##

![](diagram/procedureAnnotation.png)

````sql

`                                `
<div>

[procedureAnnotation](#procedureAnnotation "procedureAnnotation")

````

<div>

         ::=
[privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")

````

````

referenced by:

-   [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")


## procedureHeading: ##

![](diagram/procedureHeading.png)

````sql

`                                `
<div>

[procedureHeading](#procedureHeading "procedureHeading")

````

<div>

         ::= 'PROCEDURE' [NAME](#NAME "NAME") ( '(' (
[parameterAnnotation](#parameterAnnotation "parameterAnnotation")?
[parameterDeclaration](#parameterDeclaration "parameterDeclaration") )+
')' )?

````

````

referenced by:

-   [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")


## recordTypeDefinition: ##

![](diagram/recordTypeDefinition.png)

````sql

`                                `
<div>

[recordTypeDefinition](#recordTypeDefinition "recordTypeDefinition")

````

<div>

         ::= 'TYPE' [NAME](#NAME "NAME") 'IS' 'RECORD' '('
[fieldDefinition](#fieldDefinition "fieldDefinition") ( ','
[fieldDefinition](#fieldDefinition "fieldDefinition") )\* ')' ';'

````

````

referenced by:

-   [typeDefinition](#typeDefinition "typeDefinition")


## refCursorTypeDefinition: ##

![](diagram/refCursorTypeDefinition.png)

````sql

`                                `
<div>

[refCursorTypeDefinition](#refCursorTypeDefinition "refCursorTypeDefinition")

````

<div>

         ::= 'TYPE' [NAME](#NAME "NAME") 'IS' 'REF' 'CURSOR' 'RETURN'
[NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") '.' [NAME](#NAME "NAME")
'%TYPE'? | ( '.' [NAME](#NAME "NAME") )? ( '%ROWTYPE' | '%TYPE' )? )?
';'

````

````

referenced by:

-   [typeDefinition](#typeDefinition "typeDefinition")


## subtypeDefinition: ##

![](diagram/subtypeDefinition.png)

````sql

`                                `
<div>

[subtypeDefinition](#subtypeDefinition "subtypeDefinition")

````

<div>

         ::= 'SUBTYPE' [NAME](#NAME "NAME") 'IS' (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) ( 'NOT' 'NULL' )? ';'

````

````

referenced by:

-   [typeDefinition](#typeDefinition "typeDefinition")


## variableDeclaration: ##

![](diagram/variableDeclaration.png)

````sql

`                                `
<div>

[variableDeclaration](#variableDeclaration "variableDeclaration")

````

<div>

         ::= [NAME](#NAME "NAME") (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) ( 'NOT' 'NULL' )?
[default](#default "default")? ';'

````

````

referenced by:

-   [itemDeclaration](#itemDeclaration "itemDeclaration")


## accessor: ##

![](diagram/accessor.png)

````sql

`                                `
<div>

[accessor](#accessor "accessor") ::= [unitKind](#unitKind "unitKind")?
[NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") )?

````

````

referenced by:

-   [accessibleByClause](#accessibleByClause "accessibleByClause")


## apiHiddenAnnotation: ##

![](diagram/apiHiddenAnnotation.png)

````sql

`                                `
<div>

[apiHiddenAnnotation](#apiHiddenAnnotation "apiHiddenAnnotation")

````

<div>

         ::= '--&lt;&gt;' 'API\_HIDDEN' '=' 'TRUE'

````

````

referenced by:

-   [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")
-   [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")


## assocArrayTypeDef: ##

![](diagram/assocArrayTypeDef.png)

````sql

`                                `
<div>

[assocArrayTypeDef](#assocArrayTypeDef "assocArrayTypeDef")

````

<div>

         ::= 'TABLE' 'OF' ( [dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) ( [NOT](#NOT "NOT")
[NULL](#NULL "NULL") )? ( 'INDEX' 'BY' (
[dataType\_2](#dataType_2 "dataType_2") | 'LONG' ) )?

````

````

referenced by:

-   [collectionTypeDefinition](#collectionTypeDefinition "collectionTypeDefinition")


## dataType\_1: ##

![](diagram/dataType_1.png)

````sql

`                                `
<div>

[dataType\_1](#dataType_1 "dataType_1")

````

<div>

         ::= 'BFILE'

````

<div>

           | 'BINARY\_DOUBLE'

````

<div>

           | 'BINARY\_FLOAT'

````

<div>

           | 'BLOB'

````

<div>

           | 'BOOLEAN'

````

<div>

           | ( 'CHAR' | 'VARCHAR2' ) ( '(' [INTNUM](#INTNUM "INTNUM") (
'BYTE' | 'CHAR' )? ')' )?

````

<div>

           | 'CLOB'

````

<div>

           | 'DATE'

````

<div>

           | ( 'FLOAT' | 'UROWID' ) ( '(' [INTNUM](#INTNUM "INTNUM") ')'
)?

````

<div>

           | 'INTERVAL' ( 'DAY' ( '(' [INTNUM](#INTNUM "INTNUM") ')' )?
'TO' 'SECOND' ( '(' [INTNUM](#INTNUM "INTNUM") ')' )? | 'YEAR' ( '('
[INTNUM](#INTNUM "INTNUM") ')' )? 'TO' 'MONTH' )

````

<div>

           | 'LONG'? 'RAW'

````

<div>

           | [NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") ( '.'
[NAME](#NAME "NAME") )? )?

````

<div>

           | ( 'NCHAR' | 'NVARCHAR2' | 'RAW' ) '('
[INTNUM](#INTNUM "INTNUM") ')'

````

<div>

           | 'NCLOB'

````

<div>

           | 'NUMBER' ( '(' [INTNUM](#INTNUM "INTNUM") ( ','
[INTNUM](#INTNUM "INTNUM") )? ')' )?

````

<div>

           | 'REF' 'CURSOR'

````

<div>

           | 'ROWID'

````

<div>

           | 'TIMESTAMP' ( '(' [INTNUM](#INTNUM "INTNUM") ')' )? (
'WITH' 'LOCAL'? 'TIME' 'ZONE' )?

````

<div>

           | 'VARCHAR2' ( '(' [INTNUM](#INTNUM "INTNUM") ( 'BYTE' |
'CHAR' ) ')' )?

````

<div>

           | 'XMLTYPE'

````

````

referenced by:

-   [assocArrayTypeDef](#assocArrayTypeDef "assocArrayTypeDef")
-   [constantDeclaration](#constantDeclaration "constantDeclaration")
-   [fieldDefinition](#fieldDefinition "fieldDefinition")
-   [functionHeading](#functionHeading "functionHeading")
-   [parameterDeclaration](#parameterDeclaration "parameterDeclaration")
-   [subtypeDefinition](#subtypeDefinition "subtypeDefinition")
-   [variableDeclaration](#variableDeclaration "variableDeclaration")
-   [varrayTypeDef](#varrayTypeDef "varrayTypeDef")


## dataType\_2: ##

![](diagram/dataType_2.png)

````sql

`                                `
<div>

[dataType\_2](#dataType_2 "dataType_2")

````

<div>

         ::= 'BINARY\_INTEGER'

````

<div>

           | [NAME](#NAME "NAME") ( ( '.' [NAME](#NAME "NAME") )? (
'%ROWTYPE' | '%TYPE' )? | '.' [NAME](#NAME "NAME") '.'
[NAME](#NAME "NAME") '%TYPE'? )

````

<div>

           | 'PLS\_INTEGER'

````

<div>

           | 'VARCHAR2' '(' [INTNUM](#INTNUM "INTNUM") ')'

````

````

referenced by:

-   [assocArrayTypeDef](#assocArrayTypeDef "assocArrayTypeDef")
-   [constantDeclaration](#constantDeclaration "constantDeclaration")
-   [fieldDefinition](#fieldDefinition "fieldDefinition")
-   [functionHeading](#functionHeading "functionHeading")
-   [parameterDeclaration](#parameterDeclaration "parameterDeclaration")
-   [subtypeDefinition](#subtypeDefinition "subtypeDefinition")
-   [variableDeclaration](#variableDeclaration "variableDeclaration")
-   [varrayTypeDef](#varrayTypeDef "varrayTypeDef")


## fieldDefinition: ##

![](diagram/fieldDefinition.png)

````sql

`                                `
<div>

[fieldDefinition](#fieldDefinition "fieldDefinition")

````

<div>

         ::= [nameExtended](#nameExtended "nameExtended") (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) ( ( 'NOT' 'NULL' )?
[default](#default "default") )?

````

````

referenced by:

-   [recordTypeDefinition](#recordTypeDefinition "recordTypeDefinition")


## packageFunctionDeclarationAttribute: ##

![](diagram/packageFunctionDeclarationAttribute.png){width="261"
height="213"}

````sql

`                                `
<div>

[packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")

````

<div>

         ::=
[accessibleByClause](#accessibleByClause "accessibleByClause")

````

<div>

           | 'DETERMINISTIC'

````

<div>

           |
[parallelEnabledClause](#parallelEnabledClause "parallelEnabledClause")

````

<div>

           | [pipelinedClause](#pipelinedClause "pipelinedClause")

````

<div>

           | [resultCacheClause](#resultCacheClause "resultCacheClause")

````

````

referenced by:

-   [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")


## pragmaParameter: ##

![](diagram/pragmaParameter.png)

````sql

`                                `
<div>

[pragmaParameter](#pragmaParameter "pragmaParameter")

````

<div>

         ::= '(' [NAME](#NAME "NAME") ',' ( [INTNEG](#INTNEG "INTNEG") |
[INTNUM](#INTNUM "INTNUM") )

````

<div>

           | ( 'DEFAULT' | [NAME](#NAME "NAME") ) ','
[restrictReferencesList](#restrictReferencesList "restrictReferencesList")
')'

````

````

referenced by:

-   [pragmaDeclaration](#pragmaDeclaration "pragmaDeclaration")


## varrayTypeDef: ##

![](diagram/varrayTypeDef.png)

````sql

`                                `
<div>

[varrayTypeDef](#varrayTypeDef "varrayTypeDef")

````

<div>

         ::= ( 'VARYING'? 'ARRAY' | 'VARRAY' ) '('
[INTNUM](#INTNUM "INTNUM") ')' 'OF' (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) ( 'NOT' 'NULL' )?

````

````

referenced by:

-   [collectionTypeDefinition](#collectionTypeDefinition "collectionTypeDefinition")


## nameExtended: ##

![](diagram/nameExtended.png)

````sql

`                                `
<div>

[nameExtended](#nameExtended "nameExtended")

````

<div>

         ::= 'API\_GROUP'

````

<div>

           | 'FALSE'

````

<div>

           | [NAME](#NAME "NAME")

````

<div>

           | 'NONE'

````

<div>

           | 'TRUE'

````

````

referenced by:

-   [fieldDefinition](#fieldDefinition "fieldDefinition")
-   [functionHeading](#functionHeading "functionHeading")


## parameterDeclaration: ##

![](diagram/parameterDeclaration.png)

````sql

`                                `
<div>

[parameterDeclaration](#parameterDeclaration "parameterDeclaration")

````

<div>

         ::= [NAME](#NAME "NAME") 'IN'? (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") ) [default](#default "default")?

````

<div>

           | 'IN'? 'OUT' 'NOCOPY'? (
[dataType\_1](#dataType_1 "dataType_1") |
[dataType\_2](#dataType_2 "dataType_2") )

````

````

referenced by:

-   [functionHeading](#functionHeading "functionHeading")
-   [procedureHeading](#procedureHeading "procedureHeading")


## restrictReferencesList: ##

![](diagram/restrictReferencesList.png)

````sql

`                                `
<div>

[restrictReferencesList](#restrictReferencesList "restrictReferencesList")

````

<div>

         ::= ( ( 'RNDS' | 'RNPS' | 'TRUST' | 'WNDS' | 'WNPS' ) ','? )+

````

````

referenced by:

-   [pragmaParameter](#pragmaParameter "pragmaParameter")


## unitKind: ##

![](diagram/unitKind.png)

````sql

`                                `
<div>

[unitKind](#unitKind "unitKind") ::= 'FUNCTION'

````

<div>

           | 'PROCEDURE'

````

<div>

           | 'PACKAGE'

````

<div>

           | 'TRIGGER'

````

<div>

           | 'TYPE'

````

````

referenced by:

-   [accessor](#accessor "accessor")


## default: ##

![](diagram/default.png)

````sql

`                                `
<div>

[default](#default "default")  ::= ( ':=' | 'DEFAULT' )
[expression](#expression "expression")

````

````

referenced by:

-   [constantDeclaration](#constantDeclaration "constantDeclaration")
-   [fieldDefinition](#fieldDefinition "fieldDefinition")
-   [parameterDeclaration](#parameterDeclaration "parameterDeclaration")
-   [variableDeclaration](#variableDeclaration "variableDeclaration")


## expression: ##

![](diagram/expression.png)

````sql

`                                `
<div>

[expression](#expression "expression")

````

<div>

         ::= [columnRef](#columnRef "columnRef")

````

<div>

           | [functionRef](#functionRef "functionRef")

````

<div>

           | [literal](#literal "literal")

````

<div>

           | [NULLX](#NULLX "NULLX")

````

<div>

           | [parameterRef](#parameterRef "parameterRef")

````

<div>

           | '(' [expression](#expression "expression") ')'

````

<div>

           | ( 'NOT' |
[unaryAddOrSubtract](#unaryAddOrSubtract "unaryAddOrSubtract") |
[expression](#expression "expression") ( 'AND' | 'OR' | '+' | '-' | '/'
| '\*' | '||' | '=' | [COMPARISON](#COMPARISON "COMPARISON") ) )
[expression](#expression "expression")

````

````

referenced by:

-   [default](#default "default")
-   [expression](#expression "expression")
-   [functionArg](#functionArg "functionArg")
-   [packageItemConditional](#packageItemConditional "packageItemConditional")
-   [streamingClause](#streamingClause "streamingClause")


## parallelEnabledClause: ##

![](diagram/parallelEnabledClause.png)

````sql

`                                `
<div>

[parallelEnabledClause](#parallelEnabledClause "parallelEnabledClause")

````

<div>

         ::= 'PARALLEL\_ENABLED' '(' 'PARTITION' [NAME](#NAME "NAME")
'BY' 'ANY'

````

<div>

           | ( 'HASH' | 'RANGE' ) '('
[columnRef](#columnRef "columnRef") ( ','
[columnRef](#columnRef "columnRef") )\* ')'
[streamingClause](#streamingClause "streamingClause")?

````

<div>

           | 'VALUE' '(' [columnRef](#columnRef "columnRef") ')' ')'

````

````

referenced by:

-   [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")


## pipelinedClause: ##

![](diagram/pipelinedClause.png)

````sql

`                                `
<div>

[pipelinedClause](#pipelinedClause "pipelinedClause")

````

<div>

         ::= 'PIPELINED' ( ( 'ROW' | 'TABLE' ) 'POLYMORPHIC' )? 'USING'
[NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") )?

````

````

referenced by:

-   [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")


## resultCacheClause: ##

![](diagram/resultCacheClause.png)

````sql

`                                `
<div>

[resultCacheClause](#resultCacheClause "resultCacheClause")

````

<div>

         ::= 'RESULT\_CACHE' ( 'RELIES\_ON' '('
[dataSource](#dataSource "dataSource") ( ','
[dataSource](#dataSource "dataSource") )\* ')' )?

````

````

referenced by:

-   [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")


## columnRef: ##

![](diagram/columnRef.png)

````sql

`                                `
<div>

[columnRef](#columnRef "columnRef")

````

<div>

         ::= [NAME](#NAME "NAME") ( ( '.' [NAME](#NAME "NAME") ( '.'
[NAME](#NAME "NAME") )? )? ( '(' '+' ')' )? | '.' ( [NAME](#NAME "NAME")
'.' )? '\*' )

````

````

referenced by:

-   [expression](#expression "expression")
-   [parallelEnabledClause](#parallelEnabledClause "parallelEnabledClause")
-   [streamingClause](#streamingClause "streamingClause")


## streamingClause: ##

![](diagram/streamingClause.png)

````sql

`                                `
<div>

[streamingClause](#streamingClause "streamingClause")

````

<div>

         ::= ( 'ORDER' | 'CLUSTER' )
[expression](#expression "expression") 'BY' '('
[columnRef](#columnRef "columnRef") ( ','
[columnRef](#columnRef "columnRef") )\* ')'

````

````

referenced by:

-   [parallelEnabledClause](#parallelEnabledClause "parallelEnabledClause")


## dataSource: ##

![](diagram/dataSource.png)

````sql

`                                `
<div>

[dataSource](#dataSource "dataSource")

````

<div>

         ::= [NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") )?

````

````

referenced by:

-   [resultCacheClause](#resultCacheClause "resultCacheClause")


## functionRef: ##

![](diagram/functionRef.png)

````sql

`                                `
<div>

[functionRef](#functionRef "functionRef")

````

<div>

         ::= [NAME](#NAME "NAME") ( '.' [NAME](#NAME "NAME") ( '.'
[NAME](#NAME "NAME") )? )? ( '('
[functionArg](#functionArg "functionArg")\* ')' )?

````

````

referenced by:

-   [expression](#expression "expression")


## literal: ##

![](diagram/literal.png)

````sql

`                                `
<div>

[literal](#literal "literal")  ::= [APPROXNUM](#APPROXNUM "APPROXNUM")

````

<div>

           | 'FALSE'

````

<div>

           | [INTNUM](#INTNUM "INTNUM")

````

<div>

           | [STRING](#STRING "STRING")

````

<div>

           | 'TRUE'

````

````

referenced by:

-   [expression](#expression "expression")


## parameterRef: ##

![](diagram/parameterRef.png)

````sql

`                                `
<div>

[parameterRef](#parameterRef "parameterRef")

````

<div>

         ::= [PARAMETER](#PARAMETER "PARAMETER") ( 'INDICATOR'?
[PARAMETER](#PARAMETER "PARAMETER") )?

````

````

referenced by:

-   [expression](#expression "expression")


## unaryAddOrSubtract: ##

![](diagram/unaryAddOrSubtract.png)

````sql

`                                `
<div>

[unaryAddOrSubtract](#unaryAddOrSubtract "unaryAddOrSubtract")

````

<div>

         ::= '+'

````

<div>

           | '-'

````

````

referenced by:

-   [expression](#expression "expression")


## functionArg: ##

![](diagram/functionArg.png)

````sql

`                                `
<div>

[functionArg](#functionArg "functionArg")

````

<div>

         ::= ( [NAME](#NAME "NAME") '=&gt;' )?
[expression](#expression "expression")

````

````

referenced by:

-   [functionRef](#functionRef "functionRef")


## COMPARISON: ##

![](diagram/COMPARISON.png)

````sql

`                                `
<div>

[COMPARISON](#COMPARISON "COMPARISON")

````

<div>

         ::= '!='

````

<div>

           | '\^='

````

<div>

           | '&lt;&gt;'

````

<div>

           | '&lt;'

````

<div>

           | '&gt;'

````

<div>

           | '&lt;='

````

<div>

           | '&gt;='

````

````

referenced by:

-   [expression](#expression "expression")


------------------------------------------------------------------------

  --- ------------------------------------------------------------------------------------------------------------------------------ ----------------------------------------------------------------------------------------------------------------------------
      ... generated by [Railroad Diagram Generator](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui"){.signature}   [![](diagram/rr-1.59.1797.png)](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui")
  --- ------------------------------------------------------------------------------------------------------------------------------ ----------------------------------------------------------------------------------------------------------------------------


