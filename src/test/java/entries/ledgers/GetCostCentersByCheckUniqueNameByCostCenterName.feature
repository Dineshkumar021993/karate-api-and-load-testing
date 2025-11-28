Feature: GetCostCentresCheckUniqueNameByCostCenterName

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCentresCheckUniqueNameByCostCenterName
    Given path '/v1/cost-centers/check-unique/name/AP31CT8359%20CLA'
    And header X-Organization-ID = 1
    And header CostCenterName = "AP31CT8359 CLA"
    When method get
    Then status 200
