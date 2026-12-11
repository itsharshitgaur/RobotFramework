*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}       https://demo.seleniumeasy.com/basic-checkbox-demo.html
${BROWSER}   chrome
${LABEL}     Option 2

*** Test Cases ***
Check Dynamic Checkbox
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Click checkbox by label dynamically
    Click Element    xpath=//label[text()="${LABEL}"]/input

    Sleep    2s
    Close Browser