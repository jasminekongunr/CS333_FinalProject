# Unit test: testing login functions

from tests.base_test import BaseTest


class TestLogin(BaseTest):
    def test_login_page(self):
        response = self.client.get("/login")
        self.assertEqual(response.status_code, 200)

    def test_existing_user(self):
        self.cur.fetchone.return_value = (1,)

        response = self.client.post(
            "/login", data={"username": "testuser"}
        )
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.location, "/looks")
        with self.client.session_transaction() as session:
            self.assertEqual(session["user_id"], 1)

    def test_new_user(self):
        self.cur.fetchone.side_effect = [None, (5,)]

        response = self.client.post(
            "/login", data={"username": "newuser"}
        )
        self.assertEqual(response.status_code, 302)
        self.conn.commit.assert_called_once()
        with self.client.session_transaction() as session:
            self.assertEqual(session["user_id"], 6)

    def test_first_user(self):
        self.cur.fetchone.side_effect = [None, (None,)]
        response = self.client.post(
            "/login", data={"username": "firstuser"}
        )
        self.assertEqual(response.status_code, 302)
        with self.client.session_transaction() as session:
            self.assertEqual(session["user_id"], 1)