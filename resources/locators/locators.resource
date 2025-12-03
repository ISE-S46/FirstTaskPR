*** Variables ***
${user input dom}    id=username
${password input dom}    id=password
${login btn}    id=login-button
${x path login btn}    xpath=//button[@id='login-button']
${css login btn}    css=#login-button
${fail text div}    //div[contains(@class, 'error-message')]
${btn text}    xpath=//button[text()='Log In']
${btn primary path}    xpath=//button[contains(@class, 'btn-primary')]
${label follow by input}    xpath=//label[text()='Password']/following-sibling::input
${dashboard id}    id=dashboard
${spinner id}    id=loading-spinner
${submit btn id}    id=submit-button
${link new page}    xpath=//a[@target='_blank']
${file input id}    id=fileInput
${undefine id}    id=nonexistent-element

# personal project dom
${personal user input}    id=loginEmail
${personal password input}    id=loginPassword
${personal login btn}    css=.Login
${personal error dom}    css=.error-message
${dataset header}    xpath=//div[@id='dataset-metadata']
${filter section}    xpath=//div[@id='filter-section']
${csv table}    xpath=//table[@id='csv-table']
${graph section}    xpath=//div[@id='graph-section']
${dataset url link}    xpath=//a[@href='/datasets/1']