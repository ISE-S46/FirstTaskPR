*** Settings ***
Resource    ${CURDIR}/../resources/import.resource

# need to be declared with *** Test Cases *** to function
*** Test Cases ***
Scalar Test
	[Tags]    scalar    # for running specific testcases based on tag
	common.ScalarTest

List Test
    common.ListTest

Dictionary Test
    common.DictionaryTest

Basic For Loop
    common.BasicForLoop

Use For With Range Number
    common.UseForWithRangeNumber

Run Keyword If
    common.RunKeywordIf