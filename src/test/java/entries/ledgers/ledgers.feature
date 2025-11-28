Feature: Ledgers

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: get all ledgers by organization id
    Given path '/v1/ledgers'
    And header X-Organization-ID = 270010
    When method get
    Then status 200
#   Given path id
#   # When method get
#   # Then status 200
#   # And match response contains user
