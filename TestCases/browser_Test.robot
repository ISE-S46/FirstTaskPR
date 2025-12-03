*** Settings ***
Documentation    ทดสอบการล็อกอิน
Resource    ${CURDIR}/../resources/import.resource
Test Teardown    common.ปิดเบราว์เซอร์

*** Test Cases ***
ล็อกอินสำเร็จด้วยข้อมูลถูกต้อง
    [Documentation]    ทดสอบล็อกอินสำเร็จเมื่อกรอกข้อมูลถูกต้อง
    [Tags]    login    positive
    login.Login Success    web='doc'

ล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Documentation]    ทดสอบล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Tags]    login    negative
    login.Login Fail    web='doc'

Test Link
    [Documentation]    clicking the link should open new tab
    common.เปิดหน้าล็อกอิน    ${url}
    common.การจัดการหลายแท็บ

Test Upload
    [Documentation]    add file to input element in page
    common.เปิดหน้าล็อกอิน    ${url}
    common.InputFilesIntoUploadForms

Test Missing Element
    [Tags]    err
    common.เปิดหน้าล็อกอิน    ${url}
    common.ClickUndefinedDom

Test If
    common.OpenExampleDomain
    common.ifElsePageShouldContain