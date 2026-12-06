# Unit test: testing the designer functions

from tests.base_test import BaseTest


class TestDesigner(BaseTest):
    def test_designer_exists(self):
        self.cur.fetchone.return_value = (
            "John", "Smith", 1970, 1995, 2025
        )
        response = self.client.get("/designer/1")
        self.assertEqual(response.status_code, 200)

    def test_designer_not_found(self):
        self.cur.fetchone.return_value = None
        response = self.client.get("/designer/999")
        self.assertEqual(response.status_code, 404)