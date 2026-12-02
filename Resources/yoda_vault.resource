*** Settings ***
Resource    ./_generic_yoda.resource
Resource    ./yoda_navigation.resource


*** Keywords ***
Verify Vault Submission is Unpublished
    [Arguments]                                       ${Timestamp}
    Navigation Bar: Go To Vault
    Select vault research folder                      ${Timestamp}
    ${status}                                         Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
    ...                                               //a[contains(text(), "research-tqs${Timestamp}")]
    WHILE    ${status} == False
        Reload Page
        ${status}                                         Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
        ...                                               //a[contains(text(), "research-tqs${Timestamp}")]
    END
    Click Element And Highlight                       //a[contains(text(), "research-tqs${Timestamp}")]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Unpublished")]

Edit Metadata
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight                       //button[@class="btn btn-outline-secondary metadata-form"]
    FOR    ${retry}    IN RANGE    3
        Sleep                                             5s
        ${status}                                         Run Keyword And Return Status
        ...                                               Wait Until Element Is Visible                               //button[contains(text(),"Update")]               timeout=5s

        IF    ${status}
            Click Element And Highlight                       //button[contains(text(),"Update")]
            BREAK
        ELSE
            Log                                               Update button not found on attempt ${retry + 1}, reloading page...
            Execute JavaScript                                window.history.back()
            Click Element And Highlight                       //button[@class="btn btn-outline-secondary metadata-form"]
        END
    END
    Input Text And Highlight                          //textarea[@name="yoda_Description"]                        TestEditDescription${Timestamp}
    Click Element And Highlight                       (//button[contains(text(),"Save")])[1]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Updated metadata of folder")]
