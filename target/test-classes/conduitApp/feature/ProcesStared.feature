@P1
Feature: Test para procesos iniciado de Tramites Recepcionados en Ecatch
    Background:
        * url apiUrl_ia_Base
        * def uuidUsado = myId
        * def authToken2 = callonce read('classpath:Helpers/Authentificacion.feature')
        * def accessToken = authToken2.authToken
        * header Authorization = 'Bearer ' + accessToken
        * def requestBody = read('classpath:Helpers/Data/Request/processStared.json')
    Scenario: P-04 Enviar Recepcion de tramites (esenario Valido)
        Given path '/api/v1/cols/tramites/reception'
        And set requestBody.process_id = uuidUsado
        And request requestBody
        When method post
        When status 201
        Then match response contains
            """
            {
            data: {
            id: '#number',
            process_id: '#string',
            created_at: '#string',
            updated_at: '#string'
            }
            }
            """
    Scenario: P-06 Enviar Recepcion de tramites (esenario Invalido atributo process_id vacio)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.process_id', '')
        And request requestBody
        When method post
        When status 400
        Then match response contains { detail: '#string', error: '#string' }
    Scenario: P-05 Enviar Recepcion de tramites (esenario Invalido atributo process_id duplicado)
        Given path '/api/v1/cols/tramites/reception'
        And request requestBody
        When method post
        When status 409
        Then match response contains { detail: '#string', error: '#string' }
    Scenario: P-07 Enviar Recepcion de tramites (esenario Invalido atributo remitente formato incorrecto)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.remitente', 'jonhjar.guerreroe-capture.io"')
        And request requestBody
        When method post
        When status 400
        Then match response contains { detail: '#string', error: '#string' }
    Scenario: P-08 Enviar Recepcion de tramites (esenario Invalido atributo remitente vacio)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.remitente', '')
        And request requestBody
        When method post
        When status 400
        Then match response contains { detail: '#string', error: '#string' }
    Scenario: p-09 Enviar Recepcion de tramites (esenario Invalido atributo fecha_recepcion formato incorrecto)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.fecha_recepcion', '209202...-21')
        And request requestBody
        When method post
        Then status 400
        And match response contains { detail: '#string', error: '#string' }
    Scenario: P-10 Enviar Recepcion de tramites (esenario Invalido atributo fecha_recepcion vacio)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.fecha_recepcion', '')
        And request requestBody
        When method post
        Then status 400
        And match response contains { detail: '#string', error: '#string' }
    Scenario: p-11 Enviar Recepcion de tramites (esenario Invalido atributo process_type_id formato incorrecto)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.process_type_id', 'ABC')
        And request requestBody
        When method post
        Then status 400
        And match response contains { detail: '#string', error: '#string' }
    Scenario: P-12 Enviar Recepcion de tramites (esenario Invalido atributo process_type_id vacio)
        Given path '/api/v1/cols/tramites/reception'
        And eval karate.set('requestBody', '$.process_type_id', )
        And request requestBody
        When method post
        Then status 400
        And match response contains { detail: '#string', error: '#string' }
    #Scenario: P-13 Enviar Recepcion de tramites (esenario Invalido ERROR 500)
    #Given path '/api/v1/cols/tramites/reception'
    #And eval karate.set('requestBody', '$.process_id', null)
    #And request requestBody
    #When method post
    #Then status 500
    #And match response contains { detail: '#string', error: '#string' }
    Scenario: P-23 Validar Token formato incorrecto
        Given path '/api/v1/cols/tramites/reception'
        And header Authorization = 'Bearer ' + 'eyJc2ssss'
        And request requestBody
        When method post
        Then status 401
        And match response contains  {error: '#string', error_description: '#string'}
    Scenario: P-24 Validar Token vacío
        Given path '/api/v1/cols/tramites/reception'
        And header Authorization = 'Bearer ' + ''
        And request requestBody
        When method post
        Then status 401
        And match response contains  {error: '#string', error_description: '#string'}
