*** Settings ***
Resource    ./yoda_group.resource
Resource    ./yoda_login.resource
Resource    ./yoda_metadata_form.resource
Resource    ./yoda_navigation.resource


*** Variables ***
${gocommands}      //a[@href="#Gocommands"]
${DOWNLOAD_DIR}    %{HOME}${/}Downloads


*** Keywords ***
Functional Admin Creates Group, Adds Users And Roles
    [Arguments]                                       ${admin_user_mail: str}
    ...                                               ${admin_user_id: str}
    ...                                               ${test_main_category: str}
    ...                                               ${test_subcategory: str}
    ...                                               ${timestamp: str}
    ...                                               ${schema: str}
    ...                                               ${datamanager_mail: str}
    ...                                               ${researcher_mail: str}
    ...                                               ${groupmanager_mail: str}
    # Login Yoda    ${admin_user_mail}    ${admin_user_id}
    Login Local Yoda                                  ${admin_user_mail}                 ${admin_user_id}
    Go To Group Manager
    Create Group                                      research-                          ${test_main_category}    ${test_subcategory}      ${timestamp}             ${schema}
    Add User To Group                                 researcher                         ${researcher_mail}       research-tqs${timestamp}
    Add User To Group                                 datamanager                        ${datamanager_mail}      research-tqs${timestamp}
    Add User To Group                                 groupmanager                       ${groupmanager_mail}     research-tqs${timestamp}
    # Add viewer rights only to groupmanager
    Add Role To User                                  Viewer rights
    Logout Yoda

Functional Admin Creates Simple Research Group
    [Arguments]                                       ${admin_user_mail: str}
    ...                                               ${admin_user_id: str}
    ...                                               ${test_main_category: str}
    ...                                               ${test_subcategory: str}
    ...                                               ${timestamp: str}
    ...                                               ${schema: str}
    ...                                               ${datamanager_mail: str}
    ...                                               ${researcher_mail: str}
    Login Local Yoda                                  ${admin_user_mail}                 ${admin_user_id}
    Go To Group Manager
    Create Group                                      research-                          ${test_main_category}    ${test_subcategory}      ${timestamp}             ${schema}
    Add User To Group                                 researcher                         ${researcher_mail}       research-tqs${timestamp}
    Add User To Group                                 datamanager                        ${datamanager_mail}      research-tqs${timestamp}
    Logout Yoda

Group Manager Has Viewer Rights Only
    [Arguments]                                       ${groupmanager_mail: str}          ${groupmanager_id: str}                           ${timestamp: str}
    Login Local Yoda                                  ${groupmanager_mail}               ${groupmanager_id}
    Select Research Folder                            ${timestamp}
    Verify User Has No Action Rights
    Logout Yoda

Researcher Uploads Data To Package And Submits For The Vault
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Search For Research Folder                        ${timestamp}
    Upload File
    Submit Data Package And Keep A Copy In Research Space
    Logout Yoda

Researcher Re-Submits Data Package For Acceptance To Vault
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Go To Notifications
    Select Rejected Research                          ${timestamp}
    Submit Data Package And Keep A Copy In Research Space
    Wait Until Element Is Visible And Highlight       //span[text()="Submitted"]
    Logout Yoda

Researcher Submits New Version Data Package For The Vault
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Go To Notifications
    Select Published Research                         ${timestamp}
    Go To Research
    Submit Data Package And Keep A Copy In Research Space
    Wait Until Element Is Visible And Highlight       //span[text()="Submitted"]
    Logout Yoda

Data Manager Rejects Submission
    [Arguments]                                       ${datamanager_mail: str}           ${datamanager_id: str}                            ${timestamp: str}
    Login Local Yoda                                  ${datamanager_mail}                ${datamanager_id}
    Go To Notifications
    Rejects Submission                                ${timestamp}
    Wait Until Element Is Visible And Highlight       //span[contains(text(), "Rejected")]
    Logout Yoda

Researcher Completes Core-2 Metadata Form
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Select Research Folder                            ${timestamp}
    Access Metadata Form
    Fill In Core-2 Metadata Form
    Logout Yoda

Researcher Completes Default-3 Metadata Form
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Select Research Folder                            ${timestamp}
    Access Metadata Form
    Fill In Default-3 Metadata Form
    Logout Yoda

Researcher Completes Epos-msl-1 Metadata Form
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Select Research Folder                            ${timestamp}
    Access Metadata Form
    Fill In Epos-msl-1 Metadata Form
    Logout Yoda

Data Manager Accepts Submission For The Vault
    [Arguments]                                       ${datamanager_mail: str}           ${datamanager_id: str}                            ${timestamp: str}
    Login Local Yoda                                  ${datamanager_mail}                ${datamanager_id}
    Go To Notifications
    Data Manager Accepts Submission                   ${timestamp}
    Logout Yoda

