Feature: Ledger Reports

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  Scenario: get all ledgers with closing balances by organization id
    Given path '/v1/reports/getAllLedgersWithClosingBalances'
    And header X-Organization-ID = 270010
    And param fromDate = '2021-04-01'
    And param toDate = '2023-07-01'
    And param natureType = 'All'
    When method get
    Then status 200
