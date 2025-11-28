Feature: Ledgerslist

  Background: 
    * url baseUrl + '/finsightsorgandmastersmanagementapi'

  #Get Ledgers List
  Scenario: LedgerList
    * path 'v1/ledgers'
    * header X-Organization-ID = 994
    * param fromDate = "2022-04-01"
    * param toDate = "2025-04-01"
    * method get
    * status 200
    * print response

  #Check Single Ledger
  Scenario: LedgerList/master data
    * path '/v1/organizations/master-data'
    * header X-Organization-ID = 994
    * method get
    * status 200
    * print response

  Scenario: LedgerList/1205733
    * path '/v1/ledgers/1205733'
    * header X-Organization-ID = 994
    * method get
    * status 200
    * print response
