*** Settings ***
Resource    ./_generic_yoda.resource


*** Variables ***
# Field locators
${title}                                       //input[@name="yoda_Title"]
${description}                                 //textarea[@name="yoda_Description"]
${version}                                     //input[@id="yoda_Version"]
${collected_start_date}                        //input[@id="yoda_Collected_Start_Date"]
${collected_end_date}                          //input[@id="yoda_Collected_End_Date"]
${covered_period_start_date}                   //input[@id="yoda_Covered_Period_Start_Date"]
${covered_period_end_date}                     //input[@id="yoda_Covered_Period_End_Date"]
${coverage_start_date}                         //input[@id="yoda_Coverage_Start_Date"]
${coverage_end_date}                           //input[@id="yoda_Coverage_End_Date"]
${geolocation_period_covered_start_date}       //input[@id="yoda_GeoLocation_0_Description_Temporal_Start_Date"]
${geolocation_period_covered_end_date}         //input[@id="yoda_GeoLocation_0_Description_Temporal_End_Date"]
${collection_name}                             //input[@id="yoda_Collection_Name"]
${embargo_end_date}                            //input[@id="yoda_Embargo_End_Date"]
${remarks}                                     //input[@id="yoda_Remarks"]

# Test data
${title_value}                                 The Hobbit, or There and Back Again
${description_value}                           I left home with a company of dwarves, faced many dangers, and returned with stories - and a little more than I expected.
${funding_reference_value}                     Thorin's letter
${funder_value}                                Thorin Oakenshield
${award_number_value}                          T.A. 2941
${creator_given_name_value}                    Bilbo
${creator_family_name_value}                   Baggins
${creator_affiliation_value}                   Utrecht University
${creator_identifier_value}                    https://orcid.org/0009-0005-4692-1299
${contributor_given_name_value}                Gandalf
${contributor_family_name_value}               The Grey
${contributor_type_value}                      Supervisor
${contributor_affiliation_value}               Utrecht University
${contributor_affiliation_identifier_value}    https://ror.org/003meye08
${contributor_identifier_value}                https://orcid.org/0009-0005-4692-1299
${discipline_value}                            Humanities - History and archaeology (6.1)
${research_discipline_value}                   Geochemistry
${location_value}                              Hobbiton, The Shire
${keyword_value}                               hobbit
${epos_keyword_1_value}                        Material
${epos_keyword_2_value}                        meteorite
${related_resource_relation_value}             Continues: Continues this current datapackage
${related_resource_title_value}                University policy framework for research data Utrecht University
${related_resource_identifier_value}           https://doi.org/10.24416/uu01-hesuhs
${collection_name_value}                       Project Super Test
${data_type_value}                             Other Document
${data_classification_value}                   Public
${remarks_value}                               If more of us valued food and cheer and song above hoarded gold, it would be a merrier world.
${contact_given_name_value}                    Thorin
${contact_family_name_value}                   Oakenshield
${contact_identifier_value}                    https://orcid.org/0009-0005-4692-1299


*** Keywords ***
Fill In Date Field
    [Arguments]                                       ${field: str}
    ${day: str}                                       DateTime.Get Current Date          result_format=%d
    ${month: str}                                     DateTime.Get Current Date          result_format=%m
    ${year: str}                                      DateTime.Get Current Date          result_format=%Y

    IF    'firefox' in $BROWSER
        Press Keys                                        ${field}                           ${month}/${day}/${year}
    ELSE
        Press Keys                                        ${field}                           ${day}
        Press Keys                                        ${field}                           ${month}TAB
        Press Keys                                        ${field}                           ${year}
    END

Fill In Enum Field
    [Arguments]                                       ${field: str}                      ${option: str}
    ${input: str}                                     Set Variable                       xpath=//fieldset[.//legend[normalize-space(.)='${field}*']]//input[@role='combobox'] | //label[normalize-space(.)='${field}*']/following-sibling::div//input[@role='combobox']

    Click Element And Highlight                       ${input}
    Input Text                                        ${input}                           ${option}

    ${option_locator: str}                            Set Variable                       xpath=//*[@role='option' and normalize-space(.)='${option}']
    Wait Until Element Is Visible                     ${option_locator}                  10s
    Click Element And Highlight                       ${option_locator}

