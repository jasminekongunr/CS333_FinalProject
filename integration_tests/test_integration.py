# Integration tests

import unittest
import os
import finalproject


class TestIntegration(unittest.TestCase):

    def setUp(self):
        # Make sure we only connect to the test database
        if os.getenv("DB_NAME") != "final_test":
            raise RuntimeError("Must use final_test database")
        finalproject.app.config["TESTING"] = True
        finalproject.app.secret_key = "test_key"
        self.client = finalproject.app.test_client()
        finalproject.connect_db()
        self.conn = finalproject.conn
        self.cur = finalproject.cur
        self.cur.execute("SELECT current_database()")
        if self.cur.fetchone()[0] != "final_test":
            self.conn.close()
            raise RuntimeError("Connected to the wrong database")
        # Clear previous testing data
        self.cur.execute("DELETE FROM user_looks")
        self.cur.execute("DELETE FROM users")
        self.conn.commit()

    def tearDown(self):
        # Remove data created during testing
        self.conn.rollback()
        self.cur.execute("DELETE FROM user_looks")
        self.cur.execute("DELETE FROM users")
        self.conn.commit()
        self.cur.close()
        self.conn.close()

    def login_user(self):
        self.client.post("/login", data={
            "username": "integration_user"
        })

    # Test 1: User Login
    def test_user_login(self):
        response = self.client.post("/login", data={
            "username": "integration_user"
        })
        self.assertEqual(response.status_code, 302)
        # Verify user was inserted into PostgreSQL
        self.cur.execute(
            "SELECT user_id FROM users WHERE username = %s",
            ("integration_user",)
        )
        user = self.cur.fetchone()
        self.assertIsNotNone(user)
        # Verify the correct user is stored in the session
        with self.client.session_transaction() as session:
            self.assertEqual(session["user_id"], user[0])
        # Log out and log back in as an existing user
        self.client.get("/logout")
        self.login_user()
        with self.client.session_transaction() as session:
            self.assertEqual(session["user_id"], user[0])
        # Make sure a duplicate user was not created
        self.cur.execute(
            "SELECT COUNT(*) FROM users WHERE username = %s",
            ("integration_user",)
        )
        self.assertEqual(self.cur.fetchone()[0], 1)

    # Test 2: Viewing Runway Looks
    def test_view_looks(self):
        self.login_user()
        response = self.client.get("/looks")
        self.assertEqual(response.status_code, 200)
        self.assertIn(b"Demeulemeester", response.data)
        self.assertIn(b"Gallici", response.data)
        self.assertIn(b"look1.webp", response.data)
        self.assertIn(b"look30.webp", response.data)

    # Test 3: Searching Runway Looks
    def test_search_looks(self):
        self.login_user()
        response = self.client.post("/looks", data={
            "search": "Demeulemeester"
        })
        self.assertEqual(response.status_code, 200)
        self.assertIn(b"Demeulemeester", response.data)
        self.assertIn(b"look1.webp", response.data)
        # Unrelated looks should not be displayed
        self.assertNotIn(b"look30.webp", response.data)

    # Test 4: Adding to Wishlist
    def test_add_to_wishlist(self):
        self.login_user()
        response = self.client.post("/add_look", data={
            "looks_id": "1"
        })
        self.assertEqual(response.status_code, 302)
        with self.client.session_transaction() as session:
            user_id = session["user_id"]
        # Verify the look was inserted into PostgreSQL
        self.cur.execute(
            "SELECT looks_id FROM user_looks WHERE user_id = %s",
            (user_id,)
        )
        self.assertEqual(self.cur.fetchone()[0], 1)

    # Test 5: Viewing Wishlist
    def test_view_wishlist(self):
        self.login_user()
        self.client.post("/add_look", data={
            "looks_id": "1"
        })
        self.client.post("/add_look", data={
            "looks_id": "2"
        })
        response = self.client.get("/wishlist")
        self.assertEqual(response.status_code, 200)
        # Verify saved looks are displayed
        self.assertIn(b"look1.webp", response.data)
        self.assertIn(b"look2.webp", response.data)
        # Verify unsaved looks are not displayed
        self.assertNotIn(b"look30.webp", response.data)


if __name__ == "__main__":
    unittest.main()