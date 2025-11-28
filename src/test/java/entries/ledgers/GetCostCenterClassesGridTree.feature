Feature: GetCostCenterClassesGridTree

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCenterClassesGridTree
    Given path '/v1/cost-center-classes/grid-tree'
    And header X-Organization-ID = 1
    When method get
    Then status 200
