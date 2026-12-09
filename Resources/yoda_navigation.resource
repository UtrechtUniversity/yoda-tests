*** Settings ***
Resource    ./_generic_yoda.resource
Resource    ./yoda_vault.resource


*** Variables ***
${userdropdown}                         //button[@id="userDropdown"]
${clickable_button_administration}      //a[@href="/admin/"]
${XPATHRESEARCH}                        //a[@title="Go to vault space of group"]
${clickable_button_actionmenu}          //button[@id="actionMenu"]
${clickable_button_next}                //a[contains(text(), "Next")]
${collected_start_date}                 //input[@id="yoda_Collected_Start_Date"]
${collected_end_date}                   //input[@id="yoda_Collected_End_Date"]
${covered_period_start_date}            //input[@id="yoda_Covered_Period_Start_Date"]
${covered_period_end_date}              //input[@id="yoda_Covered_Period_End_Date"]
${embargo_end_date}                     //input[@id="yoda_Embargo_End_Date"]
${time_locator}                         //small[contains(@class,"text-muted")]
${no_files}                             //td[contains(text(), "No accessible files/folders present")]

${TermsLight}                           <h2>Terms and Conditions</h2> Test Passed

${MULTILINE_TERMS_ESPECIAL}
...                                     SEPARATOR=\n
...                                     <h2>Terms and Conditions</h2>
...                                     <p>ਹੇਠਾਂ ਦਿੱਤੇ ਨਿਯਮ ਅਤੇ ਸ਼ਰਤਾਂ ਯੋਡਾ (*.yoda.uu.nl ਅਤੇ *.data.uu.nl) ਸਾਈਟਾਂ ਅਤੇ ਸੇਵਾਵਾਂ ਦੀ ਵਰਤੋਂ ਨੂੰ ਨਿਯੰਤ੍ਰਿਤ ਕਰਦੀਆਂ ਹਨ, ਜ</p>
...                                     <p>ਿਸਨੂੰ ਬਾਅਦ ਵਿੱਚ ਯੋਡਾ ਕਿਹਾ ਜਾਂਦਾ ਹੈ, ਅਤੇ ਸਾਈਟਾਂ 'ਤੇ ਜਾਂ ਉਹਨਾਂ ਦੁਆਰਾ ਉਪਲਬਧ ਸਾਰੀ ਸਮੱਗਰੀ, ਸੇਵਾਵਾਂ ਅਤੇ ਉਤਪਾਦ . ਯ</p>
...                                     <p>ੋਡਾ ਦੀ ਮਲਕੀਅਤ ਹੈ ਅਤੇ ਯੂਟਰੈਕਟ ਯੂਨੀਵਰਸਿਟੀ ਦੀਆਂ ਸੂਚਨਾ ਤਕਨਾਲੋਜੀ ਸੇਵਾਵਾਂ ਦੁਆਰਾ ਸੰਚਾਲਿਤ ਹੈ। ਯੋਡਾ ਨੂੰ ਇੱਥੇ ਸ਼ਾਮਲ ਸਾਰੇ ਨਿਯਮਾਂ ਅਤੇ ਸ਼ਰਤਾਂ ਅਤੇ ਹੋਰ ਸਾਰੇ ਓਪਰੇਟਿੰਗ ਨਿਯਮਾਂ,</p>
...                                     <p>ਨੀਤੀਆਂ ਅਤੇ ਪ੍ਰਕਿਰਿਆਵਾਂ ਵਿੱਚ ਸੋਧ ਕੀਤੇ ਬਿਨਾਂ ਤੁਹਾਡੀ ਸਵੀਕ੍ਰਿਤੀ ਦੇ ਅਧੀਨ ਪੇਸ਼ਕਸ਼ ਕੀਤੀ ਜਾਂਦੀ ਹੈ ਜੋ ਯੂਟਰੈਕਟ ਯੂਨੀਵਰਸਿਟੀ ਦੁਆਰਾ Yoda.uu.nl</p>
...                                     <p>'ਤੇ ਸਮੇਂ-ਸਮੇਂ 'ਤੇ ਪ੍ਰਕਾਸ਼ਤ ਹੋ ਸਕਦੇ ਹਨ (ਸਮੂਹਿਕ ਤੌਰ 'ਤੇ, "ਇਕਰਾਰਨਾਮਾ ਕਿਰਪਾ ਕਰਕੇ ਯੋਡਾ ਤੱਕ ਪਹੁੰਚ ਕਰਨ ਜਾਂ ਵਰਤਣ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਸਮਝੌਤੇ ਨੂੰ</p>
...                                     <p>ਧਿਆਨ ਨਾਲ ਪੜ੍ਹੋ। ਯੋਡਾ ਦੇ ਕਿਸੇ ਵੀ ਹਿੱਸੇ ਤੱਕ ਪਹੁੰਚ ਜਾਂ ਵਰਤੋਂ ਕਰਕੇ, ਤੁਸੀਂ ਇਸ ਸਮਝੌਤੇ ਦੇ ਨਿਯਮਾਂ ਅਤੇ ਸ਼ਰਤਾਂ ਦੁਆਰਾ ਪਾਬੰਦ ਹੋਣ ਲਈ ਸਹਿਮਤ ਹੁੰਦੇ ਹੋ।</p>
...                                     <p>ਜੇਕਰ ਤੁਸੀਂ ਇਸ ਸਮਝੌਤੇ ਦੇ ਸਾਰੇ ਨਿਯਮਾਂ ਅਤੇ ਸ਼ਰਤਾਂ ਨਾਲ ਸਹਿਮਤ ਨਹੀਂ ਹੋ, ਤਾਂ ਤੁਸੀਂ ਯੋਡਾ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਕਰ ਸਕਦੇ ਹੋ ਜਾਂ ਕਿਸੇ ਵੀ ਸੇਵਾਵਾਂ ਦੀ ਵਰਤੋਂ ਨਹੀਂ ਕਰ</p>
...                                     <p>ਸਕਦੇ ਹੋ। ਜੇਕਰ ਇਹਨਾਂ ਨਿਯਮਾਂ ਅਤੇ ਸ਼ਰਤਾਂ ਨੂੰ ਯੂਟਰੇਚ ਯੂਨੀਵਰਸਿਟੀ ਦੁਆਰਾ ਇੱਕ ਪੇਸ਼ਕਸ਼ ਮੰਨਿਆ ਜਾਂਦਾ ਹੈ, ਤਾਂ ਸਵੀਕ੍ਰਿਤੀ ਇਹਨਾਂ ਸ਼ਰਤਾਂ ਤੱਕ ਸਪੱਸ਼ਟ ਤੌਰ 'ਤੇ ਸੀਮਿਤ ਹੈ।</p>

${MULTILINE_TERMS}
...                                     SEPARATOR=\n
...                                     <h2>Terms of use</h2>
...                                     <p>The following terms and conditions govern all use of Yoda (*.yoda.uu.nl and *.data.uu.nl)
...                                     sites and services, subsequently referred to as Yoda, and all content, services and products
...                                     available at or through the sites. Yoda is owned and operated by the Utrecht University’s Information
...                                     Technology Services. Yoda is offered subject to your acceptance without modification of all of the
...                                     terms and conditions contained herein and all other operating rules, policies and procedures that may be
...                                     published from time to time on Yoda.uu.nl by Utrecht University (collectively, the “Agreement”).
...                                     Please read this Agreement carefully before accessing or using Yoda. By accessing or using any part of
...                                     Yoda, you agree to become bound by the terms and conditions of this agreement. If you do not agree to all
...                                     the terms and conditions of this agreement, then you may not access Yoda or use any services.
...                                     If these terms and conditions are considered an offer by Utrecht University, acceptance is expressly limited to these terms.</p>
...                                     <p><b>1. Your Yoda Account</b></p>
...                                     <p>If you have a Yoda account then you are responsible for maintaining the security of your account and you are fully responsible for
...                                     all activities that occur under the account. You must immediately notify Yoda business administration via Yoda@uu.nl of any unauthorized
...                                     uses of your account or any other breaches of security. Utrecht University will not be liable for any acts or omissions by you,
...                                     including any damages of any kind incurred as a result of such acts or omissions.</p>


*** Keywords ***
Navigation Bar: Research
    Click Element And Highlight                       //a[@href="/research/browse"]

Navigation Bar: Go To Vault
    Click Element And Highlight                       //a[@href="/vault/browse"]

Go to Statistics
    Click Element And Highlight                       ${userdropdown}
    Click Element And Highlight                       //a[@href="/stats/"]

Go to Data Transfer
    Click Element And Highlight                       ${userdropdown}
    Click Element And Highlight                       //a[@href="/user/data_transfer"]

Go to group manager menu
    Click Element And Highlight                       ${userdropdown}
    Click Element And Highlight                       //a[@href="/group_manager/"]

Go to admin menu
    Click Element And Highlight                       ${userdropdown}
    Click Element And Highlight                       ${clickable_button_administration}

Go to Notifications
    Put Into View And Click                           ${userdropdown}
    Click Element And Highlight                       //a[@href="/user/notifications"]

Go to Vault
    Click Element And Highlight                       //a[contains(text(), "Go to vault")]

Go To Research
    Click Element And Highlight                       //a[contains(text(), "Go to research")]

Select Root Test Category
    [Arguments]                                       ${roottestcategory}
    Put Into View And Click                           //div[@data-name="${roottestcategory}"]/a/i

Search for Research Folder
    [Arguments]                                       ${timestamp}
    Click Element And Highlight                       //span[@id="top_search_concept"]
    Click Element And Highlight                       //a[(contains(text(), "Search by folder"))]
    Input Text And Highlight                          //input[@class="form-control top-search-term"]              research-tqs${timestamp}
    Click Element And Highlight                       //button[@class="btn btn-outline-secondary top-start-search"]
    Wait Until Element Is Visible                     //a[@href="/research/?dir=%2Fresearch-tqs${timestamp}"]
    Click Element And Highlight                       //a[@href="/research/?dir=%2Fresearch-tqs${timestamp}"]

Select Research Folder
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight                       //a[@href="/research/browse"]
    Sleep                                             5s
    ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
    ...                                               //a[contains(text(), "research-tqs${Timestamp}")]
    WHILE    ${status} == False    limit=10 minutes
        Click Element And Highlight                       ${clickable_button_next}
        sleep                                             5s
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //a[contains(text(), "research-tqs${Timestamp}")]
    END
    Click Element And Highlight                       //a[contains(text(), "research-tqs${Timestamp}")]

Select vault research folder
    [Arguments]                                       ${Timestamp}
    Sleep                                             5s
    ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
    ...                                               //a[contains(@href, "?dir=%2Fvault-tqs${Timestamp}")]
    WHILE    ${status} == False    limit=10 minutes
        Click Element And Highlight                       ${clickable_button_next}
        Sleep                                             5s
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //a[contains(@href, "?dir=%2Fvault-tqs${Timestamp}")]
    END
    ${folder_link: str}                               Set Variable                       (//a[contains(@href, '?dir=')])[last()]
    Click Element And Highlight                       ${folder_link}

Select Vault Folder
    Click Element And Highlight                       //a[starts-with(@data-path, "/vault-tqs")]

Sort Notifications To Oldest On Top
    ${time_elements: list}                            Get WebElements                    ${time_locator}
    ${timestamps_list: list}                          Create List
    FOR    ${element}    IN    @{time_elements}
        ${text: str}                                      Get Text                           ${element}
        Append To List                                    ${timestamps_list}                 ${text}
    END
    ${datetime_list: list}                            Create List
    FOR    ${ts}    IN    @{timestamps_list}
        ${dt: datetime}                                   Convert Date                       ${ts}                    result_format=datetime                            date_format=%Y-%m-%d %H:%M
        Append To List                                    ${datetime_list}                   ${dt}
    END
    ${sorted_list: list}                              Copy List                          ${datetime_list}
    Sort List                                         ${sorted_list}  # Sort List for Datetime objects are sorted from earliest to latest (oldest first).
    Log                                               Actual timestamps: ${datetime_list}
    Log To Console                                    Actual timestamps:\n${datetime_list}
    Log                                               Sorted timestamps: ${sorted_list}
    Log To Console                                    Sorted timestamps:\n${sorted_list}
    Should Be Equal As Strings                        ${datetime_list}                   ${sorted_list}

Copy Datapackage To Research Space
    [Arguments]                                       ${timestamp}
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[contains(text(), "Copy datapackage to research space")]
    ${status: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
    ...                                               //a[@data-path="/research-tqs${timestamp}"]
    WHILE    ${status} == False    limit=10 minutes
        Click Element And Highlight                       ${clickable_button_next}
        Sleep                                             5s
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //a[@data-path="/research-tqs${timestamp}"]
    END
    Click Element And Highlight                       //a[@data-path="/research-tqs${timestamp}"]
    Click Element And Highlight                       //button[@id="btn-copy-package"]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Datapackage successfully")]

Verify Research Space Is Unlocked
    Click Element And Highlight                       //a[contains(text(), "Go to research")]
    ${locked: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
    ...                                               //span[contains(text(), "Locked")]
    IF    ${locked} == True
        Click Element And Highlight                       ${clickable_button_actionmenu}
        Click Element And Highlight                       //a[@class="dropdown-item action-unlock"]
    END
    Click Element And Highlight                       //a[contains(text(), "Go to vault")]

Verify Datapackage Copied
    [Arguments]                                       ${timestamp}
    Click Element And Highlight                       //a[contains(text(), "Go to research area")]
    ${status: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
    ...                                               //a[contains(@data-path, "/research-tqs${timestamp}/research-tqs")]
    WHILE    ${status} == False    limit=10 minutes
        Reload Page
        Sleep                                             5s
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //a[contains(@data-path, "/research-tqs${timestamp}/research-tqs")]
    END

Verify Datapackage Locked
    [Arguments]                                       ${timestamp}
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[contains(text(), "Copy datapackage to research space")]
    ${status: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
    ...                                               //a[contains(@href,"?dir=%2Fresearch-tqs${timestamp}")]
    WHILE    ${status} == False    limit=10 minutes
        Click Element And Highlight                       ${clickable_button_next}
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //a[contains(@href,"?dir=%2Fresearch-tqs${timestamp}")]
    END
    Click Element And Highlight                       //a[contains(@href,"?dir=%2Fresearch-tqs${timestamp}")]
    Wait Until Element Is Visible And Highlight       //td[contains(text(), "No accessible files/folders present")]
    Click Element And Highlight                       //button[contains(text(), "Copy package to research area")]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "The folder you selected is locked.")]
    Click Element And Highlight
    ...                                               //button[contains(text(), "Copy package to research area")]/../button[contains(text(), "Close")]

Delete Copied Datapackage
    [Arguments]                                       ${timestamp}
    Click Element And Highlight                       //button[starts-with(@data-name, "research-tqs${timestamp}")]
    Click Element And Highlight
    ...                                               //a[starts-with(@data-name, "research-tqs${timestamp}") and (@title="Delete this file")]
    Click Element And Highlight                       //button[contains(text(), "Delete folder")]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Successfully deleted ")]

Upload File
    Click Element And Highlight                       //button[@id="uploadMenu"]
    ${path_to_file: str}                              Join Path                          ${EXECDIR}               ${SUITE SOURCE}          ..                       ..                       Data                     yoda-metadata.json
    Choose File                                       //a[@class="dropdown-item upload-file"]//input              ${path_to_file}
    ${file: bool}                                     Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight       //div[contains(text(), "Upload paused")]
    IF    ${file}
        Click Element And Highlight                       //button[contains(text(), "Yes")]
    END
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Upload complete")]
    Click Element And Highlight                       //button[@class="btn btn-secondary btn-close-uploads-overview"]

Submit Data Package And Keep A Copy In Research Space
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[@class="dropdown-item action-submit"]
    Wait Until Element Is Visible And Highlight       //h5[contains(text(), "Submit data package to the vault space")]
    Click Element And Highlight                       //button[@class="btn btn-primary btn-confirm-submit"]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Submitted")]

Submit Data Package And Remove After Move To Vault
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[@class="dropdown-item action-submit"]
    Wait Until Element Is Visible And Highlight       //h5[contains(text(), "Submit data package to the vault space")]
    Click Element And Highlight                       //input[@id="submit-move"]
    Click Element And Highlight                       //button[@class="btn btn-primary btn-confirm-submit"]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Submitted")]

Access Metadata Form
    Click Element And Highlight                       //button[contains(text(), "Metadata")]
    Wait Until Element Is Visible And Highlight       (//label[contains(text(), "Title")])[1]

Lock Research Space
    ${submitted: bool}                                Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight       //span[contains(text(), "Submitted")]
    IF    ${submitted} == True
        Click Element And Highlight                       ${clickable_button_actionmenu}
        Click Element And Highlight                       //a[@class="dropdown-item action-unsubmit"]
    END
    ${locked: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight       //span[contains(text(), "Locked")]
    IF    ${locked} == True
        Click Element And Highlight                       ${clickable_button_actionmenu}
        Click Element And Highlight                       //a[@class="dropdown-item action-unlock"]
    END
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[@class="dropdown-item action-lock"]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Locked")]

Rejects Submission
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight                       //p[contains(text(), 'Data package submitted for the vault')]/../following-sibling::*[contains(text(), 'research-tqs${Timestamp}')]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Submitted")]
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[contains(text(), "Reject")]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Rejected")]

Select Rejected Research
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight
    ...                                               //p[contains(text(), 'Data package rejected for vault')]/../following-sibling::*[contains(text(), 'research-tqs${Timestamp}')]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Rejected")]

Select Published Research
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight
    ...                                               //p[contains(text(), 'Data package published')]/../following-sibling::*[contains(text(), 'research-tqs${Timestamp}')][1]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Published")]

Data Manager Accepts Submission
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight                       //p[contains(text(), "Data package submitted for the vault")]/../../small[contains(text(), "research-tqs${Timestamp}")][1]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Submitted")]
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[contains(text(), "Accept")]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Accepted")]

Submit For Publication
    [Arguments]                                       ${Timestamp}
    ${status: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible And Highlight
    ...                                               //p[contains(text(), "Data package secured in vault")]/../../small[contains(text(), "research-tqs${Timestamp}")][1]
    WHILE    ${status} == False    limit=3 minutes
        Reload Page
        Sleep                                             5s
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //p[contains(text(), "Data package secured in vault")]/../../small[contains(text(), "research-tqs${Timestamp}")][1]
    END
    # Sleep                                             15
    # Reload Page
    Click Element And Highlight                       //p[contains(text(), "Data package secured in vault")]/../../small[contains(text(), "research-tqs${Timestamp}")][1]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Unpublished")]
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[contains(text(), "Submit for publication")]
    Wait Until Element Is Visible And Highlight       //label[contains(text(), "New publication")]
    # This If checks if there are existing publications
    ${exists: bool}                                   Run Keyword And Return Status                               Wait Until Element Is Visible
    ...                                               //input[@id="previousVersion1"]                             timeout=10s
    IF    ${exists}
        Scroll Element Into View                          //input[@id="previousVersion1"]
        Click Element                                     //input[@id="previousVersion1"]
    END
    Click Element And Highlight                       //button[contains(text(), "Next")]

Accept Terms and Conditions
    Wait Until Element Is Visible And Highlight       //div[@id="confirmAgreementConditions"]//div[@class="modal-content"]
    Click Element And Highlight                       //input[@id="checkbox-confirm-conditions"]
    Click Element And Highlight                       //button[contains(text(), "Confirm agreement")]

Approve and publish
    [Arguments]                                       ${Timestamp}
    Click Element And Highlight
    ...                                               //p[contains(text(), "Data package submitted for publication")]/../../small[contains(text(), "research-tqs${Timestamp}")]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Submitted for publication")]
    Click Element And Highlight                       ${clickable_button_actionmenu}
    Click Element And Highlight                       //a[contains(text(), "Approve for publication")]
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Approved for publication")]
    ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible      //span[contains(text(), "Published")]
    WHILE    ${status} == False    limit=3 minutes
        Reload Page
        Sleep                                             10s
        ${status: bool}                                   Run Keyword And Return Status                               Element Should Be Visible
        ...                                               //span[contains(text(), "Published")]
    END

# Approve Second Publication and publish
#    [Arguments]    ${Timestamp}
#    Click Element And Highlight
#    ...    //p[contains(text(), "Data package secured in vault")]/../../small[contains(text(), "research-tqs${Timestamp}")]
#    Wait Until Element Is Visible And Highlight    //span[contains(text(), "Submitted for publication")]
#    Click Element And Highlight    ${clickable_button_actionmenu}
#    Click Element And Highlight    //a[contains(text(), "Approve for publication")]
#    Wait Until Element Is Visible And Highlight    //span[contains(text(), "Approved for publication")]
#    ${status}    Run Keyword And Return Status    Wait Until Element Is Visible And Highlight    //span[contains(text(), "Published")]
#    WHILE    ${status} == False    limit=10 minutes
#    Reload Page
#    Sleep    10s
#    ${status}    Run Keyword And Return Status    Element Should Be Visible
#    ...    //span[contains(text(), "Published")]
#    END

Verify User Has No Action Rights
    Wait Until Element Is Visible And Highlight       //button[@title="Create folders"]
    Element Should Be Disabled                        //button[@title="Create folders"]
    Wait Until Element Is Visible And Highlight       //button[@id="uploadMenu"]
    Element Should Be Disabled                        //button[@id="uploadMenu"]

Verify Admin Menu Is Not Visible
    Click Element And Highlight                       ${userdropdown}
    Element Should Not Be Visible                     ${clickable_button_administration}
    Click Element And Highlight                       ${userdropdown}

Verify System Metadata And Landing Page
    Click Element And Highlight                       //i[@title="Show system metadata"]
    Click Element And Highlight                       //a[contains(text(), "public.yoda")]
    Wait Until Element Is Visible And Highlight
    ...                                               //h1[contains(text(), "Data Publication Platform of Utrecht University")]
    #Removed step: "View Data Package Contents On WebDAV" until we can fix the yoda:8445
    # View Data Package Contents On WebDAV
    # Go Back does not work well in FireFox
    # Execute JavaScript                                window.history.back()
    # Sleep                                             1s

View Data Package Contents On WebDAV
    Click Element And Highlight                       //a[@id="viewContents"]
    Switch Window                                     NEW
    Wait Until Element Is Visible And Highlight       //a[text()="Yoda Data"]
    Click Element And Highlight                       //a[@href="original/"]
    Wait Until Element Is Visible And Highlight       //a[@href="yoda-metadata.json"]
    Close Window
    Switch Window                                     MAIN

Create and verify Banner
    Input Text And Highlight                          //textarea[@id="admin-banner-message"]                      Maintenance Banner Test
    Click Element And Highlight                       //button[@id="admin-set-banner"]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Set banner message successfully")]]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Maintenance Banner Test")]]
    Check color of warning banner                     /#ffc107
    Click Element And Highlight                       //input[@id="admin-banner-importance"]
    Click Element And Highlight                       //button[@id="admin-set-banner"]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Set banner message successfully")]]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Maintenance Banner Test")]]
    Check color of danger banner                      /#dc3545
    Click Element And Highlight                       //button[@id="admin-remove-banner"]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Banner removed successfully")]]

Select theme
    [Arguments]                                       ${theme}
    Click Element And Highlight                       //select[@id="admin-theme-selection"]
    Click Element And Highlight                       //option[@value="${theme}"]
    Click Element And Highlight                       //button[@id="admin-set-theme"]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Theme changed successfully.")]]

Check theme color of button
    [Arguments]                                       ${themecolor}
    ${color: str}                                     Execute JavaScript
    ...                                               return window.getComputedStyle(document.querySelector('#admin-set-theme')).getPropertyValue('--bs-btn-bg').trim();
    Should Be Equal                                   /${color}                          ${themecolor}

Check color of danger banner
    [Arguments]                                       ${bannercolor}
    ${color: str}                                     Execute JavaScript
    ...                                               return window.getComputedStyle(document.querySelector('div[role="alert"]')).getPropertyValue('--bs-danger').trim();
    Should Be Equal                                   /${color}                          ${bannercolor}

Check color of warning banner
    [Arguments]                                       ${bannercolor}
    ${color: str}                                     Execute JavaScript
    ...                                               return window.getComputedStyle(document.querySelector('div[role="alert"]')).getPropertyValue('--bs-warning').trim();
    Should Be Equal                                   /${color}                          ${bannercolor}

Verify Publication Terms
    ${calendar_date: str}                             DateTime.Get Current Date   result_format=%d/%m/%Y
    ${testterms: str}                                 Set Variable                       <h2>This is a Publication Terms Test executed On ${calendar_date}</h2>
    Input Text And Highlight                          //textarea[@id="admin-publication-terms"]                   ${testterms}${MULTILINE_TERMS_ESPECIAL}
    Put into view and click                           //button[@id="admin-set-terms"]
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Publication terms updated successfully.")]]
    Put into view and click                           //button[@id="admin-create-preview"]
    Wait Until Element Is Visible And Highlight       //textarea[text()[contains(.,"${testterms}")]]
    Click Element And Highlight                       //button[text()[contains(.,"Cancel")]]
    # Reset Terms and Conditions
    Clear Element Text                                //textarea[@id="admin-publication-terms"]
    Input Text And Highlight                          //textarea[@id="admin-publication-terms"]                   ${TermsLight}
    Wait Until Element Is Visible And Highlight       //div[text()[contains(.,"Publication terms updated successfully")]]
