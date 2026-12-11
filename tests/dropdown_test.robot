*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***

Dropdown Example Test
    Open Browser    https://the-internet.herokuapp.com/dropdown    chrome
    Maximize Browser Window
    Select From List By Label    id=dropdown    Option 1
    Sleep    2
    Select From List By Label    id=dropdown    Option 2
    Capture Page Screenshot
    Close Browser