Feature: GetCostCenterClassesBareBones

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetCostCenterClassesBareBones
    Given path '/v1/cost-center-classes/bare-bones'
    And header X-Organization-ID = 150028
    When method get
    Then status 200
