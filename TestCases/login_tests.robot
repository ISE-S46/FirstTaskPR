*** Settings ***
Documentation    ทดสอบการล็อกอิน
Library    SeleniumLibrary
Resource    ../Keywords/login_keywords.resource
Resource    ../Keywords/extra_keywords.resource

*** Test Cases ***
ล็อกอินสำเร็จด้วยข้อมูลถูกต้อง
    [Documentation]    ทดสอบล็อกอินสำเร็จเมื่อกรอกข้อมูลถูกต้อง
    [Tags]    login    positive
    เปิดหน้าล็อกอิน
    กรอกข้อมูลล็อกอิน    ${VALID_USER}    ${VALID_PASSWORD}
    กดปุ่มล็อกอิน
    ตรวจสอบการล็อกอินสำเร็จ
    [Teardown]    ปิดเบราว์เซอร์

ล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Documentation]    ทดสอบล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Tags]    login    negative
    เปิดหน้าล็อกอิน
    กรอกข้อมูลล็อกอิน    ${VALID_USER}    รหัสผ่านผิด
    กดปุ่มล็อกอิน
    ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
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