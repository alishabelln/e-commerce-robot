*** Keywords ***
Open Browser To Login Page
    Open Browser    https://www.saucedemo.com    chrome
    Maximize Browser Window

Login With Valid Credentials
    Input Text    ${USERNAME_FIELD}    standard_user
    Input Text    ${PASSWORD_FIELD}    secret_sauce
    Click Button    ${LOGIN_BUTTON}

Login With Invalid Credentials
    Input Text    ${USERNAME_FIELD}    invalid_user
    Input Text    ${PASSWORD_FIELD}    wrong_password
    Click Button    ${LOGIN_BUTTON}
