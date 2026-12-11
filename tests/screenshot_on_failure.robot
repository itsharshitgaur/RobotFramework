*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Test Teardown     Capture Page Screenshot On Failure

*** Variables ***
${URL}      https://the-internet.herokuapp.com/login
${BROWSER}  chrome

*** Keywords ***
Capture Page Screenshot On Failure
    [Arguments]    ${test_status}=${TEST STATUS}    ${test_message}=${TEST MESSAGE}
    Run Keyword If    '${test_status}'=='FAIL'    Capture Page Screenshot

*** Test Cases ***
Login With Correct Credentials
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=username    tomsmith
    Input Text    id=password    SuperSecretPassword!
    Click Button    xpath=//button[@type='submit']
    Page Should Contain    Secure Area
    # This should pass, no screenshot

Login With Wrong Credentials
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=username    wronguser
    Input Text    id=password    wrongpass
    Click Button    xpath=//button[@type='submit']
    Page Should Contain    Secure Area
    # This will fail → screenshot will be captured