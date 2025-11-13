*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Variables ***
${base_url}    https://fakestoreapi.com


*** Test Cases ***
Create a book request
    Create Session    mysession    ${base_url}
    ${body}=    Create Dictionary    title=Lord of the rings   price=101   description=fantasy   category=books   image=http://tolken.com
    #${header}=    Create Dictionary    Content-Type=application/json   Connection=keep-alive   Accept=*/*   Accept-Encoding=gzip, deflate, br   User-Agent=PostmanRuntime/7.44.1   Host=<calculated when request is sent>   Content-Lengh=<calculated when request is sent>   Postman-Token=<calculated when request is sent>   Cache-Control=no-cache
    ${response}=    POST On Session    mysession    /products    data=${body}    #headers=${header}
    Log To Console    ${response.status_code}
    Log To Console    ${response.content}
    #VALIDATIONS
    ${status_code}=    Convert To String    ${response.status_code}
    Should Be Equal    ${status_code}    200
    ${res_body}=    Convert To String    ${response.content}
    Should Contain    ${res_body}    21

