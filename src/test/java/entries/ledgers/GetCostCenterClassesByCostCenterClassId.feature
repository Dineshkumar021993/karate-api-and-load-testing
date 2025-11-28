Feature: GetCostCenterClassesByCostCenterClassId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCenterClassesByCostCenterClassId
    Given path '/v1/cost-center-classes/90001'
    And header X-Organization-ID = 1
    And header costCenterClassID = 90001
    When method get
    Then status 200
