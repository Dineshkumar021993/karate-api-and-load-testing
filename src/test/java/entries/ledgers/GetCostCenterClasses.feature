Feature: GetCostCenterClassesByOrgId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCenterClassesByOrgId
    Given path '/v1/cost-center-classes'
    And header X-Organization-ID = 1
    When method get
    Then status 200
