Feature: Get Voucher Types By Org id

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi/v1'

  Scenario: Get Voucher Types By Org id(id=1710001)
    Given path 'vouchers/GetVoucherTypes'
    And header X-Organization-ID = 1710001
    When method get
    Then status 200

  Scenario: Get Voucher Types By Org id(id=1620002)
    Given path 'vouchers/GetVoucherTypes'
    And header X-Organization-ID = 1620002
    When method get
    Then status 200

  Scenario: Get Voucher Types By Org id(id=870019)
    Given path 'vouchers/GetVoucherTypes'
    And header X-Organization-ID = 870019
    When method get
    Then status 200
