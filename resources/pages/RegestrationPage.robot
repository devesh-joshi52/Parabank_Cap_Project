*** Settings ***
Library     SeleniumLibrary
Resource    ../../variables/locators.robot

*** Keywords ***
Register With Valid Credentials
    [Documentation]    Test case to verify login with valid credentials
    Click Element       ${register_btn}

    Wait Until Element Is Visible    ${easy_sign_up}

    Click Element       ${reg_first_name}
    Input Text    ${reg_first_name}    Zoro
    Click Element    ${reg_last_name}
    Input Text    ${reg_last_name}    Roronowa
    Click Element    ${reg_address}
    Input Text    ${reg_address}    Grandline
    Click Element    ${reg_city}
    Input Text    ${reg_city}    Underworld
    Click Element    ${reg_state}
    Input Text    ${reg_state}    Elbaf
    Click Element    ${reg_zip_code}
    Input Text    ${reg_zip_code}    311001
    Click Element    ${reg_phone}
    Input Text    ${reg_phone}    8853678533
    Click Element    ${reg_ssn}
    Input Text    ${reg_ssn}    123456
    Click Element    ${reg_username}
    Input Text    ${reg_username}    Onepiece
    Click Element    ${reg_password}
    Input Text    ${reg_password}    laughtale
    Click Element    ${reg_confirm_password}
    Input Text    ${reg_confirm_password}   laughtale

    Click Button    ${reg_btn}
    Wait Until Element Is Visible    ${welcome_msg}
    
    ${logout_present}=    Run Keyword And Return Status
    ...    Page Should Contain Element
    ...    ${logout_btn}

    IF    ${logout_present}
        Click Element    ${logout_btn}
    END


Register with Mandatory Fields Empty
    [Documentation]    Test case to verify login with mandatory fields empty
    Click Element       ${register_btn}
    Wait Until Element Is Visible    ${easy_sign_up}
    Click Element    ${reg_first_name}
    Input Text    ${reg_first_name}    Zoro
    Click Element    ${reg_last_name}
    Input Text    ${reg_last_name}    Roronowa

    Click Button    ${reg_btn}
    Wait Until Element Is Visible    ${error_message}   5s

Regester with mismatcg password
    [Documentation]    Test case to verify login with mismatched password
    Click Element       ${register_btn}
    Wait Until Element Is Visible    ${easy_sign_up}
    Click Element    ${reg_first_name}
    Input Text    ${reg_first_name}    Zoro
    Click Element    ${reg_last_name}
    Input Text    ${reg_last_name}    Roronowa
    Click Element    ${reg_address}
    Input Text    ${reg_address}    Grandline
    Click Element    ${reg_city}
    Input Text    ${reg_city}    Underworld
    Click Element    ${reg_state}
    Input Text    ${reg_state}    Elbaf
    Click Element    ${reg_zip_code}
    Input Text    ${reg_zip_code}    311001
    Click Element    ${reg_phone}
    Input Text    ${reg_phone}    8853678533
    Click Element    ${reg_ssn}
    Input Text    ${reg_ssn}    123456
    Click Element    ${reg_username}
    Input Text    ${reg_username}   Onepiece
    Click Element     ${reg_password}
    Input Text    ${reg_password}    laughtale
    Click Element    ${reg_confirm_password}
    Input Text    ${reg_confirm_password}   wrongpassword


Register with Already Registered Username
    [Documentation]    Test case to verify login with already registered username
    Click Element       ${register_btn}

    Wait Until Element Is Visible    ${easy_sign_up}
    Click Element       ${reg_first_name}
    Input Text    ${reg_first_name}    Zoro
    Click Element    ${reg_last_name}
    Input Text    ${reg_last_name}    Roronowa
    Click Element    ${reg_address}
    Input Text    ${reg_address}    Grandline
    Click Element    ${reg_city}
    Input Text    ${reg_city}    Underworld
    Click Element    ${reg_state}
    Input Text    ${reg_state}    Elbaf
    Click Element    ${reg_zip_code}
    Input Text    ${reg_zip_code}    311001
    Click Element    ${reg_phone}
    Input Text    ${reg_phone}    8853678533
    Click Element    ${reg_ssn}
    Input Text    ${reg_ssn}    123456
    Click Element    ${reg_username}
    Input Text    ${reg_username}    Onepiece
    Click Element    ${reg_password}
    Input Text    ${reg_password}    laughtale
    Click Element    ${reg_confirm_password}
    Input Text    ${reg_confirm_password}   laughtale

    Click Element    ${reg_btn}
    Wait Until Page Contains    This username already exists.  2s

