*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot


*** Test Cases ***

TC-API-03 Check The Account Type Field In API Response
    Get Customer Id
    Get all Accounts of Customer
    Verify Account Type Field