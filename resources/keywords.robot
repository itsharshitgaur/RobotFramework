*** Settings ***
Library    SeleniumLibrary
Resource   variables.robot

*** Keywords ***

Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=username

Login To Application
    [Arguments]    ${user}    ${pass}
    Input Text     id=username    ${user}
    Input Text     id=password    ${pass}
    Click Button   xpath=//button[@type='submit']

Verify Successful Login
    Wait Until Page Contains    You logged into a secure area!

Logout From Application
    Wait Until Element Is Visible    xpath=//a[contains(text(),'Logout')]    10s
    Click Link    xpath=//a[contains(text(),'Logout')]

Close Browser Session
    Capture Page Screenshot
    Close Browser