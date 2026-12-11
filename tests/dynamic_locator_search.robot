*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.wikipedia.org/
${BROWSER}    chrome
${SEARCH}     Robot Framework

*** Test Cases ***
Search Dynamic Suggestions
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Input Text    id=searchInput    ${SEARCH}

    Wait Until Element Is Visible    xpath=//div[contains(@class,"suggestions-dropdown")]//div    10s

    # Click the first suggestion
    Click Element    xpath=(//div[contains(@class,"suggestions-dropdown")]//div)[1]

    Sleep    3s
    Close Browser