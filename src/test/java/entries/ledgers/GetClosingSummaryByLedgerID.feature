Feature: GetClosingSummaryByLedgerID

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  Scenario: GetClosingSummaryByLedgerID
    Given path '/v1/reports/getClosingBalSummaryByLedgerId'
    And param fromDate = "2022-04-01"
    And param toDate = "2023-06-11"
    And param ledgerId = 1569316
    And header X-Organization-ID = 870023
    When method get
    Then status 200
