*** Settings ***
Documentation       Yoda testautomation

Library             DateTime
# Resource            ../../../Common/Suite/suite.resource
Resource            ../../../Common/Web/browser.resource
Resource            ../Resources/_generic_yoda.resource
Resource            ../Resources/yoda_group.resource
Resource            ../Resources/yoda_login.resource
Resource            ../Resources/yoda_navigation.resource
Resource            ../Resources/yoda_user_actions.resource

Suite Setup         Run Suite Initialization
# Suite Teardown      suite.Teardown
Test Setup          TestSetup
Test Teardown       SeleniumLibrary.Close browser

Default Tags        yoda


*** Variables ***
${URL}                      about:blank
${BROWSER}                  Firefox
${admin_user_mail}          functionaladminpriv
${admin_user_id}            functionaladminpriv
${datamanager_mail}         datamanager
${datamanager_id}           datamanager
${researcher_mail}          researcher
${researcher_id}            researcher
${groupmanager_mail}        groupmanager
${groupmanager_id}          groupmanager
${test_main_category}       test-automation
${test_subcategory}         tqstestsubcat

*** Keywords ***
TestSetup
    # ${options}                              Get Browser Options
    # Create Webdriver                        ${BROWSER}                  options=${options}
    Create Webdriver                        ${BROWSER}                  
    SeleniumLibrary.Go To                   ${URL}
    maximize browser window

*** Test Cases ***
Publication Flow Regression Test
    [Documentation]    Precondition: The system has tqstestcat and tqstestsubcat. All users described in the variables above are present.
    ...    There must be one DATAMANAGER group present within the category structure.
    ...    Functional Admin Creates Groups, Adds Users And Roles. View rights are tested.
    ...    Researcher Uploads Data to research space And Submits Datapackage for Vault. Status in Research space is Submitted for Vault.
    ...    Data Manager Rejects Submission. Status in Research space is Rejected. Researcher Resubmits.
    ...    Data Manager Accepts Submission. Status in Research space is Accepted - Secured in Vault.
    ...    Status Datapackage in Vault space is Unpublished. Researcher Submits for publication.
    ...    Status Vault space is Submitted for publication.
    ...    Data Manager Approves Publication. Status in Vault space is Approved for publication And (after 60s) Published.
    ...    Datamanager Verifies System Metadata And Landing Page of package.
    ...    As a researcher, try to copy a Datapackage to a Locked Research Space.
    ...    Then Unlock the Research Space and copy Datapackage.
    ...    The First Research Space selected needs to have at least status accepted or else there is no vault
    [Tags]                                            yoda

    Functional Admin Creates Group, Adds Users And Roles
    ...                                               ${admin_user_mail}
    ...                                               ${admin_user_id}
    ...                                               ${test_main_category}
    ...                                               ${test_subcategory}
    ...                                               ${timestamp}
    ...                                               default-3
    ...                                               ${datamanager_mail}
    ...                                               ${researcher_mail}
    ...                                               ${groupmanager_mail}

    Group Manager Has Viewer Rights Only
    ...                                               ${groupmanager_mail}
    ...                                               ${groupmanager_id}
    ...                                               ${timestamp}

    Researcher Uploads Data To Package And Submits For The Vault
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}

    Data Manager Rejects Submission
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}

    Researcher Re-Submits Data Package For Acceptance To Vault
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}

    Data Manager Accepts Submission For The Vault
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}

    Researcher Submits For Publication
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}

    Data Manager Approves Publication And Edits Metadata
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}

    Researcher Copies Datapackage From Vault To Research Space
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}

    Data Manager Sorts And Clears Notifications
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}

    Researcher Sorts And Clears Notifications
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}

#    Clean Yoda
#    ...    ${admin_user_mail}
#    ...    ${admin_user_id}
#    ...    ${test_main_category}
#    ...    ${datamanager_mail}

