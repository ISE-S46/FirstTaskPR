*** Settings ***
Documentation    ทดสอบการล็อกอิน
Resource    ../keywords/common/common.resource
Resource    ../keywords/ui/features/login.resource

*** Test Cases ***
ล็อกอินสำเร็จด้วยข้อมูลถูกต้อง
    [Documentation]    ทดสอบล็อกอินสำเร็จเมื่อกรอกข้อมูลถูกต้อง
    [Tags]    login    positive
    LoginSuccess
    [Teardown]    ปิดเบราว์เซอร์

ล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Documentation]    ทดสอบล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Tags]    login    negative
    LoginFailed
    [Teardown]    ปิดเบราว์เซอร์

Testlink
    เปิดหน้าล็อกอิน
    การจัดการหลายแท็บ
    Close Browser

TestUpload
    เปิดหน้าล็อกอิน
    Choose File    id=fileInput    ${EXECDIR}/requirements.txt    # Execdir = root dir
    Close Browser

Test Missing Element
    [Tags]    err
    เปิดหน้าล็อกอิน
    Run Keyword And Expect Error    *nonexistent-element*    Click Element    id=nonexistent-element
    [Teardown]    ปิดเบราว์เซอร์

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