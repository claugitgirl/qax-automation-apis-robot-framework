*** Settings ***
Documentation   Falta doc
Library    RequestsLibrary
Library    Collections
Library    String

*** Variables ***
${BASE_URL}    https://thesimpsonsapi.com/api
${ENDPOINT_CHARACTERS}    /characters

*** Test Cases ***
TC01 Status 200 contrato base
    [Documentation]    falta doc
    ${response}=    GET    ${BASE_URL}${ENDPOINT_CHARACTERS}   expected_status=200
    ${obj}=    Set Variable    ${response.json()}
    ${count}=    Get From Dictionary    ${obj}    count
    Log To Console    este es ${count}
