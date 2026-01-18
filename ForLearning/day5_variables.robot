*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://www.saucedemo.com/
${BROWSER}      chrome
${USERNAME}     standard_user
${PASSWORD}     secret_sauce

*** Test Cases ***
Login With Valid User
    Open Browser    ${URL}    ${BROWSER}
    Input Text      id=user-name    ${USERNAME}
    Input Text      id=password     ${PASSWORD}
    Click Button    id=login-button

    Wait Until Element Is Visible    css=.inventory_list    10 seconds
    Page Should Not Contain          Epic sadface
    Page Should Contain Element      css=.inventory_list

    Close Browser
