Feature: GetCostCentersByOrgId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCentersByOrgId
    Given path '/v1/cost-centers'
    And header X-Organization-ID = 1
    When method get
    Then status 200
