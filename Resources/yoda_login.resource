*** Settings ***
Library   ignorewarning.py
Resource    ./_generic_yoda.resource


*** Variables ***
${UserDropdown}     //button[@id="userDropdown"]


*** Keywords ***
Login Local Yoda
    [Arguments]                                       ${email}                           ${username}
    Go to                                             https://portal.yoda.test/user/gate
    # Ignore Warning
    # Go to                                               https://portal.yoda:8443/user/gate
    Input Text And Highlight                          //input[@name="username"]          ${email}
    Click Element And Highlight                       //button[@id="f-login-submit"]
    Input Text And Highlight                          //input[@id="f-login-password"]    test
    Click Element And Highlight                       //button[@id="f-login-submit"]
    Log                                               ${username}


Logout Yoda
    Put Into View And Click                           ${UserDropdown}
    Click Element And Highlight                       //a[@href="/user/logout"]
    # Logout workaround
    Close browser
    #browser.Setup
    Create Webdriver                                  ${BROWSER}
