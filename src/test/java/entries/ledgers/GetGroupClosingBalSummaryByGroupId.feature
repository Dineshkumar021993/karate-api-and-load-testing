Feature: GetGroupClosingBalSummaryByGroupId

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  Scenario: GetGroupClosingBalSummaryByGroupId
    Given path '/v1/reports/getGroupClosingBalSummaryByGroupId'
    And header X-Organization-ID = 870023
    And param fromDate = "2022-04-01"
    And param toDate = "2023-03-31"
    And param groupId = 1050999
    And param natureOfGroup = "Assets"
    When method get
    Then status 200
