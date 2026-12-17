Feature: Agent

  Scenario: Login and logout an agent from the phone
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | agent_number |
      | User      | 003      | 1003  | default | 1003         |
    Given there are queues with infos:
      | name     | label | exten | context |
      | my-queue | Queue | 3801  | default |
    Given the queue "my-queue" has agents:
      | agent_number |
      | 1003         |
    When I log in agent "1003" from the phone
    Then "User 003" hears the sound file "agent-loginok"
    When I wait 3 seconds for the call processing
    Then the agent "1003" is logged in
    When I log out agent "1003" from the phone
    Then "User 003" hears the sound file "vm-goodbye"
    When I wait 3 seconds for the call processing
    Then the agent "1003" is not logged in

  Scenario: Toggle agent status from the phone
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | agent_number |
      | User      | 003      | 1003  | default | 1003         |
    When I toggle the status of agent "1003" from the phone
    When I wait 3 seconds for the call processing
    Then the agent "1003" is logged in
    When I toggle the status of agent "1003" from the phone
    When I wait 3 seconds for the call processing
    Then the agent "1003" is not logged in

  Scenario: Login and logout an agent from function keys
    Given there are devices with infos:
      | mac               |
      | 00:11:22:33:44:01 |
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | agent_number | device            |
      | User      | 003      | 1003  | default | 1003         | 00:11:22:33:44:01 |
    Given "User 003" has function keys:
      | position | destination_type | destination_agent | destination_action |
      | 1        | agent            | 1003              | login              |
      | 2        | agent            | 1003              | logout             |
    When "User 003" presses function key "1"
    When I wait 3 seconds for the call processing
    Then the agent "1003" is logged in
    When "User 003" presses function key "2"
    When I wait 3 seconds for the call processing
    Then the agent "1003" is not logged in

  Scenario: Toggle agent status from the function key
    Given there are devices with infos:
      | mac               |
      | 00:11:22:33:44:01 |
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | agent_number | device            |
      | User      | 003      | 1003  | default | 1003         | 00:11:22:33:44:01 |
    Given "User 003" has function keys:
      | position | destination_type | destination_agent | destination_action |
      | 1        | agent            | 1003              | toggle             |
    When "User 003" presses function key "1"
    When I wait 3 seconds for the call processing
    Then the agent "1003" is logged in
    When "User 003" presses function key "1"
    When I wait 3 seconds for the call processing
    Then the agent "1003" is not logged in

  Scenario: Assign agent penalty
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | agent_number |
      | James     | Bond     | 1801  | default |              |
      | Ti-Me     | Pare     | 1802  | default | 1802         |
      | Moman     | Pare     | 1803  | default | 1803         |
    Given there are queues with infos:
      | name | label | exten | context |
      | Pare | House | 3801  | default |
    Given queue "Pare" has agent "1802" with penalty 1
    Given queue "Pare" has agent "1803" with penalty 5
    Given agent "1802" is logged in
    Given agent "1803" is logged in
    When "James Bond" calls "3801"
    When I wait 1 seconds for the call processing
    Then "Ti-Me Pare" is ringing
    Then "Moman Pare" is hung up
    When "Ti-Me Pare" hangs up
    Then "Moman Pare" is ringing
    Given "James Bond" hangs up
    When "James Bond" calls "3801"
    When I wait 1 seconds for the call processing
    When "Ti-Me Pare" answers
    When "James Bond" calls "3801"
    When I wait 1 seconds for the call processing
    Then "Ti-Me Pare" is talking
    Then "Moman Pare" is ringing
