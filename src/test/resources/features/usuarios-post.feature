Feature: Gestión de usuarios

Background:
    * url baseUrl
    * def usuarioSchema = read('classpath:schemas/usuario-schema.json')
Scenario: Registrar un nuevo usuario

    * def random = new Date().getTime()

    Given path 'usuarios'
    And request
    """
    {
      "nome": "Usuario QA",
      "email": "#('usuario' + random + '@qa.com')",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'

Scenario: No registrar usuario con email repetido

    * def random = new Date().getTime()
    * def emailRepetido = 'repetido' + random + '@qa.com'

    Given path 'usuarios'
    And request
      """
      {
        "nome": "Usuario Repetido",
        "email": "#(emailRepetido)",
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
        "nome": "Usuario Repetido Dos",
        "email": "#(emailRepetido)",
        "password": "123456",
        "administrador": "true"
      }
      """
    When method POST
    Then status 400
    And match response.message == 'Este email já está sendo usado'