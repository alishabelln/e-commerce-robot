*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/login_keywords.robot
Resource   ../keywords/browser_keywords.robot
Test Template    Login Scenario  #name the test template
Test Setup       Open Browser To Login Page
Test Teardown    Close Browser Session

*** Test Cases ***
Valid User Login
    standard_user        secret_sauce        success

Locked Out User Login
    locked_out_user      secret_sauce        error

Wrong Password Login
    standard_user        wrong_password      error
