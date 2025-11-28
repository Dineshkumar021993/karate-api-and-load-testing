Feature: GetCostCategories

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCategories
    Given path '/v1/cost-categories'
    And header X-Organization-ID = 270010
    When method get
    Then status 200
