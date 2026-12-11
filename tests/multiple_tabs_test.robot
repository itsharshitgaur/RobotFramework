*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL1}    https://the-internet.herokuapp.com/windows
${URL2}    https://example.com

*** Test Cases ***

Multiple Tabs Test
    Open Browser    ${URL1}    chrome
    Maximize Browser Window
    Click Link    link=Click Here
    ${windows}=    Get Window Handles
    Switch Window    ${windows}[1]
    Go To    ${URL2}
    Log    Switched to second tab and navigated to example.com
    Capture Page Screenshot
    Close All Browsers