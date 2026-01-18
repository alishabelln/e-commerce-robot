*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/login_keywords.robot

*** Test Cases ***
#Login With Valid User 
#    Login With Valid Credentials
#    Wait Until Element Is Visible    css=.inventory_list    10 seconds
#    Page Should Not Contain          Epic sadface
#    Page Should Contain Element      css=.inventory_list
#    Close Browser

Valid User Can Login #use one function send arguments
    Login With Credentials    standard_user    secret_sauce
    Wait Until Element Is Visible    css=.inventory_list    10 seconds
    Page Should Contain Element      css=.inventory_list
    Page Should Not Contain          Epic sadface
    Close Browser

Invalid User Cannot Login
    Login With Credentials    locked_out_user    secret_sauce
    Page Should Contain       Epic sadface
    Close Browser