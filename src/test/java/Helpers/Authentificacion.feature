
Feature: Create Token

    Scenario: Autenticación Ecatch
        Given url apiUrlEcatch
        And request
            """
            {
                "id": "#(id)",
                "password": "#(password)",
                "client_id": 9926,
                "host_name": "hostname",
                "domain": "/tramites"
            }
            """
        When method POST
        Then status 200
        * def authToken = response.data.access_token
        * print 'Token generado:', authToken
