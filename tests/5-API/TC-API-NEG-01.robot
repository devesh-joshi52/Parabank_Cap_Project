*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot

*** Test Cases ***

TC-API-08 GET Accounts Wrong Customer ID Returns Error
    Verify Invalid Customer ID Returns Error