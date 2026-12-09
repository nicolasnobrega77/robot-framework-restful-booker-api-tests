*** Settings ***
Resource    ../resources/api_keywords.robot

*** Test Cases ***
Health Check Deve Estar Disponivel
    [Tags]    smoke    api
    ${response}=    GET    url=${BASE_URL}/ping    expected_status=201
    Should Be True    ${response.elapsed.total_seconds()} < 5

Listagem Deve Retornar Colecao De Identificadores
    [Tags]    smoke    contract    api
    ${response}=    GET
    ...    url=${BASE_URL}/booking
    ...    headers=${DEFAULT_HEADERS}
    ...    expected_status=200
    ${bookings}=    Set Variable    ${response.json()}
    Should Be True    isinstance($bookings, list)
    IF    len($bookings) > 0
        Dictionary Should Contain Key    ${bookings}[0]    bookingid
    END

Credenciais Validas Devem Gerar Token
    [Tags]    smoke    auth    api
    ${token}=    Autenticar Como Administrador
    Should Not Be Empty    ${token}

Credenciais Invalidas Nao Devem Gerar Token
    [Tags]    negative    auth    api
    ${body}=        Create Dictionary    username=invalid    password=invalid
    ${response}=    POST
    ...    url=${BASE_URL}/auth
    ...    json=${body}
    ...    headers=${DEFAULT_HEADERS}
    ...    expected_status=200
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Not Contain Key    ${json}    token
    Should Be Equal    ${json}[reason]    Bad credentials

