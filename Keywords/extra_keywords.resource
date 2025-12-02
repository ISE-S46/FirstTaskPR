*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
การจับภาพหน้าจอ
    Capture Page Screenshot    filename=screenshot.png

การจัดการหลายแท็บ
    # เปิดลิงก์ในแท็บใหม่
    Click Element    xpath=//a[@target='_blank']    # example: <a href="" target='_blank'></a>
    # ทำงานในแท็บใหม่...
    Switch Window    NEW
    # กลับไปทำงานในแท็บหลัก...
    Switch Window    MAIN