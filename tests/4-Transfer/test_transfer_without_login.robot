*** Settings ***
Resource    ../../resources/keywords/common_keywords.robot
Resource    ../../resources/pages/TransferFundPage.robot

Suite Setup    Open Browser To ParaBank
Suite Teardown    Close Browser Now

*** Test Cases ***

TC-NEG-01 Access Transfer Funds Page Without Login
    Verify Transfer Page Requires Login