Feature: GetVouchersLedgerMailingDetailsbyId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetVouchersLedgerMailingDetailsbyId
    Given path '/v1/vouchers/ledgerMailingDetails/30933'
    And header X-Organization-ID = 30502
    And header id = 30933
    When method get
    Then status 200
