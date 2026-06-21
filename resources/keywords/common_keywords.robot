*** Settings ***
Library    SeleniumLibrary

Resource    ../../variables/global_variables.robot
Resource    ../pages/RegestrationPage.robot
Resource    ../pages/LoginPage.robot

*** Keywords ***

Open Browser To ParaBank
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    10s

Close Browser Now
    Close All Browsers

Login With Valid User
    Open Browser To ParaBank

    Input Text    ${login_username}    ${USERNAME}
    Input Text    ${login_password}    ${PASSWORD}
    Click Element    ${login_btn}

    ${logged_in}=    Run Keyword And Return Status
    ...    Wait Until Page Contains    Accounts Overview    5s

    IF    ${logged_in}
        Log To Console    Login Successful
    ELSE
        Log To Console    User not found. Registering again...

        Go To    https://parabank.parasoft.com/parabank/register.htm

        Register With Valid Credentials

        Wait Until Page Contains    Welcome

        Go To    https://parabank.parasoft.com/parabank/overview.htm

        Wait Until Page Contains    Accounts Overview
    END

Regestration
    Register With Valid Credentials

Ensure User Logged In
    Login To ParaBank   ${username}    ${password}