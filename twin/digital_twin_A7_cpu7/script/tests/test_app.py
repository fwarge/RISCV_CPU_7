import unittest
from unittest.mock import patch

import app
from hardware import TwinConnectionError


class AppTest(unittest.TestCase):
    def setUp(self):
        app.app.config.update(TESTING=True)
        self.client = app.app.test_client()

    @patch("app.read_frame", return_value=bytes(18))
    def test_read_success(self, read_frame):
        response = self.client.get("/read")
        payload = response.get_json()

        self.assertTrue(payload["success"])
        self.assertEqual(payload["parsed"]["raw_hex"], " ".join(["00"] * 18))
        read_frame.assert_called_once_with(app.STATUS_CMD, app.STATUS_FRAME_LEN)

    @patch("app.read_frame")
    def test_read_connection_failure_is_visible(self, read_frame):
        read_frame.side_effect = TwinConnectionError("bridge offline")

        response = self.client.get("/read")
        payload = response.get_json()

        self.assertFalse(payload["success"])
        self.assertEqual(payload["error"], "bridge offline")

    @patch("app.send_data")
    def test_write_success(self, send_data):
        response = self.client.post(
            "/write_state", json={"target": "sw", "index": 0, "value": 1}
        )
        payload = response.get_json()

        self.assertTrue(payload["success"])
        self.assertEqual(payload["sent_data"], "81")
        send_data.assert_called_once_with(b"\x81")

    @patch("app.send_data")
    def test_write_connection_failure_is_visible(self, send_data):
        send_data.side_effect = TwinConnectionError("bridge offline")

        response = self.client.post(
            "/write_state", json={"target": "key", "index": 0, "value": 1}
        )
        payload = response.get_json()

        self.assertFalse(payload["success"])
        self.assertEqual(payload["error"], "bridge offline")

    def test_invalid_write_is_rejected(self):
        response = self.client.post(
            "/write_state", json={"target": "sw", "index": 32, "value": 1}
        )
        payload = response.get_json()

        self.assertFalse(payload["success"])
        self.assertIn("SW index must be 0..31", payload["error"])


if __name__ == "__main__":
    unittest.main()
