*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Login using ID locators
    Open Browser    https://www.saucedemo.com    chrome
    Input Text    id=user-name    standard_user
    Input Text    id=password     secret_sauce
    Click Button  id=login-button
    Page Should Contain    Products
    Close Browser

Login using CSS selector
    Open Browser    https://www.saucedemo.com    chrome
    Input Text    css=input[data-test="username"]    standard_user
    Input Text    css=input[data-test="password"]    secret_sauce
    Click Button  css=input[data-test="login-button"]
    Page Should Contain    Products
    Close Browser
