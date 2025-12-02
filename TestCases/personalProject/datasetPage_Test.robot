*** Settings ***
Documentation    check if dataset page display correctly or not
Resource    ../../keywords/ui/features/loginPersonalProject.resource

*** Test Cases ***
Access from UI
    [Documentation]    
    [Tags]    login    positive    personal    dataset
    LoginSuccess
    Wait Until Element Is Visible    xpath=//a[@href='/datasets/1']    ${TIMEOUT}
    Click Element    xpath=//a[@href='/datasets/1']
    DataloadedCorrect
    [Teardown]    ปิดเบราว์เซอร์

Access from URL
    [Documentation]    
    [Tags]    login    positive    personal    dataset
    LoginSuccess
    Open Browser    ${URL}/datasets/1    ${BROWSER}
    DataloadedCorrect
    [Teardown]    ปิดเบราว์เซอร์