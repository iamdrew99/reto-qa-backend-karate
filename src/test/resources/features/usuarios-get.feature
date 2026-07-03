Feature: Gestión de usuarios

Background:
    * url baseUrl
    * def usuarioSchema = read('classpath:schemas/usuario-schema.json')
Scenario: Obtener la lista de usuarios

    Given path 'usuarios'
    When method GET
    Then status 200
    And match response.quantidade == '#number'
    And match response.usuarios == '#array'
    And match each response.usuarios contains usuarioSchema


Scenario: No buscar usuario con ID inexistente

    Given path 'usuarios', '0000000000000000'
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'
