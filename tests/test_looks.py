# Unit test: testing the looks functions

from tests.base_test import BaseTest


class TestLooks(BaseTest):
    def test_looks_not_logged_in(self):
        response = self.client.get("/looks")
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.location, "/login")

    def test_looks_logged_in(self):
        self.login_user()
        response = self.client.get("/looks")
        self.assertEqual(response.status_code, 200)

    def test_search_looks(self):
        self.login_user()
        response = self.client.post(
            "/looks", data={"search": "black"}
        )
        self.assertEqual(response.status_code, 200)
        self.cur.execute.assert_called_once()

    def test_demo_failure(self):
        self.assertEqual(1,2)
