*** Settings ***
Resource    ../Settings/Library.robot

*** Keywords ***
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
