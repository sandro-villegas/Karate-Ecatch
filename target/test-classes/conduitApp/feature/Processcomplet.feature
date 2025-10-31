@P1
Feature: Test para procesos completado de documento
    Background:
        * url apiUrl_ia_tramites
        * def authToken2 = callonce read('classpath:Helpers/Authentificacion.feature')
        * def accessToken = authToken2.authToken
        * header Authorization = 'Bearer ' + accessToken
        * def jsonBodyRequest = read('classpath:Helpers/Data/Request/Process.json')
        * def jsonBodyResponse = read('classpath:Helpers/Data/Response/ProcessRes.json')
    Scenario: Proceso completado
        * print jsonBodyRequest
        * print jsonBodyResponse
        And request jsonBodyRequest
        When method post
        Then status 201
        * print response
        * match response.data.process_type_id == '#number'
        * match response.data.process_id == '#string'
        * match each response.data.tramites contains
            """
            {
            numero_tramite: "#number",
            tipo_tramite: "#string",
            estado_tramite: "#string"
            }
            """






