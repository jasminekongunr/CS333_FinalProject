# Unit test: testing the log out function

from tests.base_test import BaseTest


class TestLogout(BaseTest):

    def test_logout(self):
        self.login_user()
        response = self.client.get("/logout")
        self.assertEqual(response.status_code, 302)
        with self.client.session_transaction() as session:
            self.assertNotIn("user_id", session)
            self.assertNotIn("username", session)