*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}       https://the-internet.herokuapp.com/windows
${BROWSER}   chrome

*** Test Cases ***
Window Switch Example
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Click Link    Click Here
    Sleep    2s
    Switch Window    NEW
    Log To Console    Switched To New Window
    Sleep    3s
    Close Window
    Switch Window    MAIN
    Sleep    2s
    Close Browser