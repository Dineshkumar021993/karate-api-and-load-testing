Feature: GetCostCategoryCentesByOrgIdCategoryIdCenterId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCategoryCentesByOrgIdCategoryIdCenterId
    Given path '/v1/cost-categories/0/centers/1500001'
    And header X-Organization-ID = 270010
    And header CategoryID = 0
    And header CenterID = 1500001
    When method get
    Then status 200
