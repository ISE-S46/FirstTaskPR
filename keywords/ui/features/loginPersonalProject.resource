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