Feature: GetVouchersSelectionListByOrgIdVoucherTypeSelectioType

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetVouchersSelectionListByOrgIdVoucherTypeSelectioType
    Given path '/v1/vouchers/ledgerSelectionList/Journal/Ledger'
    And header X-Organization-ID = 30502
    And header VoucherType = "Journal"
    And header SelectionType = "Ledger"
    When method get
    Then status 200
