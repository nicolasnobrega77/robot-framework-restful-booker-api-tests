*** Settings ***
Library      RequestsLibrary
Library      Collections
Variables    ../variables/environment.py

*** Keywords ***
Autenticar Como Administrador
    ${body}=        Create Dictionary
    ...             username=${AUTH_USERNAME}
    ...             password=${AUTH_PASSWORD}
    ${response}=    POST
    ...             url=${BASE_URL}/auth
    ...             json=${body}
    ...             headers=${DEFAULT_HEADERS}
    ...             expected_status=200
    ${json}=        Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    token
    Should Not Be Empty    ${json}[token]
    RETURN          ${json}[token]

Criar Massa De Reserva Valida
    ${epoch}=       Get Time    epoch
    ${dates}=       Create Dictionary
    ...             checkin=2027-02-10
    ...             checkout=2027-02-15
    ${booking}=     Create Dictionary
    ...             firstname=Robot${epoch}
    ...             lastname=Study
    ...             totalprice=${350}
    ...             depositpaid=${TRUE}
    ...             bookingdates=${dates}
    ...             additionalneeds=Breakfast
    RETURN          ${booking}

Criar Reserva
    [Arguments]     ${booking}
    ${response}=    POST
    ...             url=${BASE_URL}/booking
    ...             json=${booking}
    ...             headers=${DEFAULT_HEADERS}
    ...             expected_status=200
    ${json}=        Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    bookingid
    Dictionary Should Contain Key    ${json}    booking
    RETURN          ${json}[bookingid]    ${json}[booking]

Consultar Reserva
    [Arguments]     ${booking_id}    ${expected_status}=200
    ${response}=    GET
    ...             url=${BASE_URL}/booking/${booking_id}
    ...             headers=${DEFAULT_HEADERS}
    ...             expected_status=${expected_status}
    RETURN          ${response}

Alterar Parcialmente Reserva
    [Arguments]     ${booking_id}    ${token}    ${patch}
    ${headers}=     Copy Dictionary    ${DEFAULT_HEADERS}
    Set To Dictionary    ${headers}    Cookie=token=${token}
    ${response}=    PATCH
    ...             url=${BASE_URL}/booking/${booking_id}
    ...             json=${patch}
    ...             headers=${headers}
    ...             expected_status=200
    RETURN          ${response}

Excluir Reserva
    [Arguments]     ${booking_id}    ${token}    ${expected_status}=201
    ${headers}=     Copy Dictionary    ${DEFAULT_HEADERS}
    Set To Dictionary    ${headers}    Cookie=token=${token}
    ${response}=    DELETE
    ...             url=${BASE_URL}/booking/${booking_id}
    ...             headers=${headers}
    ...             expected_status=${expected_status}
    RETURN          ${response}

Tentar Limpar Reserva Criada
    IF    $BOOKING_ID is not None and $TOKEN is not None
        ${headers}=    Copy Dictionary    ${DEFAULT_HEADERS}
        Set To Dictionary    ${headers}    Cookie=token=${TOKEN}
        DELETE
        ...    url=${BASE_URL}/booking/${BOOKING_ID}
        ...    headers=${headers}
        ...    expected_status=any
    END
    Set Test Variable    ${BOOKING_ID}    ${NONE}

