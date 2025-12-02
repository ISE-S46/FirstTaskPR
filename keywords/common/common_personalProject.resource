*** Settings ***
Resource    ../../resources/import.resource

*** Variables ***
${BROWSER}        chrome
${URL}            http://127.0.0.1:80
${VALID_USER}     demo@demo.com
${VALID_PASSWORD}  12345
${TIMEOUT}        10s

*** Keywords ***
เปิดหน้าล็อกอิน
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=loginEmail    ${TIMEOUT}

กรอกข้อมูลล็อกอิน
    [Arguments]    ${username}    ${password}
    Input Text    id=loginEmail   ${username}
    Input Password    id=loginPassword    ${password}

กดปุ่มล็อกอิน
    Click Button    css=.Login
    Sleep    1s

ตรวจสอบการล็อกอินสำเร็จ
    Wait Until Page Contains    Your CSV Files    ${TIMEOUT}
    Page Should Contain    Upload New CSV File

ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    Wait Until Element Is Visible    css=.error-message    ${TIMEOUT}
    Element Should Contain    css=.error-message    Invalid

ปิดเบราว์เซอร์
    Capture Page Screenshot
    Close Browser