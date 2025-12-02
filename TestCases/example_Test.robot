*** Settings ***
Resource    ../Settings/KeySetting.robot
Resource    ../Variables/exampleVar.resource

*** Variables ***
@{FRUITS}    Apple    Orange    Banana    # declare list variable(array) in test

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

TestIF
    Open Browser    https://example.com    chrome

    ${status}    Run Keyword And Return Status    Page Should Contain    Error
    # Run Keyword And Return Status executes the specified keyword and returns its execution status 
    # as a boolean without failing the test case, even if the keyword itself fails.

    # ${status} contains a boolean value: True if page contains the error text, False if page does not contain the error text

    # ${Status} return false which result in screenshot but "Run Keyword And Return Status" make test case not fail
    IF    ${status}
        Log    พบข้อผิดพลาด
    ELSE
        Log    การทำงานสำเร็จ
    END

    Should Be Equal    ${status}    ${False}

    Close Browser

RunKeywordIf
    ${status}    Set variable    PASS

    Run Keyword If    '${status}' == 'PASS'    Log    ผ่านการทดสอบ    # same as if else
    ...    ELSE    Log    ไม่ผ่านการทดสอบ