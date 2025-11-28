Feature: GetCostCentersTreeByOrgId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCentersTreeByOrgId
    Given path '/v1/cost-centers/tree'
    And header X-Organization-ID = 30502
    When method get
    Then status 200
