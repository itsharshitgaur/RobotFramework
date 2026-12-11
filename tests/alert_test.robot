*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***

Handle Alert Test
    Open Browser    https://the-internet.herokuapp.com/javascript_alerts    chrome
    Maximize Browser Window
    Click Button    xpath=//button[text()='Click for JS Alert']
    Handle Alert    ACCEPT
    Capture Page Screenshot
    Close Browser