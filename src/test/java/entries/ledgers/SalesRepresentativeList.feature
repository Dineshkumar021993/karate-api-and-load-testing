Feature: GetSalesRepresentativeList

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetSalesRepresentativelistwithOrgId
    Given path '/v1/vouchers/getSalesRepresentativesList'
    And header X-Organization-ID = 270010
    When method get
    Then status 200
