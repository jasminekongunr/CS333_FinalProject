# Unit test: testing the ability to add looks into the database

from tests.base_test import BaseTest


class TestAddLook(BaseTest):
    def test_add_look_not_logged_in(self):
        response = self.client.post("/add_look")
        self.assertEqual(response.status_code, 302)

    def test_add_look_missing_id(self):
        self.login_user()
        response = self.client.post("/add_look")
        self.assertEqual(response.status_code, 400)

    def test_add_new_look(self):
        self.login_user()
        self.cur.fetchone.side_effect = [None, (5,)]
        response = self.client.post(
            "/add_look", data={"looks_id": "2"}
        )
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.location, "/wishlist")
        self.conn.commit.assert_called_once()

    def test_add_first_look(self):
        self.login_user()
        self.cur.fetchone.side_effect = [None, (None,)]
        response = self.client.post(
            "/add_look", data={"looks_id": "2"}
        )
        self.assertEqual(response.status_code, 302)
        self.conn.commit.assert_called_once()

    def test_add_duplicate_look(self):
        self.login_user()
        self.cur.fetchone.return_value = (1, 1, 2)
        response = self.client.post(
            "/add_look", data={"looks_id": "2"}
        )
        self.assertEqual(response.status_code, 302)
        self.conn.commit.assert_not_called()