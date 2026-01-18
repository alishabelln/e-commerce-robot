*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Login with proper waits and assertions
    Open Browser    https://www.saucedemo.com    chrome
    Set Selenium Implicit Wait    5 seconds

    Input Text    id=user-name    standard_user
    Input Text    id=password     secret_sauce
    Click Button  id=login-button

    #Wait Until Page Contains     Products    10 seconds
    Wait Until Element Is Visible   css=.inventory_list     10 seconds
    Page Should Contain          Products #have line15 no line16 or have 16 no line15
    Page Should Not Contain    Epic sadface #ensure no login error message
    Page Should Contain Element  css=.inventory_list
    Close Browser