Feature: Test para procesos completado de documento
    Background:
        * callonce read('classpath:conduitApp/feature/ProcesStared.feature')
        * url apiUrl_ia_Base
        * def uuidUsado = myId
        * def authToken2 = callonce read('classpath:Helpers/Authentificacion.feature')
        * def accessToken = authToken2.authToken
        * header Authorization = 'Bearer ' + accessToken
        * def jsonBodyRequest = read('classpath:Helpers/Data/Request/Process.json')
    Scenario: Proceso completado
        Given path '/api/v1/cols/tramites/completados'
        And set jsonBodyRequest.process_id = uuidUsado
        And request jsonBodyRequest
        And method post
        And status 201
        And match response.data.process_type_id == '#number'
        And match response.data.process_id == '#string'
        Then match each response.data.tramites contains
            """
            {
            numero_tramite: "#number",
            tipo_tramite: "#string",
            estado_tramite: "#string"
            }
            """
    Scenario: Proceso con error de solicitud (Bad Request)
        Given path '/api/v1/cols/tramites/completados'
        And def invalidRequest2 = read('classpath:Helpers/Data/Request/Process.json')
        And eval karate.set('invalidRequest2', '$.process_id', '')
        And request invalidRequest2
        And method post
        When status 400
        Then match response contains { detail: '#string', error: '#string' }








