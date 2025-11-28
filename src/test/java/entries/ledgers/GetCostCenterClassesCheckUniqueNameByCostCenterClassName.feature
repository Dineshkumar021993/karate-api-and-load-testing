Feature: GetCostCenterClassesCheckUniquenameByCostCenterClassName

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCenterClassesCheckUniquenameByCostCenterClassName
    Given path '/v1/cost-center-classes/check-unique/name/Home%20Appliances-721'
    And header X-Organization-ID = 1
    And header CostCenterClassName = "Home Appliances-721"
    When method get
    Then status 200
