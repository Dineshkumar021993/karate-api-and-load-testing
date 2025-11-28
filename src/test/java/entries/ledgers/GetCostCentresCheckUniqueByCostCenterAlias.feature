Feature: GetCostCentresCheckUniqueByCostCenterAlias

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCentresCheckUniqueByCostCenterAlias
    Given path '/v1/cost-centers/check-unique/alias/Admin'
    And header X-Organization-ID = 1
    And header CostCenterAlias = "Admin"
    When method get
    Then status 200
