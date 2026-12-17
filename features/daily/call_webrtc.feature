Feature: Call WebRTC

  Scenario: Call between linphone and webrtc
    Given there are telephony users with infos:
      | firstname | lastname | exten | context | webrtc |
      | Alice     | 1100     | 1100  | default | no     |
      | Wayne     | 1120     | 1120  | default | yes    |
    When a WebRTC endpoint calls a SIP endpoint:
      | caller     | dial | callee     |
      | Wayne 1120 | 1100 | Alice 1100 |
    Then the WebRTC channel uses the following codecs:
      | asterisk_codec | direct_client_codec | sbc_client_codec |
      | ulaw           | PCMU                | opus             |
