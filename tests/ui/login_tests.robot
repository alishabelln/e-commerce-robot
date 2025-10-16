*** Settings ***
Library    SeleniumLibrary
Resource   ../../resources/locators.robot
Resource   ../../resources/keywords/ui_keywords.robot
Suite Setup    Open Browser To Login Page
Suite Teardown    Close Browser

*** Test Cases ***
Valid User Can Login Successfully
    [Tags]    smoke
    Login With Valid Credentials
    Page Should Contain Element    ${LOGOUT_BUTTON}

Invalid User Sees Error Message
    [Tags]    negative
    Login With Invalid Credentials
    Page Should Contain Element    ${ERROR_MESSAGE}
