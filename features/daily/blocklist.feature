Feature: user blocklist
  Scenario: incall to user blocked by user blocklist
    Given tenant country is "FR"
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | with_token | with_phone | protocol |
      | Charlie   | Blocker  | 1001  | default | yes        | yes        | sip      |
    Given there is an incall "1001@from-extern" to the user "Charlie Blocker"
    Given the user "Charlie Blocker" has a blocklist with:
      | label | number       |
      | bad   | +15555555555 |
    When an incoming call is received from "trunk" to "1001@from-extern" with caller ID ""Bad" <+15555555555>"
    When I wait 1 seconds for the call processing
    Then "Charlie Blocker" is not ringing
    Then "trunk" hears the sound file "user-unreachable"
    When I wait 6 seconds for the call processing
    Then "trunk" is hung up

  Scenario: incall to user not blocked by user blocklist
    Given tenant country is "FR"
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | with_token | with_phone | protocol |
      | Charlie   | Blocker  | 1001  | default | yes        | yes        | sip      |
    Given there is an incall "1001@from-extern" to the user "Charlie Blocker"
    Given the user "Charlie Blocker" has a blocklist with:
      | label | number       |
      | bad   | +15555555551 |
    When an incoming call is received from "trunk" to "1001@from-extern" with caller ID ""Good" <+15555555555>"
    When I wait 1 seconds for the call processing
    Then "Charlie Blocker" is ringing showing "Good"
