*** Settings ***
Library    SeleniumLibrary
Resource    ../../variables/locators.robot

*** Keywords ***

Open New Account
    [Arguments]    ${account_type}

    Click Link   Open New Account
    Select From List By Label    id=type    ${account_type}
    sleep    2s
    Click Button    xpath=//input[@value='Open New Account']
    Sleep    3s
    Wait Until Page Contains    Account Opened!
    Page Should Contain Element    id=newAccountId
    ${account_id}=    Get Text    id=newAccountId

    Set Suite Variable    ${UI_Account_ID}    ${account_id}

Get Generated Account Number
    ${account_no}=    Get Text    id=newAccountId
    Log To Console    Account Number = '${account_no}'
    Log To Console    ${account_no}
    RETURN    ${account_no}