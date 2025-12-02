*** Settings ***
Resource    ../Variables/exampleVar.resource

*** Variables ***
@{FRUITS}    Apple    Orange    Banana    # declare list variable(array) in test

# need to be declared with *** Test Cases *** to function
*** Test Cases ***
# test case name
Scalar test 
	[Tags]    scalar    # for running specific testcases based on tag
	${scalar_example}    Set variable    Hello   # Scalar variables (str, num)
	Log    ${scalar_example}    console=yes
	Should be equal    Hello    ${scalar_example}

*** Test Cases ***
List Test
    Log    First fruit: ${FRUITS}[0]    # Apple
    Log    Second fruit: ${FRUITS}[1]   # Orange

    # List For loop
    FOR    ${fruit}    IN    @{FRUITS2}
        Log    Current fruit: ${fruit}
    END

Dictionary Test
    # Should Be Equal keyword check 1st argument equal to 2nd arguments or not
    Should Be Equal    ${USER}[name]     John
    Should Be Equal    ${USER}[age]      30
    Should Be Equal    ${USER}[email]    john@example.com

การวนลูปพื้นฐาน
    @{ITEMS}=    Create List    Item1    Item2    Item3

    FOR    ${item}    IN    @{ITEMS}
        Log    Processing ${item}
    END

การใช้ FOR ด้วยช่วงตัวเลข
    FOR    ${i}    IN RANGE    1    6
        Log    Round ${i}
    END