*** Settings ***
Resource         ../resources/api_keywords.robot
Test Setup       Preparar Teste
Test Teardown    Tentar Limpar Reserva Criada

*** Variables ***
${TOKEN}         ${NONE}
${BOOKING_ID}    ${NONE}

*** Keywords ***
Preparar Teste
    ${token}=    Autenticar Como Administrador
    Set Test Variable    ${TOKEN}    ${token}
    Set Test Variable    ${BOOKING_ID}    ${NONE}

*** Test Cases ***
Ciclo Completo Da Reserva Deve Preservar Integridade
    [Tags]    regression    crud    api
    ${booking}=    Criar Massa De Reserva Valida
    ${id}    ${created}=    Criar Reserva    ${booking}
    Set Test Variable    ${BOOKING_ID}    ${id}
    Dictionaries Should Be Equal    ${created}    ${booking}

    ${get_response}=    Consultar Reserva    ${BOOKING_ID}
    Dictionaries Should Be Equal    ${get_response.json()}    ${booking}

    ${patch}=    Create Dictionary    additionalneeds=Late checkout
    ${patch_response}=    Alterar Parcialmente Reserva
    ...    ${BOOKING_ID}
    ...    ${TOKEN}
    ...    ${patch}
    Should Be Equal    ${patch_response.json()}[additionalneeds]    Late checkout
    Should Be Equal    ${patch_response.json()}[firstname]    ${booking}[firstname]

    Excluir Reserva    ${BOOKING_ID}    ${TOKEN}
    Consultar Reserva    ${BOOKING_ID}    404
    Set Test Variable    ${BOOKING_ID}    ${NONE}

Alteracao Sem Autenticacao Deve Ser Rejeitada
    [Tags]    negative    security    api
    ${booking}=    Criar Massa De Reserva Valida
    ${id}    ${created}=    Criar Reserva    ${booking}
    Set Test Variable    ${BOOKING_ID}    ${id}
    ${patch}=    Create Dictionary    additionalneeds=Unauthorized
    ${response}=    PATCH
    ...    url=${BASE_URL}/booking/${BOOKING_ID}
    ...    json=${patch}
    ...    headers=${DEFAULT_HEADERS}
    ...    expected_status=403
    Status Should Be    403    ${response}

Reserva Inexistente Deve Retornar Not Found
    [Tags]    negative    api
    Consultar Reserva    999999999    404

