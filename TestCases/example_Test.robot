*** Settings ***
Resource    ../keywords/common/common.resource

# need to be declared with *** Test Cases *** to function
*** Test Cases ***
Scalar test 
	[Tags]    scalar    # for running specific testcases based on tag
	${scalar_example}    Set variable    Hello    # Scalar variables (str, num)
	Log    ${scalar_example}    console=yes
	Should be equal    Hello    ${scalar_example}

List Test
    Log    First fruit: ${FRUITS}[0]    # Apple
    Log    Second fruit: ${FRUITS}[1]    # Orange

    # List For loop
    FOR    ${fruit}    IN    @{FRUITS2}
        Log    Current fruit: ${fruit}
    END

Dictionary Test
    # Should Be Equal keyword check 1st argument equal to 2nd arguments or not
    Should Be Equal    ${USER}[name]    John
    Should Be Equal    ${USER}[age]    30
    Should Be Equal    ${USER}[email]    john@example.com

Basic for loop
    @{ITEMS}=    Create List    Item1    Item2    Item3
    FOR    ${item}    IN    @{ITEMS}
        Log    Processing ${item}
    END

Use For with range number
    FOR    ${i}    IN RANGE    1    6
        Log    Round ${i}
    END

RunKeywordIf
    ${status}    Set variable    PASS

    Run Keyword If    '${status}' == 'PASS'    Log    ผ่านการทดสอบ    # same as if else
    ...    ELSE    Log    ไม่ผ่านการทดสอบ