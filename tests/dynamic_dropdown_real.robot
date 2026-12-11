*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}      https://demo.seleniumeasy.com/jquery-dropdown-search-demo.html
${BROWSER}  chrome
${COUNTRY}  India

*** Test Cases ***
Select Country From Dynamic Dropdown
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    # Type country in search box
    Input Text    xpath=//span[@aria-labelledby="select2-country-container"]/following-sibling::span/input    ${COUNTRY}

    # Wait for dropdown option to appear
    Wait Until Element Is Visible    xpath=//li[text()="${COUNTRY}"]    10s

    # Click the option
    Click Element    xpath=//li[text()="${COUNTRY}"]

    Sleep    2s
    Close Browser