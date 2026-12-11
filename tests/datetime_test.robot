*** Settings ***
Library    DateTime

*** Test Cases ***
Get Current Date
    ${date}=    Get Current Date
    Log    Current Date: ${date}

Formatted Date
    ${date}=    Get Current Date    result_format=%d-%m-%Y
    Log    ${date}

Generate Timestamp
    ${timestamp}=    Get Current Date    result_format=%Y%m%d%H%M%S
    Log    ${timestamp}