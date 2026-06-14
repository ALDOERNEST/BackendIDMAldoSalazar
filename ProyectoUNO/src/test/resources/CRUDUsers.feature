Feature: CRUD de usuarios

  Background:
    * configure ssl = true
    * url "https://serverest.dev/usuarios"

  @Crearunnuevousuario
  Scenario Outline: [HAPPY PATH] Crear un nuevo usuario
    Given request
  """
  {
    "nome": "<nombre>",
    "email": "<email>",
    "password": "<password>",
    "administrador": "<admin>"
  }
  """
    When method POST
    Then status 201

    Examples:
      | nombre                     | email                     | password | admin |
      | Aldo Salazar da Silva1    | aldosalazar10@qa.com.br   | teste    | true  |
      | Aldo Salazar da Silva2    | aldosalazar11@qa.com.br   | teste    | true  |
      | Usuario QA 3              | usuario12@qa.com.br       | teste    | false |

@ListarUsuarios
  Scenario: solo GET
    * url 'https://serverest.dev'
    Given path 'usuarios'
    When method GET
    Then status 200

  @ObtenerUsuarioPorId
  Scenario Outline: Obtener usuario por ID
    * url 'https://serverest.dev'

    Given path 'usuarios', '<id>'
    When method GET
    Then status 200

    Examples:
      | id                  |
      | 0uxuPY0cbmQhpEz1    |
      | Nx4nbeu4Vy2pAfIg    |

  @ActualizarUsuario
  Scenario Outline: Actualizar usuario por ID
    * url 'https://serverest.dev'
    Given path 'usuarios', '<id>'
    And request
  """
  {
    "nome": "<nombre>",
    "email": "<email>",
    "password": "<password>",
    "administrador": "<admin>"
  }
  """
    When method PUT
    Then status 200

    Examples:
      | id                  | nombre                   | email                    | password | admin |
      | 0uxuPY0cbmQhpEz1    | Fulano update 1          | update1@qa.com           | teste    | true  |
      | BbY2kKtyc6KuymVX    | Fulano update 2          | update2@qa.com           | teste    | false |


  @EliminarUsuario
  Scenario Outline: Eliminar usuario por ID

    * url 'https://serverest.dev'

    Given path 'usuarios', '<id>'
    When method DELETE
    Then status <status>

    Examples:
      | id                  | status |
      | tQEJ2h2bERae4g6Y    | 200    |
      | usuario_invalido    | 400    |
