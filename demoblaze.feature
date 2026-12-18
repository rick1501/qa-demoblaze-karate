Feature: Demoblaze API - Signup y Login

  Background:
    * url 'https://api.demoblaze.com'
    * def creds = callonce read('classpath:demoblaze/creds.js')

  Scenario: 1. Crear un nuevo usuario en signup
    Given path 'signup'
    And request { username: '#(creds.username)', password: '#(creds.password)' }
    When method post
    Then status 200
    * print 'ENTRADA:', request
    * print 'SALIDA:', response
    # Exito: cuerpo vacio, sin errorMessage
    * assert !(response && response.errorMessage)

  Scenario: 2. Intentar crear un usuario ya existente
    Given path 'signup'
    And request { username: '#(creds.username)', password: '#(creds.password)' }
    When method post
    Then status 200
    * print 'ENTRADA:', request
    * print 'SALIDA:', response
    And match response.errorMessage contains 'already exist'

  Scenario: 3. Login con usuario y password correctos
    Given path 'login'
    And request { username: '#(creds.username)', password: '#(creds.password)' }
    When method post
    Then status 200
    * print 'ENTRADA:', request
    * print 'SALIDA:', response
    And match response contains 'Auth_token'

  Scenario: 4. Login con password incorrecto
    Given path 'login'
    And request { username: '#(creds.username)', password: '#(creds.wrongPassword)' }
    When method post
    Then status 200
    * print 'ENTRADA:', request
    * print 'SALIDA:', response
    And match response.errorMessage contains 'Wrong password'

  Scenario: 5. Login con usuario inexistente (adicional)
    Given path 'login'
    And request { username: '#(creds.unknownUser)', password: '#(creds.password)' }
    When method post
    Then status 200
    * print 'ENTRADA:', request
    * print 'SALIDA:', response
    And match response.errorMessage contains 'does not exist'
