*** Settings ***
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/pages/TransferFundPage.robot
Resource    ../../resources/pages/RegestrationPage.robot
Resource    ../../resources/pages/OpenAccountPage.robot

Suite Setup      Login With Valid User
Suite Teardown   Close Browser Now


*** Test Cases ***
TC-TF-UI-01
    Transfer Funds Between Two Accounts

TC-TF-UI-02 Verify Transfer Confirmation Details
    Transfer Funds Between Two Accounts
