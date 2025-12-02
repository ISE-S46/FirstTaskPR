*** Settings ***
Resource    ../../resources/import.resource

*** Variables ***
@{FRUITS}    Apple    Orange    Banana    # declare list variable(array) in test
@{FRUITS2}    Grape    Watermelon    melon
&{USER}    name=John    age=30    email=john@example.com     # Dictionary variables
${BROWSER}        chrome
${URL}            http://127.0.0.1:5500/index1.html
${VALID_USER}     test_user
${VALID_PASSWORD}  P@ssw0rd
${TIMEOUT}        10s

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
    Capture Page Screenshot
    Close Browser

การเลือก Element พื้นฐาน
    # เลือกด้วย ID
    Click Element    id=login-button
    # เลือกด้วย XPath
    Click Element    xpath=//button[@id='login-button']
    # เลือกด้วย CSS Selector
    Click Element    css=#login-button

XPath ที่ซับซ้อนขึ้น
    # เลือกด้วยข้อความภายใน
    Click Element    xpath=//button[text()='Log In']
    # เลือกด้วย contains
    Click Element    xpath=//button[contains(@class, 'btn-primary')]
    # เลือกด้วยความสัมพันธ์กับ Element อื่น
    Click Element    xpath=//label[text()='Password']/following-sibling::input 
    # Select html label element that have test "Password" that must also have input element right after
    # <label>Password</label> #this element
    # <input>Enter</input>

การใช้คำสั่งรอ (Wait Commands)
    # รอจนกว่า Element จะปรากฏ
    Wait Until Element Is Visible    id=dashboard    10s

    # รอจนกว่า Element จะหายไป
    Wait Until Element Is Not Visible    id=loading-spinner    10s

    # รอจนกว่าหน้าเว็บจะมีข้อความ
    Wait Until Page Contains    Welcome to Dashboard    10s

    # รอจนกว่า Element จะสามารถคลิกได้
    Wait Until Element Is Enabled    id=submit-button    10s

การจับภาพหน้าจอ
    Capture Page Screenshot    filename=screenshot.png

การจัดการหลายแท็บ
    # เปิดลิงก์ในแท็บใหม่
    Click Element    xpath=//a[@target='_blank']    # example: <a href="" target='_blank'></a>
    # ทำงานในแท็บใหม่...
    Switch Window    NEW
    # กลับไปทำงานในแท็บหลัก...
    Switch Window    MAIN