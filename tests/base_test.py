# Unit test: base test that all other unit tests depend on

import unittest
from unittest.mock import patch, Mock
import finalproject


class BaseTest(unittest.TestCase):
    def setUp(self):
        finalproject.app.config["TESTING"] = True
        finalproject.app.secret_key = "test_key"
        self.client = finalproject.app.test_client()

        # Mock database connection and cursor
        self.conn = Mock()
        self.cur = Mock()
        self.cur.fetchall.return_value = []
        self.conn_patch = patch("finalproject.conn", self.conn)
        self.cur_patch = patch("finalproject.cur", self.cur)
        self.conn_patch.start()
        self.cur_patch.start()

    def tearDown(self):
        self.conn_patch.stop()
        self.cur_patch.stop()

    # Simulate a logged-in user
    def login_user(self):
        with self.client.session_transaction() as session:
            session["user_id"] = 1
            session["username"] = "testuser"