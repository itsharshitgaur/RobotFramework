*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://www.google.com
${BROWSER}    chrome

*** Test Cases ***
Handle Dynamic Dropdown
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    robot framework
    Wait Until Element Is Visible    xpath=//ul[@role="listbox"]    10s
    @{options}=    Get WebElements    xpath=//ul[@role="listbox"]//li
    FOR    ${option}    IN    @{options}
        ${text}=    Get Text    ${option}
        Log To Console    ${text}
    END
    Click Element    xpath=(//ul[@role="listbox"]//li)[1]

    Sleep    3s
    Close Browser