*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/pages/TransferFundPage.robot
Resource    ../../resources/keywords/common_keywords.robot

Suite Setup    Get Customer Id
Test Setup     Login With Valid User
Test Teardown  Close Browser Now

*** Test Cases ***

TC-API-05 Check Source Account is Debited After Transfer
    Ensure Two Accounts Exist
    Get Source Balance Before Transfer
    Transfer Funds Between Two Accounts
    Verify Source Account Debited    100