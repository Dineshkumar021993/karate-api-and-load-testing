Feature: CostCategoriesCheckUniqueAlias

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: CostCategoriesCheckUniqueAlias
    Given path '/v1/cost-categories/check-unique/alias/Primary%20Cost%20Category'
    And header X-Organization-ID = 1
    And header CostCategoryAlias = "E6"
    When method get
    Then status 200
