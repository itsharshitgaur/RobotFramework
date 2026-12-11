*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://crossbrowsertesting.github.io/drag-and-drop.html

*** Test Cases ***

Drag And Drop Test
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Drag And Drop    id=draggable    id=droppable
    Capture Page Screenshot
    Close Browser