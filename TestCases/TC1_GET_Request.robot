*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${base_url}    https://fakestoreapi.com


*** Test Cases ***
Get_productsInfo
    Create Session    mysession    ${base_url}
    ${response}=    GET On Session       mysession    /products
    log to console    ${response.status_code}
    #log to console    ${response.content}
    #log to console    ${response.headers}

    #VALIDATIONS
    ${status_code}=    Convert To String    ${response.status_code}
    Should Be Equal    ${status_code}    200

    ${body}=    Convert To String    ${response.content}
    Should Contain    ${body}    Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops

    ${ConnectionValue}=    get from dictionary     ${response.headers}    Connection
    Should Be Equal        ${ConnectionValue}    keep-alive
    Log To Console        ${ConnectionValue}

