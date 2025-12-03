*** Settings ***
Documentation    ทดสอบการล็อกอิน
Resource    ${CURDIR}/../../resources/import.resource
Test Teardown    common_personalProject.ปิดเบราว์เซอร์ 

*** Test Cases ***
login Correct Password
    [Documentation]    Test login success with correct password
    [Tags]    login    positive    personal
    login.Login Success    web='personal'

Login Wrong Password
    [Documentation]    Test login failed with wrong password
    [Tags]    login    negative    personal
    login.Login Fail    web='personal'