*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Resource   ../resources/keywords.robot
Resource   ../resources/variables.robot

*** Variables ***
${CSV_FILE}    ../resources/users.csv

*** Test Cases ***

Login Data-Driven Test
    # Read CSV as text
    ${file_text}=    Get File    ${CSV_FILE}
    # Split text into list of lines
    @{lines}=        Split To Lines    ${file_text}
    # Skip header row (index 0)
    ${i}    Set Variable    value
    :FOR    ${i}    IN RANGE    1    ${len(@{lines})}
         ${row}=    Split String    ${lines[${i}]}    ,
         ${username}=    Set Variable    ${row[0]}
         ${password}=    Set Variable    ${row[1]}
         Go To    ${URL}
         Login To Application    ${username}    ${password}
         Capture Page Screenshot


*** Keywords ***
Split To Lines
    [Arguments]    ${arg1}
    # TODO: implement keyword "Split To Lines".
    Fail    Not Implemented


:FOR
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    # TODO: implement keyword ":FOR".
    Fail    Not Implemented


Split String
    [Arguments]    ${arg1}    ${arg2}
    # TODO: implement keyword "Split String".
    Fail    Not Implemented

