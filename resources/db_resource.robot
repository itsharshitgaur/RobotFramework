*** Settings ***
Library    DatabaseLibrary

*** Variables ***
${DB_NAME}    ../testdb.sqlite

*** Keywords ***
Connect To Test Database
Connect To Database Using Custom Params    sqlite3    database=${DB_NAME}

Disconnect From Test Database
Disconnect From Database