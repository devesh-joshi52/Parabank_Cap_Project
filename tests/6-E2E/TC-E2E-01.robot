*** Settings ***
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/pages/OpenAccountPage.robot

Suite Setup    Login With Valid User
Suite Teardown    Close Browser Now

*** Test Cases ***

TC-E2E-01 Create Account From UI Check Type And Balance In API

    Open New Account    CHECKING

    Get Customer Id

    Verify Account Created From UI Exists In API