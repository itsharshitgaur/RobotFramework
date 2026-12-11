*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/keywords.robot
Resource    ../resources/variables.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session

*** Test Cases ***

Valid Login Test
    Go To    ${URL}
    Login To Application    ${USERNAME}    ${PASSWORD}
    Verify Successful Login
    Logout From Application

Invalid Login Test
    Go To    ${URL}
    Login To Application    wronguser    wrongpass
    Wait Until Page Contains    Your username is invalid!

Loop Example Test
    FOR    ${i}    IN RANGE    3
        Log    Running loop iteration ${i}
    END

Conditional Example Test
    ${status}=    Set Variable    PASS
    IF    '${status}' == 'PASS'
        Log    Test Passed
    ELSE
        Log    Test Failed
    END