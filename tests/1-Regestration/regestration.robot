*** Settings ***
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/pages/LoginPage.robot
Resource    ../../resources/pages/RegestrationPage.robot

Suite Setup       Open Browser To ParaBank
Suite Teardown   Close Browser Now

*** Test Cases ***
TC-REG-UI-01 Regestration With Valid Credentials
    Register With Valid Credentials

TC-REG-UI-02
    Register with Mandatory Fields Empty

TC-REG-UI-03
    Regester with mismatcg password

TC-REG-UI-04
    Register with Already Registered Username