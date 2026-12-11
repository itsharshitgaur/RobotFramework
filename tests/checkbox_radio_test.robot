*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://the-internet.herokuapp.com/checkboxes

*** Test Cases ***

Checkbox Test
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    # Check first checkbox if not already checked
    ${status1}=    Get Element Attribute    xpath=//form/input[1]    checked
    Run Keyword Unless    '${status1}'=='true'    Click Element    xpath=//form/input[1]
    # Uncheck second checkbox if checked
    ${status2}=    Get Element Attribute    xpath=//form/input[2]    checked
    Run Keyword If    '${status2}'=='true'    Click Element    xpath=//form/input[2]
    Capture Page Screenshot
    Close Browser