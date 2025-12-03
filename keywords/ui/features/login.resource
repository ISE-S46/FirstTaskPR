*** Settings ***
Resource    ${CURDIR}/../../common/common.resource
Resource    ${CURDIR}/../../common/common_personalProject.resource

*** Keywords ***
Login Success
    [Arguments]    ${web}
    IF    ${web} == 'doc'
        common.เปิดหน้าล็อกอิน    ${url}
        common.กรอกข้อมูลล็อกอิน    ${valid user}    ${valid password}
        common.กดปุ่มล็อกอิน
        common.ตรวจสอบการล็อกอินสำเร็จ
    ELSE IF    ${web} == 'personal'
        common_personalProject.เปิดหน้าล็อกอิน    ${personal project url}
        common_personalProject.กรอกข้อมูลล็อกอิน    ${personal project valid user}    ${personal project valid password}
        common_personalProject.กดปุ่มล็อกอิน
        common_personalProject.ตรวจสอบการล็อกอินสำเร็จ
    END

Login Fail
    [Arguments]    ${web}
    IF    ${web} == 'doc'
        common.เปิดหน้าล็อกอิน    ${url}
        common.กรอกข้อมูลล็อกอิน    ${valid user}    ${valid password}
        common.กดปุ่มล็อกอิน
        common.ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    ELSE IF    ${web} == 'personal'
        common_personalProject.เปิดหน้าล็อกอิน    ${personal project url}
        common_personalProject.กรอกข้อมูลล็อกอิน    ${personal project valid user}    ${personal project invalid password}
        common_personalProject.กดปุ่มล็อกอิน
        common_personalProject.ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    END