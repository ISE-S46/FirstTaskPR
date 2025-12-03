*** Settings ***
Resource    ${CURDIR}/../../resources/import.resource

*** Keywords ***
เปิดหน้าล็อกอิน
    [Arguments]    ${url}
    SeleniumLibrary.Open Browser    ${url}    ${browser}
    SeleniumLibrary.Maximize Browser Window
    SeleniumLibrary.Wait Until Element Is Visible    ${personal user input}    ${timeout}

กรอกข้อมูลล็อกอิน
    [Arguments]    ${username}    ${password}
    SeleniumLibrary.Input Text    ${personal user input}   ${username}
    SeleniumLibrary.Input Password    ${personal password input}    ${password}

กดปุ่มล็อกอิน
    SeleniumLibrary.Click Button    ${personal login btn}
    BuiltIn.Sleep    ${sleep}

ตรวจสอบการล็อกอินสำเร็จ
    SeleniumLibrary.Wait Until Page Contains    Your CSV Files    ${timeout}
    SeleniumLibrary.Page Should Contain    Upload New CSV File

ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    SeleniumLibrary.Wait Until Element Is Visible    ${personal error dom}    ${timeout}
    SeleniumLibrary.Element Should Contain    ${personal error dom}    Invalid

ปิดเบราว์เซอร์
    SeleniumLibrary.Capture Page Screenshot
    SeleniumLibrary.Close Browser

DataloadedCorrect
    SeleniumLibrary.Wait Until Page Contains Element    ${dataset header}    ${timeout}
    SeleniumLibrary.Page Should Contain Element    ${filter section}
    SeleniumLibrary.Page Should Contain Element    ${csv table}
    SeleniumLibrary.Page Should Contain Element    ${graph section}

AccessByClick
    SeleniumLibrary.Wait Until Element Is Visible    ${dataset url link}    ${timeout}
    SeleniumLibrary.Click Element    ${dataset url link}

AccessByDataPageNewWindow
    SeleniumLibrary.Open Browser    ${personal project url}/datasets/1    ${browser}