Empty Metadata Form
    # This is a check to empty metadata form if partially filled in
    ${empty: bool}                                    Run Keyword And Return Status      Element Should Be Visible
    ...                                               //button[contains(text(), "Delete all metadata")]
    IF    $empty
        Click Element And Highlight                       //button[contains(text(), "Delete all metadata")]
        Click Element And Highlight                       //button[contains(text(), "Yes, delete all metadata!")]
    END

Fill In Title And Description
    Input Text And Highlight                          ${title}                           ${title_value}
    Input Text And Highlight                          ${description}                     ${description_value}

Fill In Discipline
    Fill In Enum Field                                Discipline                         ${discipline_value}

Fill In Research Discipline
    Fill In Enum Field                                Research discipline                ${research_discipline_value}

Fill In Originating Laboratory
    Click Element And Highlight                       //input[@id="react-select-3-input"]
    Click Element And Highlight                       //div[@id="react-select-3-option-10"]

Fill In Version
    ${version_value: str}                             Get Text                           //footer/div/p[@class="text-muted"]
    Input Text And Highlight                          ${version}                         ${version_value}

Fill In Collection Period
    Click Element And Highlight                       ${collected_start_date}
    Fill In Date Field                                field=${collected_start_date}
    Fill In Date Field                                field=${collected_end_date}

Fill In Location
    Put Into View And Input Text                      //input[@id="yoda_Covered_Geolocation_Place_0"]             ${location_value}

Fill In Period Covered
    Click Element And Highlight                       ${covered_period_start_date}
    Fill In Date Field                                field=${covered_period_start_date}
    Fill In Date Field                                field=${covered_period_end_date}

Fill In Coverage
    Click Element And Highlight                       ${coverage_start_date}
    Fill In Date Field                                field=${coverage_start_date}
    Fill In Date Field                                field=${coverage_end_date}

Fill In Geolocation Period Covered
    Click Element And Highlight                       ${geolocation_period_covered_start_date}
    Fill In Date Field                                field=${geolocation_period_covered_start_date}
    Fill In Date Field                                field=${geolocation_period_covered_end_date}

Fill In Keywords
    [Arguments]                                       ${schema: str}
    IF    $schema == "epos-msl-1"
        Click Element And Highlight                       //div[@class="ant-select-selector"]
        Click Element And Highlight                       //span[contains(text(), "${epos_keyword_1_value}")]/../../span/span/*
        Click Element And Highlight                       //span[contains(text(), "${epos_keyword_2_value}")]
        Element Should Be Visible                         //span[@class="ant-select-selection-item"]/span[contains(text(), "${epos_keyword_1_value}")]
        Element Should Be Visible                         //span[@class="ant-select-selection-item"]/span[contains(text(), "${epos_keyword_2_value}")]
    ELSE
        Input Text                                        css:input[placeholder="Enter keyword and press Enter"]      ${keyword_value}
        Press Keys                                        css:input[placeholder="Enter keyword and press Enter"]      ENTER
    END

Fill In Related Resource
    [Arguments]                                       ${schema: str}
    IF    $schema == "epos-msl-1"
        ${relation_type: str}                             Set Variable                       //input[@id="react-select-5-input"]
        ${relation_identifier: str}                       Set Variable                       //input[@id="react-select-6-input"]
    ELSE
        ${relation_type: str}                             Set Variable                       //input[@id="react-select-4-input"]
        ${relation_identifier: str}                       Set Variable                       //input[@id="react-select-5-input"]
    END
    # Relation type
    Put Into View And Click                           ${relation_type}
    Click Element And Highlight                       ${relation_type}
    Click Element And Highlight                       //div[contains(text(), "${related_resource_relation_value}")]
    # Title of the related resource
    Input Text And Highlight                          //input[@id="yoda_Related_Resource_0_Title"]                ${related_resource_title_value}
    # Persistent identifier
    Click Element And Highlight                       ${relation_identifier}
    Click Element And Highlight                       //div[contains(text(), "DOI")]
    Input Text And Highlight                          //input[@id="yoda_Related_Resource_0_Persistent_Identifier_Identifier"]
    ...                                               ${related_resource_identifier_value}

