*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/pages/TransferFundPage.robot

Suite Setup    Get Customer Id

*** Test Cases ***

TC-E2E-02 Many Transfers In A Row API Balances Stay Correct
    Ensure Two Accounts Exist

    Get All Balances Before Transfers

    Login With Valid User

    Transfer Funds    100    0    1
    Transfer Funds    50     1    2

    Close Browser Now

    Get All Balances After Transfers

    Verify Multiple Transfer Balances