Second Publication Flow Regression Test
    [Documentation]    Precondition: Same as Publication Flow Regression Test
    ...    Functional Admin Creates Groups, Adds Users And Roles. Researcher Uploads Data And Submits work for Vault.
    ...    Status Research group is Submitted for publication. Data Manager Accepts Submission. Status Research group is Accepted.
    ...    Status in Vault group is Unpublished. Researcher Submits for publication. Status Vault group is Submitted
    ...    for publication. Data Manager Approves Publication. Status is Approved for publication And Then Published.
    ...    Researcher opens Published Data Package. As Datamanager, check statistics. View Statistics As Researcher
    [Tags]                                            yoda

    Functional Admin Creates Simple Research Group
    ...                                               ${admin_user_mail}
    ...                                               ${admin_user_id}
    ...                                               ${test_main_category}
    ...                                               ${test_subcategory}
    ...                                               ${timestamp}secondversion
    ...                                               default-3
    ...                                               ${datamanager_mail}
    ...                                               ${researcher_mail}

    Researcher Uploads Data To Package And Submits For The Vault
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

    Data Manager Accepts Submission For The Vault
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}secondversion

    Researcher Submits For Publication
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

    Data Manager Approves Publication
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}secondversion

    Researcher Submits New Version Data Package For The Vault
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

    Data Manager Accepts Submission For The Vault
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}secondversion

    Researcher Submits For Publication
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

    Data Manager Approves Publication
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}secondversion

    Researcher Verifies New Version Of Data Package
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

    Data Manager Sorts And Clears Notifications
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}secondversion

    View Statistics As Datamanager
    ...                                               ${datamanager_mail}
    ...                                               ${datamanager_id}
    ...                                               ${timestamp}secondversion

    Researcher Sorts And Clears Notifications
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

    View Statistics As Researcher
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}secondversion

Metadata Form Default-3 Regression Test
    [Tags]                                            yoda

    Functional Admin Creates Simple Research Group
    ...                                               ${admin_user_mail}
    ...                                               ${admin_user_id}
    ...                                               ${test_main_category}
    ...                                               ${test_subcategory}
    ...                                               ${timestamp}default-3
    ...                                               default-3
    ...                                               ${datamanager_mail}
    ...                                               ${researcher_mail}

    Researcher Completes Default-3 Metadata Form
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}default-3

Metadata Form epos-msl-0 Regression Test
    [Tags]                                            yoda

    Functional Admin Creates Simple Research Group
    ...                                               ${admin_user_mail}
    ...                                               ${admin_user_id}
    ...                                               ${test_main_category}
    ...                                               ${test_subcategory}
    ...                                               ${timestamp}epos-msl-0
    ...                                               epos-msl-0
    ...                                               ${datamanager_mail}
    ...                                               ${researcher_mail}

    Researcher Completes epos-msl-0 Metadata Form
    ...                                               ${researcher_mail}
    ...                                               ${researcher_id}
    ...                                               ${timestamp}epos-msl-0

Check Banner, Theme And Terms And Conditions
    [Documentation]    As an administrator, check if you can edit banners, themes and terms and conditions.
    [Tags]                                            yoda

    Login Local Yoda                                        ${admin_user_mail}                 ${admin_user_id}
    Go to admin menu
    Create and verify Banner
    Select theme                                      vu
    Check theme color of button                       /#007ecc
    Select theme                                      uu
    Check theme color of button                       /#ffcd00
    Verify Publication Terms
    Logout Yoda

Check If Researcher Has No Admin Rights
    [Documentation]    Check if a researcher had no admin rights
    [Tags]                                            yoda

    Login Local Yoda                                        ${researcher_mail}                 ${researcher_id}
    Verify Admin Menu Is Not Visible
    Logout Yoda

Functional Admin Creates And Deletes Research Group
    [Documentation]    As a group manager, create and delete a research group.
    [Tags]                                            yoda

    ${timestamp}                                      DateTime.Get Current Date          result_format=%Y%m%d%H%M%S
    Login Local Yoda                                        ${admin_user_mail}                 ${admin_user_id}
    Go to group manager menu
    Create Group                                      research-                          ${test_main_category}    ${test_subcategory}      ${timestamp}             default-3
    Add User To Group                                 researcher                         ${researcher_mail}       research-tqs${timestamp}
    Remove Group                                      research-tqs${timestamp}
    Logout Yoda

Check GoCommands
    [Documentation]    As a researcher, navigate to data transfer page and evaluate GoCommands parameters.
    [Tags]                                            yoda

    Login Local Yoda                                        ${researcher_mail}                 ${researcher_id}
    Go to Data Transfer
    Check GoCommands Data
    Download And Check YAML File
