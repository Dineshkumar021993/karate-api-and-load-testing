Feature: GetGroupTreeByGroupId

  Background: 
    * url baseUrl + '/kitaabreportsapi'

  Scenario: GetGroupTreeByGroupId
    Given path '/v1/reports/getGroupTreeByGroupId'
    And param fromDate = "2022-04-01"
    And param toDate = "2023-06-11"
    And param groupId = 1050999
    And header X-Organization-ID = 870023
    When method get
    Then status 200