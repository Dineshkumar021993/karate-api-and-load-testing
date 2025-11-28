Feature: Ledgerslist

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  #Get Ledgers List
  Scenario: LedgerList/Ledger closing balance summary by frequency type
    * path '/v1/reports/LedgerClosingBalSummaryByFrequencyType'
    * header X-Organization-ID = 994
    * param fromDate = "2022-04-01"
    * param toDate = "2025-04-01"
    * param ledgerId = 1205733
    * param natureOfLedger = "Liabilities"
    * param frequencyType = "Monthly"
    * method get
    * status 200
    * print response

  Scenario: LedgerList/get ledger transcations by ledgerid/master data
    * path '/v1/reports/getLedgerTransactionsByLedgerId'
    * header X-Organization-ID = 994
    * param fromDate = "2022-04-01"
    * param toDate = "2025-04-01"
    * param ledgerId = 1205733
    * method get
    * status 200
    * print response

  Scenario: LedgerList/get ledger transcations by ledgerid
    * path 'v1/reports/getLedgerTransactionsByLedgerId'
    * header X-Organization-ID = 994
    * param fromDate = "2022-04-01"
    * param toDate = "2025-04-01"
    * param ledgerId = 1205733
    * param voucherType = "All"
    * method get
    * status 200
    * print response

  Scenario: LedgerList/LedgerAggregatesByLedgerId
    * path '/v1/reports/LedgerAggregatesByLedgerIdAndDates'
    * header X-Organization-ID = 994
    * param fromDate = "2022-04-01"
    * param toDate = "2025-04-01"
    * param ledgerId = 1205733
    * param voucherType = "All"
    * method get
    * status 200
    * print response

  Scenario: LedgerList/Ledgerclosingbalancesbyledgeridanddates
    * path '/v1/reports/LedgerAggregatesByLedgerIdAndDates'
    * header X-Organization-ID = 994
    * param fromDate = "2022-04-01"
    * param toDate = "2025-04-01"
    * param ledgerId = 1205733
    * param natureOfLedger = "Liabilities"
    * method get
    * status 200
    * print response
