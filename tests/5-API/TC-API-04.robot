*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot


*** Test Cases ***

TC-API-04 Check Balance is a Number and Not Negative
    Get Customer Id
    Get all Accounts of Customer
    Verify Account Balance Is Valid