Feature: Gestión de usuarios

Background:
    * url baseUrl
    * def usuarioSchema = read('classpath:schemas/usuario-schema.json')

Scenario: Buscar usuario por ID existente

    * def random = new Date().getTime()

    Given path 'usuarios'
    And request
      """
      {
        "nome": "Usuario Consulta",
        "email": "#('consulta' + random + '@qa.com')",
        "password": "123456",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201
    And def userId = response._id

    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response.nome == 'Usuario Consulta'
    And match response.email == '#string'
    And match response.password == '123456'
    And match response.administrador == 'true'
    And match response._id == userId
