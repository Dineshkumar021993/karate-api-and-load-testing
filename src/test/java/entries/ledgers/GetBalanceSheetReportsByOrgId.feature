Feature: GetBalanceSheetReportsByOrgId

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  Scenario: Get Balance Sheet Reports By OrgId
    Given path '/v1/reports/balanceSheet'    
    And header X-Organization-ID = 23
    And param toDate = "2022-03-31"
    When method get
    Then status 200

  Scenario: Get Balance Sheet Reports By OrgId(id=30021)
    Given path '/v1/reports/balanceSheet'    
    And header X-Organization-ID = 30021
    And param toDate = "2022-03-31"
    When method get
    Then status 200

  Scenario: Get Balance Sheet Reports By OrgId(id=30011)
    Given path '/v1/reports/balanceSheet'   
    And header X-Organization-ID = 30011
    And param toDate = "2022-03-31"
    When method get
    Then status 200
