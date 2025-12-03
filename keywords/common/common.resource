*** Settings ***
Resource    ../../resources/library/library.resource
Variables    ../../resources/setting/setting.yaml

*** Keywords ***
เปิดหน้าล็อกอิน
    [Arguments]    ${url}
    SeleniumLibrary.Open Browser    ${url}    ${browser}
    SeleniumLibrary.Maximize Browser Window
    SeleniumLibrary.Wait Until Element Is Visible    id=username    ${timeout}

กรอกข้อมูลล็อกอิน
    [Arguments]    ${username}    ${password}     # For taking arguments when calling this keyword
    SeleniumLibrary.Input Text    id=username    ${username}
    SeleniumLibrary.Input Password    id=password    ${password}

กดปุ่มล็อกอิน
    SeleniumLibrary.Click Button    id=login-button
    BuiltIn.Sleep    ${sleep}

ตรวจสอบการล็อกอินสำเร็จ
    SeleniumLibrary.Wait Until Page Contains    Welcome    ${timeout}
    SeleniumLibrary.Page Should Contain    Dashboard

ตรวจสอบข้อความแจ้งเตือนรหัสผ่านไม่ถูกต้อง
    SeleniumLibrary.Wait Until Page Contains    Invalid password    ${timeout}
    SeleniumLibrary.Page Should Contain Element    //div[contains(@class, 'error-message')]

ปิดเบราว์เซอร์
    SeleniumLibrary.Capture Page Screenshot
    SeleniumLibrary.Close Browser

การเลือก Element พื้นฐาน
    # เลือกด้วย ID
    SeleniumLibrary.Click Element    id=login-button
    # เลือกด้วย XPath
    SeleniumLibrary.Click Element    xpath=//button[@id='login-button']
    # เลือกด้วย CSS Selector
    SeleniumLibrary.Click Element    css=#login-button

XPath ที่ซับซ้อนขึ้น
    # เลือกด้วยข้อความภายใน
    SeleniumLibrary.Click Element    xpath=//button[text()='Log In']
    # เลือกด้วย contains
    SeleniumLibrary.Click Element    xpath=//button[contains(@class, 'btn-primary')]
    # เลือกด้วยความสัมพันธ์กับ Element อื่น
    SeleniumLibrary.Click Element    xpath=//label[text()='Password']/following-sibling::input 
    # Select html label element that have test "Password" that must also have input element right after
    # <label>Password</label> #this element
    # <input>Enter</input>

การใช้คำสั่งรอ (Wait Commands)
    # รอจนกว่า Element จะปรากฏ
    SeleniumLibrary.Wait Until Element Is Visible    id=dashboard    ${timeout}

    # รอจนกว่า Element จะหายไป
    SeleniumLibrary.Wait Until Element Is Not Visible    id=loading-spinner    ${timeout}

    # รอจนกว่าหน้าเว็บจะมีข้อความ
    SeleniumLibrary.Wait Until Page Contains    Welcome to Dashboard    ${timeout}

    # รอจนกว่า Element จะสามารถคลิกได้
    SeleniumLibrary.Wait Until Element Is Enabled    id=submit-button    ${timeout}

การจับภาพหน้าจอ
    SeleniumLibrary.Capture Page Screenshot    filename=${img name}

การจัดการหลายแท็บ
    # เปิดลิงก์ในแท็บใหม่
    SeleniumLibrary.Click Element    xpath=//a[@target='_blank']    # example: <a href="" target='_blank'></a>
    # ทำงานในแท็บใหม่...
    SeleniumLibrary.Switch Window    NEW
    # กลับไปทำงานในแท็บหลัก...
    SeleniumLibrary.Switch Window    MAIN

ifElsePageShouldContain
    ${status}    BuiltIn.Run Keyword And Return Status    SeleniumLibrary.Page Should Contain    Error
    # Run Keyword And Return Status executes the specified keyword and returns its execution status 
    # as a boolean without failing the test case, even if the keyword itself fails.

    # ${status} contains a boolean value: True if page contains the error text, False if page does not contain the error text

    # ${Status} return false which result in screenshot but "Run Keyword And Return Status" make test case not fail
    
    IF    ${status}
        BuiltIn.Log    พบข้อผิดพลาด
        BuiltIn.Should Be Equal    ${status}    ${True}
    ELSE
        BuiltIn.Log    การทำงานสำเร็จ
        BuiltIn.Should Be Equal    ${status}    ${False}
    END

InputFilesIntoUploadForms
    SeleniumLibrary.Choose File    id=fileInput    ${EXECDIR}${testfile}    # Execdir = root dir

ClickUndefinedDom
    BuiltIn.Run Keyword And Expect Error    *nonexistent-element*    SeleniumLibrary.Click Element    id=nonexistent-element

OpenExampleDomain
    SeleniumLibrary.Open Browser    ${exampleDomain}    ${browser}

ScalarTest
    ${scalar_example}    BuiltIn.Set variable    Hello    # Scalar variables (str, num)
	BuiltIn.Log    ${scalar_example}    console=yes
	BuiltIn.Should be equal    Hello    ${scalar_example}

ListTest
    BuiltIn.Log    First fruit: ${fruits}[0]    # Apple
    BuiltIn.Log    Second fruit: ${fruits}[1]    # Orange

    # List For loop
    FOR    ${fruit}    IN    @{fruits2}
        BuiltIn.Log    Current fruit: ${fruit}
    END

DictionaryTest
    # Should Be Equal keyword check 1st argument equal to 2nd arguments or not
    # Should Be Equal As Integers add convert type to int for every arguments before comparing
    BuiltIn.Should Be Equal    ${user}[name]    John
    BuiltIn.Should Be Equal As Integers    ${user}[age]    30
    BuiltIn.Should Be Equal    ${user}[email]    john@example.com

BasicForLoop
    @{ITEMS}=    BuiltIn.Create List    Item1    Item2    Item3
    FOR    ${item}    IN    @{ITEMS}
        BuiltIn.Log    Processing ${item}
    END

UseForWithRangeNumber
    FOR    ${i}    IN RANGE    1    6
        BuiltIn.Log    Round ${i}
    END

RunKeywordIf
    ${status}    BuiltIn.Set variable    PASS

    BuiltIn.Run Keyword If    '${status}' == 'PASS'    BuiltIn.Log    ผ่านการทดสอบ    # same as if else
    ...    ELSE    BuiltIn.Log    ไม่ผ่านการทดสอบ