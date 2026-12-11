*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://the-internet.herokuapp.com/login
${BROWSER}  chrome

*** Test Cases ***
Log Example Test
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Log    Navigated to Login Page
    Input Text    id=username    tomsmith
    Log    Entered Username
    Input Text    id=password    SuperSecretPassword!
    Log    Entered Password
    Click Button    xpath=//button[@type='submit']
    Log    Clicked Login Button

    Page Should Contain    Secure Area
    Log    Successfully logged in

    Close Browser
    Log    Browser closed