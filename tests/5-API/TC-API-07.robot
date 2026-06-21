*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/pages/TransferFundPage.robot

Suite Setup    Get Customer Id

*** Test Cases ***

TC-API-07 Transfer Debit Equals Credit No Money Lost
    Ensure Two Accounts Exist

    Get Source Balance Before Transfer
    Get Destination Balance Before Transfer

    Login With Valid User
    Transfer Funds Between Two Accounts
    Close Browser Now

    Get Source Balance After Transfer
    Get Destination Balance After Transfer

    Verify No Money Lost During Transfer    100