Researcher Submits For Publication
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Go To Notifications
    Submit For Publication                            ${timestamp}
    Accept Terms And Conditions
    Logout Yoda

Researcher Verifies New Version Of Data Package
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Select Published Research                         ${timestamp}
    # Verify there are ≥ 2 rows in the versions table
    ${version_rows: int}=                             Get Element Count
    ...                                               //div[contains(@class, 'version')]//table[contains(@class, 'table')]//tbody/tr
    Should Be True                                    ${version_rows} >= 2
    ...                                               msg=Expected at least 2 versions in the table, but found ${version_rows}
    Logout Yoda

Data Manager Approves Publication And Edits Metadata
    [Arguments]                                       ${datamanager_mail: str}           ${datamanager_id: str}                            ${timestamp: str}
    Login Local Yoda                                  ${datamanager_mail}                ${datamanager_id}
    Go To Notifications
    Approve And Publish                               ${timestamp}
    Run Keyword And Continue On Failure               Verify System Metadata And Landing Page
    Execute JavaScript                                window.history.back()
    Edit Metadata                                     ${timestamp}
    Execute JavaScript                                window.history.back()
    Logout Yoda

Data Manager Approves Publication
    [Arguments]                                       ${datamanager_mail: str}           ${datamanager_id: str}                            ${timestamp: str}
    Login Local Yoda                                  ${datamanager_mail}                ${datamanager_id}
    Go To Notifications
    Approve And Publish                               ${timestamp}
    Logout Yoda

Researcher Copies Datapackage From Vault To Research Space
    [Arguments]                                       ${researcher_mail: str}            ${researcher_id: str}    ${timestamp: str}
    Login Local Yoda                                  ${researcher_mail}                 ${researcher_id}
    Select Research Folder                            ${timestamp}
    Lock Research Space
    Go To Vault
    Select Vault Research Folder                      ${timestamp}
    Verify Datapackage Locked                         ${timestamp}
    Verify Research Space Is Unlocked
    Select Vault Research Folder                      ${timestamp}
    Copy Datapackage To Research Space                ${timestamp}
    Verify Datapackage Copied                         ${timestamp}
    Delete Copied Datapackage                         ${timestamp}
    Logout Yoda

Sort And Clear Notifications
    [Arguments]                                       ${user_mail: str}                  ${user_id: str}
    Login Local Yoda                                  ${user_mail}                       ${user_id}
    Go To Notifications
    Click Element And Highlight                       //button[contains(text(), 'Sort order')]
    Click Element And Highlight                       //a[contains(text(), 'Oldest first')]
    Sort Notifications To Oldest On Top
    Click Element And Highlight                       //button[contains(@title,"Mark all done")]
    Wait Until Element Is Visible And Highlight       //p[contains(text(),"All caught up! You have no new notifications.")]
    Logout Yoda

View Statistics
    [Arguments]                                       ${user_mail: str}                  ${user_id: str}          ${timestamp: str}
    Login Local Yoda                                  ${user_mail}                       ${user_id}
    Go To Statistics
    Check Statistics                                  ${timestamp}
    Logout Yoda

Check GoCommands Data
    Click Element And Highlight                       ${gocommands}
    # We check the value of "irods_host:" is not empty
    Wait Until Element Is Visible And Highlight       //span[text()="irods_host:"]
    ${valuehost: str}=                                Get Text                           //span[text()="irods_host:"]/following-sibling::span
    ${valuehost_stripped: str}=                       Strip String                       ${valuehost}
    Should Not Be Empty                               ${valuehost_stripped}              irods_host: has no value!
    # We check the value of irods_user_name: matches the currently logged in user’s name
    ${value_irods_user: str}=                         Get Text                           //span[text()="irods_user_name:"]/following-sibling::span
    ${value_irods_user_stripped: str}=                Strip String                       ${value_irods_user}
    # The value has inverted commas. We remove them before comparison.
    ${value_irods_user_clean: str}=                   Replace String                     ${value_irods_user_stripped}                      "                        ${EMPTY}
    ${user: str}=                                     Get Text                           //button[@id="userDropdown"]
    ${user_stripped: str}=                            Strip String                       ${user}
    Should Be Equal As Strings                        ${value_irods_user_clean}          ${user_stripped}

Wait For Downloaded File
    [Arguments]                                       ${file_name: str}                  ${timeout: str}=30s
    ${downloaded_file: str}=                          Set Variable                       ${DOWNLOAD_DIR}/${file_name}
    Wait Until Created                                ${downloaded_file}                 ${timeout}
    Wait Until Keyword Succeeds                       ${timeout}                         1s                       File Should Not Be Empty                          ${downloaded_file}
    RETURN                                            ${downloaded_file}

