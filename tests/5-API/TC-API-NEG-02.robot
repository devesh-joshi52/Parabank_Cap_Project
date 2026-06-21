*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot

#Suite Setup    Get Customer Id

*** Test Cases ***

TC-API-NEG-02 GET Accounts Access Without Auth Returns 401 Or 403
    Get Customer Id
    Verify Unauthorized Access Returns Error