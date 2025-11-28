Feature: voucher/GetVoucherType/{VoucherType}

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi/v1'

  Scenario: Get voucher with specification to voucherType(Journal)
    Given path '/vouchers/GetVoucherTypes/Journal'
    And header X-Organization-ID = 1710001
    And header voucherType = "Journal"
    When method get
    Then status 200

  Scenario: Get voucher with specification to voucherType(sales)
    Given path '/vouchers/GetVoucherTypes/Sales'
    And header X-Organization-ID = 1710001
    And header voucherType = "Sales"
    When method get
    Then status 200

  Scenario: Get voucher with specification to voucherType(Credit Note)
    Given path '/vouchers/GetVoucherTypes/Credit Note'
    And header X-Organization-ID = 1710001
    And header voucherType = "Credit Note"
    When method get
    Then status 200