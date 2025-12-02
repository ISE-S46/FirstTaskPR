*** Settings ***
Documentation     ทดสอบการล็อกอิน
Library           SeleniumLibrary
Resource          ../Keywords/login_keywords.resource
# Resource          ../Variables/global_variables.resource

*** Test Cases ***
Screenshot
    [Tags]    shot
    เปิดหน้าล็อกอิน
    Capture Page Screenshot    filename=screenshot.png
    [Teardown]    ปิดเบราว์เซอร์

*** Test Cases ***
Test Missing Element
    [Tags]    err
    เปิดหน้าล็อกอิน
    Run Keyword And Expect Error    *nonexistent-element*    Click Element    id=nonexistent-element
    [Teardown]    ปิดเบราว์เซอร์

*** Test Cases ***
การใช้เงื่อนไข
    [Tags]    TestIf
    ${status}=    Run Keyword And Return Status    Page Should Contain    Error

    IF    ${status}
        Log    พบข้อผิดพลาด
    ELSE
        Log    การทำงานสำเร็จ
    END

*** Test Cases ***
การใช้เงื่อนไข2
    [Tags]    if2
    ${status}    Set variable    PASS

    Run Keyword If    '${status}' == 'PASS'    Log    ผ่านการทดสอบ
    ...    ELSE    Log    ไม่ผ่านการทดสอบ