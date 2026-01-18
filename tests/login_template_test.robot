*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/login_keywords.robot
Test Template    Login Scenario  #name the test template

*** Test Cases ***
Valid User Login
    standard_user        secret_sauce        success

Locked Out User Login
    locked_out_user      secret_sauce        error

Wrong Password Login
    standard_user        wrong_password      error
