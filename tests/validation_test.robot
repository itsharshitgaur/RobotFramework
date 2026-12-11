*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Validate Page Elements
    Open Browser    https://the-internet.herokuapp.com/login    chrome

    Page Should Contain Element    id=username
    Page Should Contain Element    id=password

    ${text}=    Get Text    xpath=//h2
    Log    Page Title: ${text}

    Close Browser