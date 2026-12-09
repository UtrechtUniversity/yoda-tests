*** Settings ***
Library    Collections
Library    DateTime
Library    OperatingSystem
Library    String
Library    SeleniumLibrary
# Resource    ../../../Common/Web/browser.resource
# Resource    ../../../Common/Web/browser_helper.resource
# Resource    ../../../Common/Generators/timestamp.resource


*** Variables ***
${timestamp}          ${EMPTY}
${ELEMENT_TIMEOUT}    10s


*** Keywords ***
Run Suite Initialization
    # suite.Setup
    ${calendar_date: str}=                            DateTime.Get Current Date          result_format=%Y%m%d%H%M%S
    Set Suite Variable                                ${timestamp}                       ${calendar_date}

Click Element And Highlight
    [Arguments]                                       ${xpath}
    SeleniumLibrary.Wait Until Element Is Visible     ${xpath}                           timeout=${ELEMENT_TIMEOUT}
    SeleniumLibrary.Wait Until Element Is Enabled     ${xpath}                           timeout=${ELEMENT_TIMEOUT}
    SeleniumLibrary.Click Element                     ${xpath}

Input Text And Highlight
    [Arguments]                                       ${xpath}                           ${value}
    Set Selenium Timeout                              60s
    SeleniumLibrary.Wait Until Element Is Visible     ${xpath}
    SeleniumLibrary.Input Text                        ${xpath}                           ${value}

Input Password And Highlight
    [Arguments]                                       ${xpath}                           ${value}
    Set Selenium Timeout                              60s
    SeleniumLibrary.Wait Until Element Is Visible     ${xpath}
    SeleniumLibrary.Input Password                    ${xpath}                           ${value}

Wait Until Element Is Visible And Highlight
    [Arguments]                                       ${xpath}
    Set Selenium Timeout                              60s
    SeleniumLibrary.Wait Until Element Is Visible     ${xpath}

Put into view and click
    [Arguments]                                       ${xpath}
    Wait Until Element Is Visible                     ${xpath}
    ${x: int}=                                        Get Horizontal Position            ${xpath}
    ${y: int}=                                        Get Vertical Position              ${xpath}
    Execute Javascript                                window.scrollTo(${x}, ${${y}-${500}})
    sleep                                             5
    Click Element                                     ${xpath}

Put into view and input text
    [Arguments]                                       ${xpath}                           ${value}
    Wait Until Element Is Visible                     ${xpath}
    ${x: int}=                                        Get Horizontal Position            ${xpath}
    ${y: int}=                                        Get Vertical Position              ${xpath}
    Execute Javascript                                window.scrollTo(${x}, ${${y}-${500}})
    sleep                                             5
    SeleniumLibrary.Input Text                        ${xpath}                           ${value}
