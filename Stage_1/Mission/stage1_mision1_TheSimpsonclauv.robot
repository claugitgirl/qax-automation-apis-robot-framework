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
    Log To Console    este es conteo: ${count}
    # Validar que un valor es entero en una linea
    Should Be True    isinstance(${count}, int)    msg=El valor ${count} NO es un entero.
    # Crear una variable y aplicarle la validacion.
    ${is_string} =    Evaluate    isinstance(${count}, str)
    ${is_int} =       Evaluate    isinstance(${count}, int)
    ${is_float} =     Evaluate    isinstance(${count}, float)
    ## Cada valor va devolver un boleano
    ##  aqui se valida ese valor de la variable.
    Should Be True    ${is_string}   msg=El valor ${count} NO es un String
    Should Be True    ${is_int}   msg=El valor ${count} NO es un entero.
    Should Be True    ${is_float}   msg=El valor ${count} NO es un flotante.
