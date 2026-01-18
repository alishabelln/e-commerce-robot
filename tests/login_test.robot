*** Settings ***
Library    SeleniumLibrary
Resource   ../keywords/login_keywords.robot

*** Test Cases ***
Login With Valid User
    Login With Valid Credentials
    Wait Until Element Is Visible    css=.inventory_list    10 seconds
    Page Should Not Contain          Epic sadface
    Page Should Contain Element      css=.inventory_list

    Close Browser