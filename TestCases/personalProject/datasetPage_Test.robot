*** Settings ***
Documentation    check if dataset page display correctly or not
Resource    ${CURDIR}/../../resources/import.resource
Test Teardown    common_personalProject.ปิดเบราว์เซอร์

*** Test Cases ***
Access From UI
    [Documentation]    Access dataset page from clicking link in page
    [Tags]    login    positive    personal    dataset
    login.Login Success    web='personal'
    common_personalProject.AccessByClick
    common_personalProject.DataloadedCorrect

Access From URL
    [Documentation]    Access dataset page from open new window with URL
    [Tags]    login    positive    personal    dataset
    login.Login Success    web='personal'
    common_personalProject.AccessByDataPageNewWindow
    common_personalProject.DataloadedCorrect