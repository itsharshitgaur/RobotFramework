*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${UPLOAD_URL}    https://the-internet.herokuapp.com/upload
${FILE_PATH}     "C:\Users\harsgaur\OneDrive - Capgemini\Documents\SampleTest.txt"  # Change to a valid file path on your system

*** Test Cases ***

File Upload Test
    Open Browser    ${UPLOAD_URL}    chrome
    Maximize Browser Window
    Choose File     id=file-upload    ${FILE_PATH}
    Click Button    id=file-submit
    Wait Until Page Contains    File Uploaded!
    Capture Page Screenshot
    Close Browser