*** Settings ***
Resource    ${CURDIR}/../../resources/library/library.resource
Variables    ${CURDIR}/../../resources/setting/setting.yaml

*** Keywords ***
เปิดหน้าล็อกอิน
    [Arguments]    ${url}
    SeleniumLibrary.Open Browser    ${url}    ${browser}
    SeleniumLibrary.Maximize Browser Window
    SeleniumLibrary.Wait Until Element Is Visible    id=loginEmail    ${timeout}

กรอกข้อมูลล็อกอิน
    [Arguments]    ${username}    ${password}
    SeleniumLibrary.Input Text    id=loginEmail   ${username}
    SeleniumLibrary.Input Password    id=loginPassword    ${password}

กดปุ่มล็อกอิน
    SeleniumLibrary.Click Button    css=.Login
    BuiltIn.Sleep    ${sleep}

ตรวจสอบการล็อกอินสำเร็จ
    SeleniumLibrary.Wait Until Page Contains    Your CSV Files    ${timeout}
    SeleniumLibrary.Page Should Contain    Upload New CSV File

ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    SeleniumLibrary.Wait Until Element Is Visible    css=.error-message    ${timeout}
    SeleniumLibrary.Element Should Contain    css=.error-message    Invalid

ปิดเบราว์เซอร์
    SeleniumLibrary.Capture Page Screenshot
    SeleniumLibrary.Close Browser

DataloadedCorrect
    SeleniumLibrary.Wait Until Page Contains Element    xpath=//div[@id='dataset-metadata']    ${timeout}
    SeleniumLibrary.Page Should Contain Element    xpath=//div[@id='filter-section']
    SeleniumLibrary.Page Should Contain Element    xpath=//table[@id='csv-table']
    SeleniumLibrary.Page Should Contain Element    xpath=//div[@id='graph-section']

AccessByClick
    SeleniumLibrary.Wait Until Element Is Visible    xpath=//a[@href='/datasets/1']    ${timeout}
    SeleniumLibrary.Click Element    xpath=//a[@href='/datasets/1']

AccessByDataPageNewWindow
    SeleniumLibrary.Open Browser    ${personal project url}/datasets/1    ${browser}