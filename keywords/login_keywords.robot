*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot


*** Keywords ***
Login With Credentials
    [Arguments]     ${username}     ${password}
    Input Text      id=user-name    ${username}
    Input Text      id=password     ${password}
    Click Button    id=login-button

Login Scenario 
    [Arguments]    ${username}    ${password}    ${expected_result}
    Login With Credentials    ${username}    ${password}

    Run Keyword If    '${expected_result}' == 'success'
    ...    SeleniumLibrary.Wait Until Element Is Visible    css=.inventory_list    10s

    Run Keyword If    '${expected_result}' == 'success'
    ...    Page Should Not Contain    Epic sadface

    Run Keyword If    '${expected_result}' == 'error'
    ...    Wait Until Page Contains    Epic sadface    5s

    # Close Browser (Only Login Scenario No Closing Browser)