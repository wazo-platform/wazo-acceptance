Feature: Wazo system global checks

  Scenario: Check that the wazo server has a uuid
    Then the server has a UUID

  Scenario: Check that wazo-service works properly
    Given the asset file "wazo-service-test.py" is copied to "/tmp" on the server
    Then executing "/tmp/wazo-service-test.py" completes without errors
