*** Settings ***
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/pages/LoginPage.robot
Resource    ../../resources/pages/RegestrationPage.robot

Suite Setup       Open Browser To ParaBank
Suite Teardown   Close Browser Now

*** Test Cases ***
TC-LOG-UI-01 Login With Valid Credentials
    Login To ParaBank    ${USERNAME}    ${PASSWORD}
    Verify Account Overview Page
    click element    ${logout_btn}

TC-LOG-NEG-01 Login With Invalid Password
    Input Username    ${USERNAME}
    Input Pwd    invalid123
    Click Login Button
    Verify Login Error Message

TC-LOG-NEG-02 Login With Empty Username
    Input Pwd    ${PASSWORD}
    Click Login Button
    Verify Login Error Message

TC-LOG-NEG-03 Login With Empty Password
    Input Username    ${USERNAME}
    Click Login Button
    Verify Login Error Message