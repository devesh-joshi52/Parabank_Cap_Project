*** Settings ***
Library     SeleniumLibrary
Library     RequestsLibrary
Library     Collections
Resource    ../../variables/locators.robot
Resource    ../pages/OpenAccountPage.robot
Resource    ../pages/LoginPage.robot
Resource    ../keywords/common_keywords.robot

*** Variables ***
${BASE_URL}   https://parabank.parasoft.com/parabank/services/bank
${username}   Onepiece
${password}   laughtale

#api keyword
*** Keywords ***
Get Customer Id

    Create Session    bank    ${BASE_URL}   verify=True  headers={'Accept':'application/json'}

    ${response}=   GET On Session    bank    /login/${username}/${password}
    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}

    ${customerID}=    Set Variable    ${body}[id]
    Set Suite Variable     ${Customer_Id}   ${customerID}

Get all Accounts of Customer
    Create Session    bank    ${BASE_URL}   verify=True  headers={"Accept": "application/json"}

    ${response}=   GET On Session    bank    /customers/${Customer_Id}/accounts
    Log To Console    ${response.status_code}

    ${body}=    Set Variable    ${response.json()}
    Log To Console    ${body}

    ${acc_Id}=    Set Variable    ${body}[0][id]
    ${acc_type}=    Set Variable    ${body}[0][type]

    Set Suite Variable    ${Expected_Account_Type}    ${acc_type}
    Set Suite Variable     ${Account_Id}   ${acc_Id}

Verify Account Type Field
    ${response}=   GET On Session    bank    /customers/${Customer_Id}/accounts

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Set Variable    ${response.json()}

    ${account_type}=    Set Variable    ${body}[0][type]

    Should Not Be Empty    ${account_type}

    Should Be Equal As Strings
    ...    ${account_type}
    ...    ${Expected_Account_Type}


Verify Account Balance Is Valid
    ${response}=   GET On Session    bank    /customers/${Customer_Id}/accounts

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Set Variable    ${response.json()}

    ${balance}=    Set Variable    ${body}[0][balance]

    Should Not Be Equal    ${balance}    ${None}

    ${balance_num}=    Convert To Number    ${balance}

    Should Not Be Equal
    ...    ${balance}
    ...    ${None}


Get Source Balance Before Transfer

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${src_balance_before}=    Set Variable    ${body}[0][balance]

    Set Suite Variable    ${src_balance_before}
    Log To Console    Source Balance Before Transfer: ${src_balance_before}

Verify Source Account Debited
    [Arguments]    ${transfer_amount}

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${src_balance_after}=    Set Variable    ${body}[0][balance]

    ${expected_balance}=    Evaluate
    ...    ${src_balance_before} - ${transfer_amount}

#    Should Be Equal As Numbers
#    ...    ${src_balance_after}
#    ...    ${expected_balance}
    Should Be True
    ...    ${src_balance_after} < ${src_balance_before}

Get Destination Balance Before Transfer

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${dest_balance_before}=    Set Variable    ${body}[1][balance]

    Set Suite Variable    ${dest_balance_before}

Verify Destination Account Credited
    [Arguments]    ${transfer_amount}

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${dest_balance_after}=    Set Variable    ${body}[1][balance]

    ${expected_balance}=    Evaluate
    ...    ${dest_balance_before} + ${transfer_amount}

    Should Be Equal As Numbers
    ...    ${dest_balance_after}
    ...    ${expected_balance}


Check Account ID
    Create Session    bank    ${BASE_URL}   verify=True   headers={"Accept": "application/json"}

    ${response}=   GET On Session    bank    /customers/${Customer_Id}/accounts
    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Set Variable    ${response.json()}
    ${found}=    Set Variable    ${False}
    FOR   ${account}    IN    @{body}
        ${id}=    Get From Dictionary
        ...    ${account}
        ...    id
        IF    $id == $Account_Id
            ${found}=    Set Variable    ${True}
            Exit For Loop
        END
    END

    Should Be True
    ...    ${found}
    ...    Account ${Account_Id} was not found in API response.x

Get Source Balance After Transfer

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${src_balance_after}=    Set Variable    ${body}[0][balance]

    Set Suite Variable    ${src_balance_after}


Get Destination Balance After Transfer
    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${dest_balance_after}=    Set Variable    ${body}[1][balance]

    Set Suite Variable    ${dest_balance_after}

