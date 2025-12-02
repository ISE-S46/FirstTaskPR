*** Settings ***
Library    SeleniumLibrary  # Import Library
Resource    ../Variables/global_variables.resource    # import variable names

*** Keywords ***
เปิดหน้าล็อกอิน
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=username    ${TIMEOUT}

กรอกข้อมูลล็อกอิน
    [Arguments]    ${username}    ${password}     # For taking arguments when calling this keyword
    Input Text    id=username    ${username}
    Input Password    id=password    ${password}

กดปุ่มล็อกอิน
    Click Button    id=login-button
    Sleep    1s

ตรวจสอบการล็อกอินสำเร็จ
    Wait Until Page Contains    Welcome    ${TIMEOUT}
    Page Should Contain    Dashboard

ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    Wait Until Page Contains    Invalid password    ${TIMEOUT}
    Page Should Contain Element    //div[contains(@class, 'error-message')]

ปิดเบราว์เซอร์
    # Capture Page Screenshot
    Close Browser