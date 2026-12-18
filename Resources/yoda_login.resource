*** Settings ***
Library     ignorewarning.py
Resource    ./_generic_yoda.resource


*** Variables ***
${login_url}           https://portal.yoda.test/user/gate
${username_field}      //input[@name="username"]
${password_field}      //input[@id="f-login-password"]
${submit_button}       //button[@id="f-login-submit"]
${user_dropdown}       //button[@id="userDropdown"]
${logout_link}         //a[@href="/user/logout"]
${default_password}    test


*** Keywords ***
Login Local Yoda
    [Documentation]    Logs in to the local Yoda portal in two steps: email first, then password.
    [Arguments]                                       ${email: str}                      ${username: str}
    Go To                                             ${login_url}
    Input Text And Highlight                          ${username_field}                  ${email}
    Click Element And Highlight                       ${submit_button}
    Input Password                                    ${password_field}                  ${default_password}
    Click Element And Highlight                       ${submit_button}
    Log                                               ${username}

Logout Yoda
    [Documentation]    Opens the user menu and logs out.
    Put Into View And Click                           ${user_dropdown}
    Click Element And Highlight                       ${logout_link}
