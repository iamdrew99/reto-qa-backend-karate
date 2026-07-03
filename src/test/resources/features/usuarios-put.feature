Feature: Gestión de usuarios

Background:
    * url baseUrl
    * def usuarioSchema = read('classpath:schemas/usuario-schema.json')

Scenario: Actualizar usuario existente

    * def random = new Date().getTime()

    Given path 'usuarios'
    And request
      """
      {
        "nome": "Usuario Antes",
        "email": "#('actualizar' + random + '@qa.com')",
        "password": "123456",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201
    And def userId = response._id


    Given path 'usuarios', userId
    And request
      """
      {
        "nome": "Usuario Actualizado",
        "email": "#('actualizado' + random + '@qa.com')",
        "password": "654321",
        "administrador": "false"
      }
      """
    When method PUT
    Then status 200
    And match response.message == 'Registro alterado com sucesso'


    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response.nome == 'Usuario Actualizado'
    And match response.password == '654321'
    And match response.administrador == 'false'

Scenario: No actualizar usuario con email ya registrado

    * def random = new Date().getTime()
    * def emailExistente = 'existente' + random + '@qa.com'

    Given path 'usuarios'
    And request
      """
      {
        "nome": "Usuario Existente",
        "email": "#(emailExistente)",
        "password": "123456",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201


    Given path 'usuarios'
    And request
      """
      {
        "nome": "Usuario Para Actualizar",
        "email": "#('actualizar-email' + random + '@qa.com')",
        "password": "123456",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201
    And def userId = response._id


    Given path 'usuarios', userId
    And request
      """
      {
        "nome": "Usuario Actualizado",
        "email": "#(emailExistente)",
        "password": "654321",
        "administrador": "false"
      }
      """
    When method PUT
    Then status 400
    And match response.message == 'Este email já está sendo usado'