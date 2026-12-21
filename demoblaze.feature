Feature: Signup y login de demoblaze

  Background:
    * url 'https://api.demoblaze.com'
    * def datos = callonce read('classpath:demoblaze/datos.js')

  Scenario: Signup con usuario nuevo
    * def body = { username: '#(datos.username)', password: '#(datos.password)' }
    Given path 'signup'
    And request body
    When method post
    Then status 200
    * print 'entrada:', body
    * print 'salida:', response
    * assert !(response && response.errorMessage)

  Scenario: Signup con usuario que ya existe
    * def body = { username: '#(datos.username)', password: '#(datos.password)' }
    Given path 'signup'
    And request body
    When method post
    Then status 200
    * print 'entrada:', body
    * print 'salida:', response
    And match response.errorMessage contains 'already exist'

  Scenario: Login correcto
    * def body = { username: '#(datos.username)', password: '#(datos.password)' }
    Given path 'login'
    And request body
    When method post
    Then status 200
    * print 'entrada:', body
    * print 'salida:', response
    And match response contains 'Auth_token'

  Scenario: Login con password incorrecto
    * def body = { username: '#(datos.username)', password: '#(datos.passwordMalo)' }
    Given path 'login'
    And request body
    When method post
    Then status 200
    * print 'entrada:', body
    * print 'salida:', response
    And match response.errorMessage contains 'Wrong password'

  Scenario: Login con usuario que no existe
    * def body = { username: '#(datos.inexistente)', password: '#(datos.password)' }
    Given path 'login'
    And request body
    When method post
    Then status 200
    * print 'entrada:', body
    * print 'salida:', response
    And match response.errorMessage contains 'does not exist'