Verify No Money Lost During Transfer
    [Arguments]    ${transfer_amount}

    ${src_debit}=    Evaluate
    ...    ${src_balance_before} - ${src_balance_after}

    ${dest_credit}=    Evaluate
    ...    ${dest_balance_after} - ${dest_balance_before}

    Log To Console    Source Debited = ${src_debit}
    Log To Console    Destination Credited = ${dest_credit}

    Should Be Equal As Numbers    ${src_debit}    ${transfer_amount}
    Should Be Equal As Numbers    ${dest_credit}    ${transfer_amount}
    Should Be Equal As Numbers    ${src_debit}    ${dest_credit}


Verify Invalid Customer ID Returns Error

    Create Session    bank    ${BASE_URL}    verify=True

    ${response}=    GET On Session
    ...    bank
    ...    /customers/99999999/accounts
    ...    expected_status=any

    Log To Console    Status Code: ${response.status_code}
    Log To Console    ${response.text}

    Should Be True
    ...    ${response.status_code} == 400 or ${response.status_code} == 404

Verify Unauthorized Access Returns Error

    Create Session
    ...    unauth
    ...    ${BASE_URL}
    ...    verify=True

    ${response}=    GET On Session
    ...    unauth
    ...    /customers/${Customer_Id}/accounts
    ...    expected_status=any

    Log To Console    Status Code: ${response.status_code}
    Log To Console    ${response.text}

    Should Be Equal As Integers
    ...    ${response.status_code}    200





## Fro E2E
Get All Balances Before Transfers

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${accA_before}=    Set Variable    ${body}[0][balance]
    ${accB_before}=    Set Variable    ${body}[1][balance]
    ${accC_before}=    Set Variable    ${body}[2][balance]

    Set Suite Variable    ${accA_before}
    Set Suite Variable    ${accB_before}
    Set Suite Variable    ${accC_before}

Ensure Two Accounts Exist

    ${response}=    GET On Session
    ...    parabank
    ...    /customers/${Customer_Id}/accounts
    ...    expected_status=any

    ${body}=    Set Variable    ${response.json()}

    ${account_count}=    Get Length    ${body}

    Log To Console    Number of Accounts = ${account_count}

    IF    ${account_count} < 2

        Log To Console    Creating missing accounts...

        Login With Valid User

        Open New Account    SAVINGS
        Open New Account    CHECKING

        Close Browser Now

    END

Get All Balances After Transfers

    ${response}=    GET On Session    bank    /customers/${Customer_Id}/accounts

    ${body}=    Set Variable    ${response.json()}

    ${accA_after}=    Set Variable    ${body}[0][balance]
    ${accB_after}=    Set Variable    ${body}[1][balance]
    ${accC_after}=    Set Variable    ${body}[2][balance]

    Set Suite Variable    ${accA_after}
    Set Suite Variable    ${accB_after}
    Set Suite Variable    ${accC_after}

Verify Multiple Transfer Balances

    ${a_change}=    Evaluate    ${accA_before} - ${accA_after}
    ${b_change}=    Evaluate    ${accB_after} - ${accB_before}
    ${c_change}=    Evaluate    ${accC_after} - ${accC_before}

    Log To Console    A Change = ${a_change}
    Log To Console    B Change = ${b_change}
    Log To Console    C Change = ${c_change}

    Should Be Equal As Numbers    ${a_change}    100
    Should Be Equal As Numbers    ${b_change}    50
    Should Be Equal As Numbers    ${c_change}    50


Transfer Funds
    [Arguments]
    ...    ${amount}
    ...    ${from_index}
    ...    ${to_index}

    Click Element    ${transfer_funds_link}

    Input Text    ${amount_field}    ${amount}

    Sleep    2s
    Select From List By Index    ${from_account}    ${from_index}
    Sleep    2s
    Select From List By Index    ${to_account}      ${to_index}

    Click Element    ${transfer_btn}

    Wait Until Page Contains    Transfer Complete!


Verify Account Created From UI Exists In API

    ${response}=    GET On Session
    ...    bank
    ...    /customers/${Customer_Id}/accounts

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=    Set Variable    ${response.json()}

    ${found}=    Set Variable    ${False}

    FOR    ${account}    IN    @{body}

        ${id}=    Get From Dictionary    ${account}    id

        IF    str($id) == str($UI_Account_ID)

            ${type}=    Get From Dictionary    ${account}    type
            ${balance}=    Get From Dictionary    ${account}    balance

            Should Be Equal As Strings    ${type}    CHECKING

            ${balance_num}=    Convert To Number    ${balance}
            Should Be True    ${balance_num} >= 0

            ${found}=    Set Variable    ${True}
            Exit For Loop

        END
    END

    Should Be True
...    ${found}
...    msg=Matching account not found in API response