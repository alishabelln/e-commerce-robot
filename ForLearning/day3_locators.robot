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

Valid user can login
    Open Login Page
    Login As Standard User
    Verify Login Success
    Close Browser

Invalid user cannot login
    Open Login Page
    Login As Wrong User
    Verify Login Failed
    Close Browser

*** Keywords ***
Open Login Page
    Open Browser    https://www.saucedemo.com    chrome
    Maximize Browser Window

Login As Standard User
    Input Text    css=input[data-test="username"]    standard_user
    Input Text    css=input[data-test="password"]     secret_sauce
    Click Button  name=login-button

Login As Wrong User
    Input Text    css=input[data-test="username"]    wrong_user
    Input Text    css=input[data-test="password"]     secret_sauce
    Click Button  xpath=//form//input[@id='login-button']

Verify Login Success
    Page Should Contain    Products

Verify Login Failed
    Page Should Contain    Epic sadface