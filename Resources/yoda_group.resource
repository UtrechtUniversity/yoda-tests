*** Settings ***
Resource    ./_generic_yoda.resource


*** Variables ***
${input_expiration_date}           //input[@id="f-group-create-expiration-date"]
${dropdown_data_classification}    //span[@id="select2-f-group-create-data-classification-container"]
${group_description_field}         //input[@id="f-group-create-description"]
${select2_search_field}            //input[@class="select2-search__field"]
${create_group_submit}             //input[@id="f-group-create-submit"]


*** Keywords ***
Check And Delete Datamanager Group
    [Arguments]                                       ${test_main_category: str}
    Put Into View And Click                           //div[@data-name="${test_main_category}"]/a/i
    ${status: bool}                                   Run Keyword And Return Status
    ...                                               Click Element And Highlight        //a[@data-name="datamanager-${test_main_category}"]
    IF    ${status}    Remove Group    datamanager-${test_main_category}

Create Group
    [Arguments]                                       ${grouptype: str}                  ${test_main_category: str}                        ${test_subcategory: str}                          ${timestamp: str}        ${schema: str}
    ${day: str}                                       DateTime.Get Current Date          result_format=%d
    ${month: str}                                     DateTime.Get Current Date          result_format=%m
    ${next_year: str}                                 DateTime.Get Current Date          result_format=%Y         increment=366 days

    Click Element And Highlight                       //button[@title="Create new group"]

    # Select Category
    Click Element And Highlight                       //span[@data-select2-id="1"]
    Input Text And Highlight                          ${select2_search_field}            ${test_main_category}
    Wait Until Element Is Visible                     //span[contains(text(), "${test_main_category}")]
    Click Element And Highlight                       //span[contains(text(), "${test_main_category}")]
    Click Element And Highlight                       ${group_description_field}

    # Select Subcategory
    Click Element And Highlight                       //span[@id="select2-f-group-create-subcategory-container"]
    Input Text And Highlight                          //input[@aria-controls="select2-f-group-create-subcategory-results"]                 ${test_subcategory}
    Click Element And Highlight                       //span[contains(text(), "${test_subcategory}")]

    # Select Metadata schema
    Select Metadata Schema                            ${schema}

    # Select Group Type
    Select Group Type                                 ${grouptype}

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
            Press Keys                                        ${input_expiration_date}           ${month}\\TAB
            Press Keys                                        ${input_expiration_date}           ${next_year}
        END
    END

    # Input Group description
    Input Text And Highlight                          ${group_description_field}         ${timestamp} test group

    # Submit group
    Click Element And Highlight                       ${create_group_submit}

    Wait Until Element Is Visible
    ...                                               //div[contains(normalize-space(.), "Created group")]
    ...                                               10s
    ...                                               Group creation confirmation was not displayed within 10 seconds

Select Group
    [Arguments]                                       ${datamanagergroup: str}
    Click Element And Highlight                       //a[contains(text(), "${datamanagergroup}")]

Select Metadata Schema
    [Arguments]                                       ${schema: str}
    Click Element And Highlight                       //label[contains(text(),'Metadata schema')]/../div[1]
    Wait Until Element Is Visible                     ${select2_search_field}
    Input Text And Highlight                          ${select2_search_field}            ${schema}
    Click Element And Highlight                       //ul/li/span[contains(text(),'${schema}')]

Select Group Type
    [Arguments]                                       ${grouptype: str}
    Click Element And Highlight                       //button[@id="f-group-create-prefix-button"]
    Click Element And Highlight                       //a[@data-value="${grouptype}"]

Add User To Group
    [Arguments]                                       ${name: str}                       ${email: str}            ${groupname: str}
    Put Into View And Click                           //a[@data-name="${groupname}"]
    Click Element And Highlight                       //span[contains(text(), "Click here to add a user...")]
    Input Text And Highlight                          ${select2_search_field}            ${name}
    Click Element And Highlight                       //li/span[contains(text(), "${email}")]
    Click Element And Highlight                       //input[@id="f-user-create-submit"]

Select User
    [Arguments]                                       ${email: str}
    Click Element And Highlight                       //a[starts-with(@data-name, "${email}")]/input

Remove User From Group
    [Arguments]                                       ${email: str}
    #    Last user added is automatically selected after addition
    #    To select other checkboxes:    //a[starts-with(@data-name, "${email}")]/input
    Click Element And Highlight                       //a[@id="btn-remove-user-from-group"]
    Wait Until Element Is Visible And Highlight       //strong[contains(text(), "${email}")]
    Click Element And Highlight                       //button[@id="f-user-delete"]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Users were removed successfully.")]

Remove Group
    #    Last group added is automatically selected after addition
    #    To select other checkboxes:    //a[contains(text(), "${groupname}" )]
    [Arguments]                                       ${groupname: str}
    Click Element And Highlight                       //a[contains(text(), "Remove group")]
    Wait Until Element Is Visible And Highlight       //h5[contains(text(), "Confirm group removal")]
    Click Element And Highlight                       //button[@id="f-group-delete"]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Removed group ${groupname}")]

Add Role To User
    [Arguments]                                       ${role: str}
    #    Last user added is automatically selected after addition
    #    To select other checkboxes:    //a[starts-with(@data-name, "${email}")]/input
    Put Into View And Click                           //a[@title="${role}"]
    Wait Until Element Is Visible And Highlight       //div[starts-with(., "Roles for user") and contains(., "were updated successfully.")]
