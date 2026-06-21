*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/pages/TransferFundPage.robot
Resource    ../../resources/keywords/common_keywords.robot

Suite Setup    Get Customer Id
Test Setup     Login With Valid User
Test Teardown  Close Browser Now

*** Test Cases ***

TC-API-06 Check Destination Account is Credited After Transfer
    Ensure Two Accounts Exist
    Get Destination Balance Before Transfer
    Transfer Funds Between Two Accounts
    Verify Destination Account Credited    100