*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://the-internet.herokuapp.com/hovers

*** Test Cases ***

Hover And Scroll Test
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    # Scroll to element
    Scroll Element Into View    xpath=//div[@class='figure'][1]
    # Hover over first image
    Mouse Over    xpath=//div[@class='figure'][1]
    Capture Page Screenshot
    Close Browser