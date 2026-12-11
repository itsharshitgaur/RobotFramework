*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}       https://demo.seleniumeasy.com/table-sort-search-demo.html
${BROWSER}   chrome
${EMPLOYEE}  Gloria Little

*** Test Cases ***
Select Employee From Table
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Get the salary of a specific employee using dynamic locator
    ${salary}=    Get Text    xpath=//td[text()="${EMPLOYEE}"]/following-sibling::td[3]

    Log To Console    Salary of ${EMPLOYEE}: ${salary}

    Close Browser