Fill In Collection Name
    Input Text And Highlight                          ${collection_name}                 ${collection_name_value}

Fill In Funding
    [Arguments]                                       ${schema: str}
    IF    $schema == "epos-msl-1"
        Input Text And Highlight                          //input[@id="yoda_Funding_Reference_0_Funder_Reference"]    ${funding_reference_value}
    END
    Input Text And Highlight                          //input[@id="yoda_Funding_Reference_0_Funder_Name"]         ${funder_value}
    Put Into View And Input Text                      //input[@id="yoda_Funding_Reference_0_Award_Number"]        ${award_number_value}

Fill In Embargo End Date
    Click Element And Highlight                       ${embargo_end_date}
    Fill In Date Field                                field=${embargo_end_date}

Fill In Data Type
    Fill In Enum Field                                Data type                          ${data_type_value}

Fill In Data Classification
    Fill In Enum Field                                Data classification                ${data_classification_value}

Fill In Remarks
    Input Text And Highlight                          ${remarks}                         ${remarks_value}

Fill In Creator
    # Creator - Given Name
    Put Into View And Input Text                      //input[@id="yoda_Creator_0_Name_Given_Name"]               ${creator_given_name_value}
    # Creator - Family Name
    Input Text And Highlight                          //input[@id="yoda_Creator_0_Name_Family_Name"]              ${creator_family_name_value}

    # Creator Affiliation - Name
    ${affiliation: str}                               Set Variable                       xpath=//div[contains(@class,"compound-field")][.//label[starts-with(normalize-space(.),"Affiliation name")]]//input[@role="combobox"]
    Click Element And Highlight                       ${affiliation}
    Input Text                                        ${affiliation}                     ${creator_affiliation_value}
    ${option: str}                                    Set Variable                       xpath=//*[@role="option" and normalize-space(.)="${creator_affiliation_value}"]
    Click Element And Highlight                       ${option}

    # Creator - Person identifier - Type
    ${person_id_block: str}                           Set Variable                       xpath=(//legend[normalize-space(.)="Person identifier"])[1]/..
    ${type_input: str}                                Set Variable                       ${person_id_block}//label[normalize-space(.)="Type"]/ancestor::div[contains(@class,"compound-field")][1]//input[@role="combobox"]
    Put Into View And Click                           ${type_input}
    ${orcid_option: str}                              Set Variable                       xpath=//*[@role="option" and normalize-space(.)="ORCID"]
    Click Element And Highlight                       ${orcid_option}

    # Creator - Person identifier - Identifier
    Input Text And Highlight                          //legend[text()="Creator"]/..//label[text()="Identifier"]/..//input
    ...                                               ${creator_identifier_value}

Fill In Contributor
    # Contributor Given Name
    Put Into View And Input Text                      //input[@id="yoda_Contributor_0_Name_Given_Name"]           ${contributor_given_name_value}
    # Contributor Family Name
    Input Text And Highlight                          //input[@id="yoda_Contributor_0_Name_Family_Name"]          ${contributor_family_name_value}

    # Contributor type
    ${contributor_type: str}                          Set Variable                       xpath=//div[contains(@class,"form-group")][.//label[normalize-space(.)="Contributor type"]]//input[@role="combobox"]
    Click Element And Highlight                       ${contributor_type}
    Input Text                                        ${contributor_type}                ${contributor_type_value}
    ${option: str}                                    Set Variable                       xpath=//div[contains(@id,"-option-") and normalize-space(.)="${contributor_type_value}"]
    Click Element And Highlight                       ${option}

    # Contributor Affiliation - Name
    ${affiliation: str}                               Set Variable                       xpath=(//div[contains(@class,"compound-field")][.//label[starts-with(normalize-space(.),"Affiliation name")]]//input[@role="combobox"])[2]
    Click Element And Highlight                       ${affiliation}
    Input Text                                        ${affiliation}                     ${contributor_affiliation_value}
    ${option: str}                                    Set Variable                       xpath=//*[@role="option" and normalize-space(.)="${contributor_affiliation_value}"]
    Click Element And Highlight                       ${option}

    # Contributor - Person identifier - Type
    ${person_id_block: str}                           Set Variable                       xpath=(//legend[normalize-space(.)="Person identifier"])[2]/..
    ${type_input: str}                                Set Variable                       ${person_id_block}//label[normalize-space(.)="Type"]/ancestor::div[contains(@class,"compound-field")][1]//input[@role="combobox"]
    Put Into View And Click                           ${type_input}
    ${orcid_option: str}                              Set Variable                       xpath=//*[@role="option" and normalize-space(.)="ORCID"]
    Click Element And Highlight                       ${orcid_option}

    # Contributor - Person identifier - Identifier
    Input Text And Highlight                          //legend[text()="Contributor"]/..//label[text()="Identifier"]/..//input
    ...                                               ${contributor_identifier_value}

Fill In Contact Person
    # Contact person - Given Name
    Input Text And Highlight                          //input[@id="yoda_Contact_0_Name_Given_Name"]               ${contact_given_name_value}
    # Contact person - Family Name
    Input Text And Highlight                          //input[@id="yoda_Contact_0_Name_Family_Name"]              ${contact_family_name_value}

    # Contact person - Person identifier - Type
    ${person_id_block: str}                           Set Variable                       xpath=(//legend[normalize-space(.)="Person identifier"])[3]/..
    ${type_input: str}                                Set Variable                       ${person_id_block}//label[normalize-space(.)="Type"]/ancestor::div[contains(@class,"compound-field")][1]//input[@role="combobox"]
    Put Into View And Click                           ${type_input}
    ${orcid_option: str}                              Set Variable                       xpath=//*[@role="option" and normalize-space(.)="ORCID"]
    Click Element And Highlight                       ${orcid_option}

    # Contact person - Person identifier - Identifier
    Input Text And Highlight                          //legend[text()="Contact person"]/..//label[contains(text(), "Identifier")]/..//input
    ...                                               ${contact_identifier_value}

Save And Close Metadata Form
    [Arguments]                                       ${required_fields: int}
    ${green_bar_locator: str}                         Set Variable                       //div[@title="Required for the vault: ${required_fields}, currently filled required fields: ${required_fields}"]
    Execute JavaScript                                window.scrollTo(0, 0)
    Wait Until Element Is Visible And Highlight       ${green_bar_locator}
    Put Into View And Click                           (//button[contains(text(), "Save")])[1]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Updated metadata")]
    Click Element And Highlight                       //a[@title="Close metadata form"]

Fill In Core-2 Metadata Form
    Empty Metadata Form
    Fill In Title And Description
    Fill In Discipline
    Fill In Keywords                                  schema=core-2
    Fill In Data Classification
    Fill In Creator
    Save And Close Metadata Form                      required_fields=13

Fill In Default-3 Metadata Form
    Empty Metadata Form
    Fill In Title And Description
    Fill In Discipline
    Fill In Version
    Fill In Collection Period
    Fill In Location
    Fill In Period Covered
    Fill In Keywords                                  schema=default-3
    Fill In Related Resource                          schema=default-3
    Fill In Embargo End Date
    Fill In Data Classification
    Fill In Collection Name
    Fill In Funding                                   schema=default-3
    Fill In Remarks
    Fill In Creator
    Fill In Contributor
    Save And Close Metadata Form                      required_fields=24

Fill In Epos-msl-1 Metadata Form
    Empty Metadata Form
    Fill In Title And Description
    Fill In Research Discipline
    Fill In Originating Laboratory
    Fill In Version
    Fill In Collection Period
    Fill In Coverage
    Fill In Keywords                                  schema=epos-msl-1
    Fill In Related Resource                          schema=epos-msl-1
    Fill In Funding                                   schema=epos-msl-1
    Fill In Embargo End Date
    Fill In Data Type
    Fill In Data Classification
    Fill In Creator
    Fill In Contributor
    Fill In Contact Person
    Save And Close Metadata Form                      required_fields=33
