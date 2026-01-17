*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Open website and verify text
    Open Browser    https://www.saucedemo.com    chrome
    Page Should Contain    Swag Labs
    Close Browser

Open Google and verify text
    Open Browser    https://google.com    chrome
    Page Should Contain    Google
    Close Browser