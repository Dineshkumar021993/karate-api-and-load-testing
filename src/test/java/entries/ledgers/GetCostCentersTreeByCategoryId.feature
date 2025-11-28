Feature: GetCostCentersTreeByCategoryId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCentersTreeByCategoryId
    Given path '/v1/cost-categories/0/cost-centers/tree'
    And header X-Organization-ID = 270010
    And header CategoryID = 0
    When method get
    Then status 200
