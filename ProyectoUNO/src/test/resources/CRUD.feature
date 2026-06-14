
Feature: CRUD de usuarios

  Background:
    * configure ssl = true
  @Crearunnuevousuario
  Scenario: [HAPPY PATH] Crear un nuevo usuario
    Given url "https://cab37b236f298e3ad555.free.beeceptor.com/api/users/"
    When request
  """
{
"name": "morpheus",
"job": "Leader"
}
"""
    And method POST
    Then status 200