Get Latest Downloaded File
    [Arguments]                                       ${pattern: str}=*                  ${timeout: str}=30s
    Wait Until Keyword Succeeds                       ${timeout}                         1s                       Latest Downloaded File Should Exist               ${pattern}
    ${files: list}=                                   List Files In Directory            ${DOWNLOAD_DIR}          pattern=${pattern}
    Sort List                                         ${files}
    ${latest_file: str}=                              Get From List                      ${files}                 -1
    RETURN                                            ${DOWNLOAD_DIR}/${latest_file}

Latest Downloaded File Should Exist
    [Arguments]                                       ${pattern: str}=*
    ${files: str}=                                    List Files In Directory            ${DOWNLOAD_DIR}          pattern=${pattern}
    Should Not Be Empty                               ${files}

Read Downloaded Text File
    [Arguments]                                       ${file_name: str}                  ${timeout: str}=30s
    ${downloaded_file: str}=                          Wait For Downloaded File           ${file_name}             ${timeout}
    ${content: str}=                                  Get File                           ${downloaded_file}
    RETURN                                            ${content}

Read Latest Downloaded Text File
    [Arguments]                                       ${pattern: str}=*                  ${timeout: str}=30s
    ${downloaded_file: str}=                          Get Latest Downloaded File         ${pattern}               ${timeout}
    ${content: str}=                                  Get File                           ${downloaded_file}
    RETURN                                            ${content}

List Downloaded Files
    ${files: list}=                                   List Files In Directory            ${DOWNLOAD_DIR}
    Log Many                                          ${files}

Delete Downloaded Files
    [Arguments]                                       ${pattern: str}=*
    ${files: list}=                                   List Files In Directory            ${DOWNLOAD_DIR}          pattern=${pattern}
    FOR    ${file: str}    IN    @{files}
        Remove File                                       ${DOWNLOAD_DIR}/${file}
    END

Download And Check YAML File
    Delete Downloaded Files                           config*.yml
    Click Element And Highlight                       //button[@id="download-button2"]
    ${yaml_file: str}=                                Get Latest Downloaded File         config*.yml              30s
    ${yaml_text: str}=                                Get File                           ${yaml_file}
    List Downloaded Files
    Log                                               ${yaml_text}
    Should Contain                                    ${yaml_text}                       irods_host:
    Should Contain                                    ${yaml_text}                       irods_user_name:

Download And Check CSV File
    Delete Downloaded Files                           *.csv
    Put Into View And Click                           //button[@id="export-statistics"]
    ${csv_file: str}=                                 Get Latest Downloaded File         *.csv                    30s
    ${csv_text: str}=                                 Get File                           ${csv_file}
    List Downloaded Files
    Log                                               ${csv_text}
    Should Contain                                    ${csv_text}                        category

Check Statistics
    [Arguments]                                       ${timestamp: str}
    Wait Until Element Is Visible And Highlight       //div[@id="messages"]/following-sibling::h1[text()="Statistics"]
    Wait Until Element Is Visible And Highlight       //p[@class="placeholder-text" and contains(text(),"Please select a group")]
    # We check that element //div[@id="storage-chart"]/canvas is displayed
    Scroll Element Into View                          //table[@id="group-browser"]/tbody/tr[@class="odd"]/td[1]
    Click Element And Highlight                       //table[@id="group-browser"]/tbody/tr[@class="odd"]/td[1]
    Wait Until Element Is Visible And Highlight       //div[@id="storage-chart"]/canvas
    # We check that the last created research group version is pressent. There is no Storage data since the process is trigered once every 24h
    Input Text And Highlight                          //input[@id="search-group-table"]                           research-tqs${timestamp}
    Wait Until Element Is Visible And Highlight       //div[@data-name="research-tqs${timestamp}"]
    Click Element And Highlight                       //div[@data-name="research-tqs${timestamp}"]
    Wait Until Element Is Visible And Highlight       //div[@id="storage-chart-message"]/p[text()="No storage information found."]

Check Category Statistics
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Category statistic")]
    Download And Check CSV File

# Clean Yoda
#    [Arguments]    ${admin_user_mail}    ${admin_user_id}    ${test_main_category}    ${datamanager_mail}
#    Login Yoda    ${admin_user_mail}    ${admin_user_id}
#    Go To Group Manager
#    Select Root Test Category    ${test_main_category}
#    Select Group    datamanager-${test_main_category}
#    Select User    ${datamanager_mail}
#    Remove User From Group    ${datamanager_mail}
#    Remove Group    datamanager-${test_main_category}
#    Logout Yoda
