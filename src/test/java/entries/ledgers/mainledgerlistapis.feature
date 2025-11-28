Feature: LedgerApis-ListAPIandFetch

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  Scenario: Ledger-List-api
    * path '/v1/groups'
    * header X-Organization-ID = 122
    * param fromDate = 2021-04-01
    * param toDate = 2021-10-04
    * method get
    * status 200
    * print response

  #4 apis master data,groups,tds-nature-of-payment,tcs-nature-of-payment
  #master data api
  Scenario: createbuttonmasterdataapi
    * path '/v1/organizations/master-data'
    * header X-Organization-ID = 122
    * method get
    * status 200
    * print response

  #groups api
  Scenario: createbuttongroupsapi
    * path '/v1/groups'
    * header X-Organization-ID = 122
    * method get
    * status 200

  #tds-nature-of-payment-api
  Scenario: createbuttontdsnatureofpayment
    * path '/v1/statutory/tds-nature-of-payment'
    * header X-Organization-ID = 122
    * method get
    * status 200
    * print response

  #tcs-nature-of-goods-api
  Scenario: createbuttontcsnatureofpayment
    * path '/v1/statutory/tcs-nature-of-goods'
    * header X-Organization-ID = 122
    * method get
    * status 200
    * print response

  #cancel-button-after-clicking-create-button-api
  Scenario: cancel button api after clicking create button
    * path '/v1/ledgers'
    * header X-Organization-ID = 122
    * param fromDate = "2020-01-01"
    * param toDate = "2024-02-29"
    * method get
    * status 200
    * print response

  #Select-single-item-on-ledgers-list-and-ledger-info-api
  #Single item
  Scenario: Select-single-item-on-ledgers-list-and-ledger-info-api
    * path '/v1/ledgers'
    * header X-Organization-ID = 122
    * param id = 419400
    * method get
    * status 200
    * print response

  #select-single-item-aggregates-api
  Scenario: select-single-item-aggregates-api
    * path '/v1/voucher-types'
    * header X-Organization-ID = 122
    * method get
    * status 200
    * print response
