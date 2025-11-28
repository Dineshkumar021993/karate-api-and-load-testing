Feature: GetVoucherInfoByOrgIdVoucherTypeVoucherId

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: GetVoucherInfoByOrgIdVoucherTypeVoucherId
    Given path '/v1/vouchers/Payment/12048565'
    And header X-Organization-ID = 1560004
    And header VoucherType = "Payment"
    And header VoucherID = 12048565
    When method get
    Then status 200
