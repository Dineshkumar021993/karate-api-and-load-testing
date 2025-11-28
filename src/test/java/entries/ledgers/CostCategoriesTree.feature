Feature: CostCategoryTree

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: CostCategoryTree
    Given path '/v1/cost-categories/tree'
    And header X-Organization-ID = 270010
    When method get
    Then status 200
    
    
    

    