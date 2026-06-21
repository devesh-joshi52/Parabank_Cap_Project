*** Settings ***
Library    SeleniumLibrary
Resource    ../../resources/pages/LoginPage.robot
Resource    ../../resources/pages/OpenAccountPage.robot
Resource    ../../resources/keywords/common_keywords.robot

Suite Setup    Login With Valid User
Suite Teardown   Close Browser Now

*** Test Cases ***

TC-AC-UI-01 Open New Savings Account
    Open New Account    SAVINGS

TC-AC-UI-02 Open New Checking Account
    Open New Account    CHECKING

TC-AC-UI-03 Verify Account Number Generation
    Open New Account    SAVINGS
    Get Generated Account Number