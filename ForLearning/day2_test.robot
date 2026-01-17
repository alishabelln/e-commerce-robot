*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Valid user can login
    Open Login Page
    Login As Standard User
    Verify Login Success
    Close Browser

#Invalid user cannot login
#    Open Login Page
#    Input Text    id=user-name    wrong_user
#    Input Text    id=password     wrong_pass
#    Click Button  id=login-button
#    Page Should Contain    Epic sadface
#    Close Browser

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
    Input Text    id=user-name    standard_user
    Input Text    id=password     secret_sauce
    Click Button  id=login-button

Login As Wrong User
    Input Text    id=user-name    wrong_user
    Input Text    id=password     secret_sauce
    Click Button  id=login-button

Verify Login Success
    Page Should Contain    Products

Verify Login Failed
    Page Should Contain    Epic sadface