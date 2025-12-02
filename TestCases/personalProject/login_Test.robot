*** Settings ***
Documentation    ทดสอบการล็อกอิน
Resource    ../../keywords/ui/features/loginPersonalProject.resource

*** Test Cases ***
ล็อกอินสำเร็จด้วยข้อมูลถูกต้อง
    [Documentation]    ทดสอบล็อกอินสำเร็จเมื่อกรอกข้อมูลถูกต้อง
    [Tags]    login    positive    personal
    LoginSuccess
    [Teardown]    ปิดเบราว์เซอร์

ล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Documentation]    ทดสอบล็อกอินล้มเหลวเมื่อรหัสผ่านไม่ถูกต้อง
    [Tags]    login    negative    personal
    LoginFailed
    [Teardown]    ปิดเบราว์เซอร์