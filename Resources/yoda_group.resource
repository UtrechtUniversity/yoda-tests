*** Settings ***
Resource    ./_generic_yoda.resource


*** Variables ***
${input_expiration_date}            //input[@id="f-group-create-expiration-date"]
${dropdown_data_classification}     //span[@id="select2-f-group-create-data-classification-container"]


*** Keywords ***
Check And Delete datamanager Group
    [Arguments]                                       ${test_main_category}
    Put Into View And Click                           //div[@data-name="${test_main_category}"]/a/i
    ${status: bool}                                   Run Keyword And Return Status                               Click Element And Highlight
    ...                                               //a[@data-name="datamanager-${test_main_category}"]
    IF    "${status}" == "True"
        Remove Group                                      datamanager-${test_main_category}
    END

Create Group
    [Arguments]                                       ${grouptype}                       ${test_main_category}    ${test_subcategory}      ${timestamp}             ${schema}
    ${day: str}                                            DateTime.Get Current Date          result_format=%d
    ${month: str}                                          DateTime.get current date          result_format=%m
    ${next_year: str}                                      DateTime.get current date          result_format=%Y     increment=366 days

    Click Element And Highlight                       //button[@title="Create new group"]
    # Select Category
    Click Element And Highlight                       //span[@data-select2-id="1"]
    Input Text And Highlight                          //input[@class="select2-search__field"]                     ${test_main_category}
    Sleep                                             2s
    Click Element And Highlight                       //span[contains(text(), "${test_main_category}")]
    Click Element And Highlight                       //input[@id="f-group-create-description"]
    # Select Subcategory
    Click Element And Highlight                       //span[@id="select2-f-group-create-subcategory-container"]
    Input Text And Highlight                          //input[@aria-controls="select2-f-group-create-subcategory-results"]
    ...                                               ${test_subcategory}
    Click Element And Highlight                       //span[contains(text(), "${test_subcategory}")]
    # Select Metadata schema
    Select Metadata Schema                            ${schema}
    # Select Group Type
    Select Group type                                 ${grouptype}
    IF    "${grouptype}" == "research-"
        # Input Group Name
        Input Text And Highlight                          //input[@name="group_name"]        tqs${timestamp}
        # Input Data classification
        Click Element And Highlight                       ${dropdown_data_classification}
        Click Element And Highlight                       //li[contains(@id,'public')]
        # Input Group expiration date
        IF    'Firefox' in $BROWSER
            Press Keys                                        ${input_expiration_date}           ${month}/${day}/${next_year}
        ELSE
            Press Keys                                        ${input_expiration_date}           ${day}
            Press Keys                                        ${input_expiration_date}           ${month}TAB
            Press Keys                                        ${input_expiration_date}           ${next_year}
        END
    END
    # Input Group description
    Input Text And Highlight                          //input[@id="f-group-create-description"]                   ${timestamp} test group
    # Submit group
    Click Element And Highlight                       //input[@id="f-group-create-submit"]

    Wait Until Element Is Visible
    ...                                               //div[contains(normalize-space(.), "Created group")]
    ...                                               10s
    ...                                               Group creation confirmation was not displayed within 10 seconds

Select Group
    [Arguments]                                       ${datamanagergroup}
    Click Element And Highlight                       //a[contains(text(), "${datamanagergroup}")]

Select Metadata Schema
    [Arguments]                                       ${schema}
    Click Element And Highlight                       //label[contains(text(),'Metadata schema')]/../div[1]
    Sleep                                             2s
    Input Text And Highlight                          //input[@class="select2-search__field"]                     ${schema}
    Click Element And Highlight                       //ul/li/span[contains(text(),'${schema}')]

Select Group type
    [Arguments]                                       ${grouptype}
    Click Element And Highlight                       //button[@id="f-group-create-prefix-button"]
    Click Element And Highlight                       //a[@data-value="${grouptype}"]

Add User To Group
    [Arguments]                                       ${name}                            ${email}                 ${groupname}
    Put Into View And Click                           //a[@data-name="${groupname}"]
    Click Element And Highlight                       //span[contains(text(), "Click here to add a user..." )]
    Input Text And Highlight                          //input[@class="select2-search__field"]                     ${name}
    Click Element And Highlight                       //li/span[contains(text(), "${email}")]
    Click Element And Highlight                       //input[@id="f-user-create-submit"]

Select User
    [Arguments]                                       ${email}
    Click Element And Highlight                       //a[starts-with(@data-name, "${email}")]/input

Remove User From Group
    [Arguments]                                       ${email}
    #    Last user added is automatically selected after addition
    #    To select other checkboxes:    //a[starts-with(@data-name, "${email}")]/input
    Click Element And Highlight                       //a[@id="btn-remove-user-from-group"]
    Wait Until Element Is Visible And Highlight       //strong[contains(text(), "${email}" )]
    Click Element And Highlight                       //button[@id="f-user-delete"]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Users were removed successfully." )]

Remove Group
    #    Last group added is automatically selected after addition
    #    To select other checkboxes:    //a[contains(text(), "${groupname}" )]
    [Arguments]                                       ${groupname}
    Click Element And Highlight                       //a[contains(text(), "Remove group")]
    Wait Until Element Is Visible And Highlight       //h5[contains(text(), "Confirm group removal")]
    Click Element And Highlight                       //button[@id="f-group-delete"]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Removed group ${groupname}" )]

Add Role To User
    [Arguments]                                       ${role}
    #    Last user added is automatically selected after addition
    #    To select other checkboxes:    //a[starts-with(@data-name, "${email}")]/input
    Put into view and click                           //a[@title="${role}"]
    Wait Until Element Is Visible And Highlight       //div[starts-with(., "Roles for user") and contains(., "were updated successfully.")]
