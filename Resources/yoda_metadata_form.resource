*** Settings ***
Resource    ./_generic_yoda.resource


*** Variables ***
${collected_start_date}                 //input[@id="yoda_Collected_Start_Date"]
${collected_end_date}                   //input[@id="yoda_Collected_End_Date"]
${covered_period_start_date}            //input[@id="yoda_Covered_Period_Start_Date"]
${covered_period_end_date}              //input[@id="yoda_Covered_Period_End_Date"]
${covered_period_start_date_EPOS}       //input[@id="yoda_GeoLocation_0_Description_Temporal_Start_Date"]
${covered_period_end_date_EPOS}         //input[@id="yoda_GeoLocation_0_Description_Temporal_End_Date"]
${embargo_end_date}                     //input[@id="yoda_Embargo_End_Date"]


*** Keywords ***
Fill In Date Field
    [Arguments]                                       ${field}                           ${day}                   ${month}                 ${year}
    IF    'firefox' in $BROWSER
        Press Keys                                        ${field}                           ${month}/${day}/${year}
    ELSE
        Press Keys                                        ${field}                           ${day}
        Press Keys                                        ${field}                           ${month}TAB
        Press Keys                                        ${field}                           ${year}
    END

Fill In Default-3 Metadata Form
    ${day}                                            DateTime.Get Current Date    result_format=%d
    ${month}                                          DateTime.Get Current Date    result_format=%m
    ${current_year}                                   DateTime.Get Current Date    result_format=%Y
    ${next_year}                                      DateTime.Get Current Date    result_format=%Y  increment=+365 days
    # This is a check to empty metadata form if partially filled in
    ${empty}                                          Run Keyword And Return Status                               Element Should Be Visible
    ...                                               //button[contains(text(), "Delete all metadata")]
    IF    ${empty} == True
        Click Element And Highlight                       //button[contains(text(), "Delete all metadata")]
        Click Element And Highlight                       //button[contains(text(), "Yes, delete all metadata!")]
    END
    # Title
    Input Text And Highlight                          //input[@name="yoda_Title"]        Title Test Default-3 ${Timestamp}
    # Description
    Input Text And Highlight                          //textarea[@name="yoda_Description"]                        Test Description Tex Default-3 ${Timestamp} t
    # Discipline
    Click Element And Highlight                       //legend[contains(text(), "Discipline")]/..//div/*/input[@id="react-select-2-input"]
    Click Element And Highlight                       //div[@id="react-select-2-option-38"]
    # Version
    ${version}                                        Get Text                           //footer/div/p[@class="text-muted"]
    Input Text And Highlight                          //input[@id="yoda_Version"]        ${version}
    # Collection process
    Click Element And Highlight                       //input[@id="yoda_Collected_Start_Date"]
    Fill In Date Field                                field=${collected_start_date}                               day=${day}               month=${month}           year=${current_year}
    Click Element And Highlight                       //input[@id="yoda_Collected_End_Date"]
    Fill In Date Field                                field=${collected_end_date}        day=${day}               month=${month}           year=${next_year}
    # Location
    Put into view and input text                      //input[@id="yoda_Covered_Geolocation_Place_0"]             Granada
    # Period covered
    Click Element And Highlight                       //input[@id="yoda_Collected_Start_Date"]
    Fill In Date Field                                field=${covered_period_start_date}                          day=${day}               month=${month}           year=${current_year}
    Click Element And Highlight                       //input[@id="yoda_Collected_End_Date"]
    Fill In Date Field                                field=${covered_period_end_date}                            day=${day}               month=${month}           year=${next_year}
    # Keywords
    Input Text And Highlight                          //input[@id="yoda_Keyword_0"]                               TEST
    # Relation type
    Put into view and click                           //input[@id="react-select-4-input"]
    Click Element And Highlight                       //input[@id="react-select-4-input"]
    Click Element And Highlight                       //div[contains(text(), "Continues: Continues this current datapackage")]
    # Title of the related resource
    Input Text And Highlight                          //input[@id="yoda_Related_Resource_0_Title"]                SUPER TEST
    # Persistent identifier
    Click Element And Highlight                       //input[@id="react-select-5-input"]
    Click Element And Highlight                       //div[contains(text(), "DOI")]
    Input Text And Highlight                          //input[@id="yoda_Related_Resource_0_Persistent_Identifier_Identifier"]
    ...                                               10.00012/UU01-GHXCW0
    # Embargo end date
    Click Element And Highlight                       ${embargo_end_date}
    Fill In Date Field                                field=${embargo_end_date}          day=${day}               month=${month}           year=${next_year}
    # Data classification
    Put into view and click                           //input[@id="react-select-7-input"]
    Click Element And Highlight                       //div[contains(text(), "Public")]
    # Name of collection
    Input Text And Highlight                          //input[@id="yoda_Collection_Name"]                         Project Super Test
    # Funder
    Input Text And Highlight                          //input[@id="yoda_Funding_Reference_0_Funder_Name"]         Mr. Funder Inc.
    # Award number
    Put into view and input text                      //input[@id="yoda_Funding_Reference_0_Award_Number"]        NSF 1234567
    # Remarks
    Input Text And Highlight                          //input[@id="yoda_Remarks"]        Remarks from the datamanager
    # Creator Given Name
    Put into view and input text                      //input[@id="yoda_Creator_0_Name_Given_Name"]               Creator Given Name
    # Creator Family Name
    Input Text And Highlight                          //input[@id="yoda_Creator_0_Name_Family_Name"]              Creator Family Name
    # Creator Affiliation name
    Put into view and click                           //input[@id="react-select-8-input"]
    Click Element And Highlight                       //div[contains(text(), "Alfa College")]
    # Creator Affiliation identifier
    Input Text And Highlight                          //small[contains(text(), "affiliation of the creator")]/../..//*/input[@class="form-control"]
    ...                                               https://ror.org/030ms0k96
    # Creator Person identifier Type
    Put into view and click                           //input[@id="react-select-9-input"]
    Click Element And Highlight                       //div[contains(text(), "DAI")]
    Sleep                                             1s
    Input Text And Highlight                          //legend[text()="Creator"]/..//label[text()="Identifier"]/..//input
    ...                                               info:eu-repo/dai/nl/56253583500
    # Contributor Given Name
    Put into view and input text                      //input[@id="yoda_Contributor_0_Name_Given_Name"]           Contributor Given
    # Contributor Family Name
    Input Text And Highlight                          //input[@id="yoda_Contributor_0_Name_Family_Name"]          Contributor Family
    # Contributor Affiliation name
    Put into view and click                           //input[@id="react-select-11-input"]
    Click Element And Highlight                       //div[contains(text(), "Avans+")]
    # Contributor Affiliation identifier
    Input Text And Highlight                          (//legend[text()="Contributor"]/..//label[text()="Affiliation identifier"]/..//input)[1]
    ...                                               https://ror.org/003meye08
    # Contributor Type identifier
    Put into view and click                           //input[@id="react-select-12-input"]
    Click Element And Highlight                       //div[contains(text(), "Author identifier (Scopus)")]
    # Contributor Person identifier
    Click Element And Highlight                       (//legend[text()="Contributor"]/..//label[text()="Identifier"]/..//input)[1]
    # This keyword deals with this field and firefox
    Execute JavaScript                                document.evaluate('(//legend[text()="Contributor"]/..//label[text()="Identifier"]/..//input)[1]', document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value = "56253583400";
    Execute Javascript                                window.scrollTo(0, 0)  # scroll to top
    Sleep                                             5s
    # Green bar 100%
    Wait Until Element Is Visible And Highlight       //div[@title="Required for the vault: 25, currently filled required fields: 25"]
    Put into view and click                           //button[contains(text(), "Save")]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Updated metadata")]
    Click Element And Highlight                       //a[@title="Close metadata form"]

Fill In epos-msl-0 Metadata Form
    ${day}                                            DateTime.Get Current Date    result_format=%d
    ${month}                                          DateTime.Get Current Date    result_format=%m
    ${current_year}                                   DateTime.Get Current Date    result_format=%Y
    ${next_year}                                      DateTime.Get Current Date    result_format=%Y  increment=+365 days
    # This is a check to empty metadata form if partially filled in
    ${empty}                                          Run Keyword And Return Status                               Element Should Be Visible
    ...                                               //button[contains(text(), "Delete all metadata")]
    IF    ${empty} == True
        Click Element And Highlight                       //button[contains(text(), "Delete all metadata")]
        Click Element And Highlight                       //button[contains(text(), "Yes, delete all metadata!")]
    END
    # Title
    Input Text And Highlight                          //input[@name="yoda_Title"]        Title Test epos-msl-0 ${Timestamp}
    # Abstract
    Input Text And Highlight                          //textarea[@name="yoda_Description"]                        Abstract Text epos-msl-0 Test ${Timestamp}
    # Research discipline
    Click Element And Highlight                       //legend[contains(text(), "Research discipline")]/..//input[@id="react-select-2-input"]
    Click Element And Highlight                       //div[@id="react-select-2-option-3"]
    # Originating laboratory
    Click Element And Highlight                       //input[@id="react-select-3-input"]
    Click Element And Highlight                       //div[@id="react-select-3-option-10"]
    # Version
    ${version}                                        Get Text                           //footer/div/p[@class="text-muted"]
    Input Text And Highlight                          //input[@id="yoda_Version"]        ${version}
    # Collection period
    Click Element And Highlight                       //input[@id="yoda_Collected_Start_Date"]
    Fill In Date Field                                field=${collected_start_date}                               day=${day}               month=${month}           year=${current_year}
    Click Element And Highlight                       //input[@id="yoda_Collected_End_Date"]
    Fill In Date Field                                field=${collected_end_date}        day=${day}               month=${month}           year=${next_year}
    # Location
    Put into view and input text                      //input[@id="yoda_GeoLocation_0_Description_Spatial"]       Utrecht
    # Period covered
    Click Element And Highlight                       //input[@id="yoda_GeoLocation_0_Description_Temporal_Start_Date"]
    Fill In Date Field                                field=${covered_period_start_date_EPOS}                     day=${day}               month=${month}           year=${current_year}
    Put into view and click                           //input[@id="yoda_GeoLocation_0_Description_Temporal_End_Date"]
    Fill In Date Field                                field=${covered_period_end_date_EPOS}                       day=${day}               month=${month}           year=${next_year}
    # Keywords
    Click Element And Highlight                       //div[@class="ant-select-selector"]
    Click Element And Highlight                       //span[contains(text(), "Material")]/../../span/span/*
    Click Element And Highlight                       //span[contains(text(), "meteorite")]
    Element Should Be Visible                         //span[@class="ant-select-selection-item"]/span[contains(text(), "Material")]
    Element Should Be Visible                         //span[@class="ant-select-selection-item"]/span[contains(text(), "meteorite")]
    # Relation type
    Put into view and click                           //input[@id="react-select-5-input"]
    Click Element And Highlight                       //input[@id="react-select-5-input"]
    Click Element And Highlight                       //div[contains(text(), "Continues: Continues this current datapackage")]
    # Title of the related resource
    Input Text And Highlight                          //input[@id="yoda_Related_Resource_0_Title"]                SUPER TEST
    # Persistent identifier
    Click Element And Highlight                       //input[@id="react-select-6-input"]
    Click Element And Highlight                       //div[contains(text(), "DOI")]
    Input Text And Highlight                          //input[@id="yoda_Related_Resource_0_Persistent_Identifier_Identifier"]
    ...                                               10.00012/UU01-GHXCW0
    # Funding reference
    Input Text And Highlight                          //input[@id="yoda_Funding_Reference_0_Funder_Reference"]    Test funding reference
    # Funder
    Input Text And Highlight                          //input[@id="yoda_Funding_Reference_0_Funder_Name"]         Yoda Inc.
    # Grant number
    Put into view and input text                      //input[@id="yoda_Funding_Reference_0_Award_Number"]        NSF 1234567
    # Embargo end date
    Click Element And Highlight                       ${embargo_end_date}
    Fill In Date Field                                field=${embargo_end_date}          day=${day}               month=${month}           year=${next_year}
    # Data type
    Put into view and click                           //input[@id="react-select-7-input"]
    Click Element And Highlight                       //div[@id="react-select-7-option-0"]  # Datapackage
    # Data classification
    Click Element And Highlight                       //input[@id="react-select-8-input"]
    Click Element And Highlight                       //div[contains(text(), "Public")]
    # Creator - Given Name
    Put into view and input text                      //input[@id="yoda_Creator_0_Name_Given_Name"]              test 
    # Creator - Family Name
    Input Text And Highlight                          //input[@id="yoda_Creator_0_Name_Family_Name"]             creator
    # Creator - Affiliation name
    Put into view and click                           //input[@id="react-select-9-input"]
    Click Element And Highlight                       //div[contains(text(), "Alfa College")]
    # Creator - Affiliation identifier
    Input Text And Highlight                          //small[contains(text(), "affiliation of the creator")]/../..//*/input[@class="form-control"]
    ...                                               https://ror.org/030ms0k96
    # Creator - Person identifier - Type
    Put into view and click                           //input[@id="react-select-10-input"]
    Click Element And Highlight                       //div[contains(text(), "DAI")]
    Sleep                                             1s
    # Creator - Person identifier - Identifier
    Input Text And Highlight                          //legend[text()="Creator"]/..//label[text()="Identifier"]/..//input
    ...                                               info:eu-repo/dai/nl/56253583500
    # Contributor - Given Name
    Put into view and input text                      //input[@id="yoda_Contributor_0_Name_Given_Name"]           test
    # Contributor - Family Name
    Input Text And Highlight                          //input[@id="yoda_Contributor_0_Name_Family_Name"]          contributer
    # Contributor - Contributor type
    Put into view and click                           //input[@id="react-select-11-input"]
    Click Element And Highlight                       //div[contains(text(), "ContactPerson")]
    # Contributor - Affiliation name
    Put into view and click                           //input[@id="react-select-12-input"]
    Click Element And Highlight                       //div[contains(text(), "Avans+")]
    # Contributor - Affiliation identifier
    Input Text And Highlight                          (//legend[text()="Contributor"]/..//label[text()="Affiliation identifier"]/..//input)[1]
    ...                                               https://ror.org/003meye08
    # Contributor - Person identifier - Type
    Put into view and click                           //input[@id="react-select-13-input"]
    Sleep                                             1s
    Scroll Element Into View                          //div[@id="react-select-13-option-1"][contains(text(), "DAI")]
    Click Element And Highlight                       //div[@id="react-select-13-option-1"][contains(text(), "DAI")]
    Sleep                                             1s
    # Contributor - Person identifier - Identifier
    Input Text And Highlight                          //legend[text()="Contributor"]/..//label[contains(text(), "Identifier")]/..//input
    ...                                               info:eu-repo/dai/nl/56253583501
    # Contact person - Given Name
    Input Text And Highlight                          //input[@id="yoda_Contact_0_Name_Given_Name"]               test
    # Contact person - Family Name
    Input Text And Highlight                          //input[@id="yoda_Contact_0_Name_Family_Name"]              contact
    # Contact person - Person identifier - Type
    Put into view and click                           //input[@id="react-select-15-input"]
    Sleep                                             1s
    Scroll Element Into View                          //legend[text()="Contact person"]/..//label[text()="Type"]/..//*[contains(text(), "DAI")]
    Click Element And Highlight                       //legend[text()="Contact person"]/..//label[text()="Type"]/..//*[contains(text(), "DAI")]
    # Contact person - Person identifier - Identifier
    Input Text And Highlight                          //legend[text()="Contact person"]/..//label[contains(text(), "Identifier")]/..//input
    ...                                               info:eu-repo/dai/nl/123456786
    # This part deals with this field and firefox
    Execute JavaScript                                document.evaluate('(//legend[text()="Contributor"]/..//label[text()="Identifier"]/..//input)[1]', document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value = "56253583400";
    Execute Javascript                                window.scrollTo(0, 0)  # scroll to top
    Put into view and click                           (//button[contains(text(), "Save")])
    # Green bar 100%
    Wait Until Element Is Visible And Highlight       //div[@title="Required for the vault: 33, currently filled required fields: 33"]
    Put into view and click                           (//button[contains(text(), "Save")])[1]
    Wait Until Element Is Visible And Highlight       //div[contains(text(), "Updated metadata")]
    Click Element And Highlight                       //a[@title="Close metadata form"]
