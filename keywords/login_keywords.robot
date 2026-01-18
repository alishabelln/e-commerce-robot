*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot


*** Keywords ***
Login With Valid Credentials
    Open Browser    ${URL}    ${BROWSER}
    Input Text      id=user-name    ${USERNAME}
    Input Text      id=password     ${PASSWORD}
    Click Button    id=login-button