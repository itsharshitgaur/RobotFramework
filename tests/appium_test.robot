*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}    http://localhost:4723/wd/hub
${PLATFORM}      Android
${DEVICE_NAME}   emulator-5554
${APP_PACKAGE}   com.android.calculator2
${APP_ACTIVITY}  com.android.calculator2.Calculator

*** Test Cases ***
Open And Close App
    [Documentation]    Open the Calculator app and close it
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM}    deviceName=${DEVICE_NAME}    appPackage=${APP_PACKAGE}    appActivity=${APP_ACTIVITY}
    Sleep    2 seconds
    Close Application

Perform Addition
    [Documentation]    Perform a simple addition 2 + 3
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM}    deviceName=${DEVICE_NAME}    appPackage=${APP_PACKAGE}    appActivity=${APP_ACTIVITY}
    Click Element    accessibility_id=2
    Click Element    accessibility_id=+
    Click Element    accessibility_id=3
    Click Element    accessibility_id==
    Sleep    2 seconds
    Close Application

Take Screenshot
    [Documentation]    Capture screenshot of Calculator app
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM}    deviceName=${DEVICE_NAME}    appPackage=${APP_PACKAGE}    appActivity=${APP_ACTIVITY}
    Capture Page Screenshot
    Close Application