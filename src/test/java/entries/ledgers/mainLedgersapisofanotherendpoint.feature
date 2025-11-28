Feature: Single-item-ledger-info

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  #Single-item-ledger-info
  #3 apis in ledger-info get-closing-balance-by-ledger-id,get-ledger-transcation-by-ledger-id,get-ledger-transcations-Aggregate
  Scenario: Single-item-get-closing-balance-by-ledger-id-api
    * path '/v1/reports/getClosingBalSummaryByLedgerId'
    * header X-Organization-ID = 122
    * param fromDate = "2021-04-01"
    * param toDate = "2024-02-02"
    * param ledgerId = 419400    
    * method get
    * status 200
    * print response

  Scenario: Single-item-get-ledger-transcation-by-ledger-id
    * path '/v1/reports/getLedgerTransactionsByLedgerId'
    * header X-Organization-ID = 122
    * param fromDate = "2021-04-01"
    * param toDate = "2024-02-02"
    * param ledgerId = 419400
    * param voucherType = "All"
    * method get
    * status 200
    * print response

  Scenario: get-ledger-transcations-Aggregate
    * path '/v1/reports/getLedgerTransactionsAggregateValues'
    * header X-Organization-ID = 122
    * param fromDate = "2021-04-01"
    * param toDate = "2024-02-02"
    * param ledgerId = 419400
    * param voucherType = "All"
    * method get
    * status 200
    * print response

  #Single-item-click-summary-fetch-api
  Scenario: Select-single-item-on-Single-item-click-summary-fetch-api
    * path '/v1/reports/getClosingBalSummaryByLedgerId'
    * header X-Organization-ID = 122
    * param fromDate = "2021-04-01"
    * param toDate = "2021-10-04"
    * param ledgerId = 419400
    * method get
    * status 200
    * print response

  #Select-item-reports-button-bills-api
  Scenario: Select-item-reports-button-bills-api
    * path '/v1/reports/LedgerBillsPayableAndReceivableListByLedgerId'
    * header X-Organization-ID = 122
    * param fromDate = "2021-04-01"
    * param toDate = "2021-10-04"
    * param ledgerId = 419400
    * method get
    * status 200
    * print response

  #update-for-edit-in-ledgers-listScenario: select-single-item-aggregates-api
  Scenario: Select-item-update-for-edit-in-ledgers-listScenario: select-single-item-aggregates-api
    * path '/v1/reports/getLedgerTransactionsAggregateValues'
    * header X-Organization-ID = 122
    * param fromDate = "2021-04-01"
    * param toDate = "2024-02-02"
    * param ledgerId = 419400
    * param voucherType = "All"
    * method get
    * status 200
    * print response

  Scenario: Post Ledger Aggregates by ID, Dates, and Type
    Given path '/v1/dashboard/LedgerAggregatesByLedgerIdAndDatesAndType'
    And header X-Organization-ID = 129
    And request
      """
      {
        "fromDate": "",
        "ledgerId": 252832,
        "toDate": "2022-03-31",
        "voucherType": "All"
      }
      """
    * method post
    * status 200
    * print response
