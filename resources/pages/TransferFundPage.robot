*** Settings ***
Library     SeleniumLibrary
Resource    ../../variables/locators.robot
Resource    ../pages/RegestrationPage.robot
Resource    ../pages/OpenAccountPage.robot


*** Keywords ***
Transfer Funds Between Two Accounts

    Click Element    ${transfer_funds_link}

    Wait Until Page Contains Element
    ...    ${amount_field}
    ...    5s

    Input Text    ${amount_field}    100
    Sleep    2s
    Select From List By Index
    ...    ${from_account}
    ...    0
    Sleep    2s
    Select From List By Index
    ...    ${to_account}
    ...    1

    Click Element    ${transfer_btn}

    Wait Until Page Contains Element
    ...    ${transfer_complete_message}
    ...    5s
#    [Documentation]    This keyword transfers funds between two accounts.
##    Register With Valid Credentials
#    Open New Account    SAVINGS
#    Click Element    ${transfer_funds_link}
#    Wait Until Page Contains Element    ${amount_field}  2s
#    Input Text    ${amount_field}    100
#    Click Element    ${from_account}
#    Sleep    5s
#    Select From List By Index    ${from_account}    0
#    Click Element    ${to_account}
#    Sleep    5s
#    Select From List By Index    ${to_account}    1
#    Click Element    ${transfer_btn}
#    Wait Until Page Contains Element    ${transfer_complete_message}  5s


Verify Transfer Confirmation Details
    Page Should Contain    Transfer Complete!
#    Page Should Contain    100


Verify Transfer Page Requires Login
    Page Should Contain    Customer Login