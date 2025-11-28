Feature: GetSalesVouchersWithOrgId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetSalesVouchersWithOrgId
    Given path '/v1/vouchers/GetVouchersList/2021-04-01/2022-03-31/Sales'
    And header X-Organization-ID = 270010
    And param fromDate = '2021-04-01'
    And param toDate = '2022-03-31'
    And param natureType = 'Sales'
    When method get
    Then status 200
