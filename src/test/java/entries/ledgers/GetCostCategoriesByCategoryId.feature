Feature: GetCostCatogoriesByCategoryId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCatogoriesByCategoryId
    Given path '/v1/cost-categories/1530001'
    And header X-Organization-ID = 270010
    And header CategoryID = 1530001
    When method get
    Then status 200
