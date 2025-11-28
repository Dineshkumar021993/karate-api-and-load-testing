Feature: CostCategoriesCheckUniqueName

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: CostCategoriesCheckUniqueName
    Given path '/v1/cost-categories/check-unique/name/Primary%20Cost%20Category'
    And header X-Organization-ID = 270010
    And header CostCategoryName = "Primary Cost Category"
    When method get
    Then status 200
    Then print response
