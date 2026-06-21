*** Settings ***
Library    SeleniumLibrary
Resource    ../../variables/locators.robot

*** Keywords ***

Input Username
    [Arguments]    ${username}
    Input Text    ${login_username}    ${username}

Input Pwd

    [Arguments]    ${password}
    Input Text    ${login_password}    ${password}

Click Login Button
    Click Button    xpath=//input[@value='Log In']

Login To ParaBank
    [Arguments]    ${username}    ${password}
    Input Username    ${username}
    Input Pwd    ${password}
    Click Login Button

Verify Account Overview Page
    Wait Until Page Contains    Accounts Overview

Verify Login Error Message
    Page Should Contain Element    xpath=//*[contains(text(),'Error')]