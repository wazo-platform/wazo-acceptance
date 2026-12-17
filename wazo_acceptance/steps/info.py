# Copyright 2019-2026 The Wazo Authors  (see the AUTHORS file)
# SPDX-License-Identifier: GPL-3.0-or-later

from behave import then
from hamcrest import assert_that, has_entries
from wazo_test_helpers.hamcrest.uuid_ import uuid_


@then('the server has a UUID')
def then_the_server_has_a_uuid(context):
    infos = context.confd_client.infos.get()
    assert_that(infos, has_entries(uuid=uuid_()))
