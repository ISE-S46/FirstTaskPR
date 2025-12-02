*** Settings ***
Resource    ../../common/common_personalProject.resource

*** Keywords ***
LoginSuccess
    เปิดหน้าล็อกอิน
    กรอกข้อมูลล็อกอิน    ${VALID_USER}    ${VALID_PASSWORD}
    กดปุ่มล็อกอิน
    ตรวจสอบการล็อกอินสำเร็จ
LoginFailed
    เปิดหน้าล็อกอิน
    กรอกข้อมูลล็อกอิน    ${VALID_USER}    รหัสผ่านผิด
    กดปุ่มล็อกอิน
    ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง

DataloadedCorrect
    Wait Until Page Contains Element    xpath=//div[@id='dataset-metadata']    ${TIMEOUT}
    Page Should Contain Element    xpath=//div[@id='filter-section']
    Page Should Contain Element    xpath=//table[@id='csv-table']
    Page Should Contain Element    xpath=//div[@id='graph-section']