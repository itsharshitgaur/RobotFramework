*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://the-internet.herokuapp.com/login
${BROWSER}  chrome

*** Test Cases ***
Valid Login
    [Tags]    smoke    login
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=username    tomsmith
    Input Text    id=password    SuperSecretPassword!
    Click Button    xpath=//button[@type='submit']
    Page Should Contain    Secure Area
    Close Browser

Invalid Login
    [Tags]    regression    login
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=username    wronguser
    Input Text    id=password    wrongpass
    Click Button    xpath=//button[@type='submit']
    Page Should Contain    Your username is invalid!
    Close Browser