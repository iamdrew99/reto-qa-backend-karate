Feature: Gestión de usuarios

Background:
    * url baseUrl
    * def usuarioSchema = read('classpath:schemas/usuario-schema.json')

Scenario: Eliminar usuario existente

    * def random = new Date().getTime()

    Given path 'usuarios'
    And request
      """
      {
        "nome": "Usuario Eliminar",
        "email": "#('eliminar' + random + '@qa.com')",
        "password": "123456",
        "administrador": "true"
      }
      """
    When method POST
    Then status 201
    And def userId = response._id


    Given path 'usuarios', userId
    When method DELETE
    Then status 200
    And match response.message == 'Registro excluído com sucesso'


    Given path 'usuarios', userId
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'
