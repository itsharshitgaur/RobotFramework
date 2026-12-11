*** Settings ***
Resource    ../resources/db_resource.robot

*** Test Cases ***
Verify Database Connection
Connect To Test Database
Disconnect From Test Database

Check Total Users
Connect To Test Database
${result}=    Query    SELECT COUNT(*) FROM users
Log    ${result}
Disconnect From Test Database

Fetch Specific User
Connect To Test Database
${result}=    Query    SELECT * FROM users WHERE name='Sara'
Log    ${result}
Disconnect From Test Database

Insert New User
Connect To Test Database
Execute Sql String    INSERT INTO users(name,age) VALUES('Alex',22)
${result}=    Query    SELECT * FROM users
Log    ${result}
Disconnect From Test Database