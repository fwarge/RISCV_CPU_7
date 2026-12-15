import socket
import unittest
from unittest.mock import MagicMock, patch

import hardware


class HardwareTest(unittest.TestCase):
    def make_socket(self):
        connection = MagicMock()
        connection.__enter__.return_value = connection
        connection.__exit__.return_value = False
        return connection

    @patch("hardware.socket.create_connection")
    def test_read_frame_collects_partial_tcp_reads(self, create_connection):
        connection = self.make_socket()
        connection.recv.side_effect = [b"\x01\x02", b"\x03\x04"]
        create_connection.return_value = connection

        frame = hardware.read_frame(b"\x80", 4)

        self.assertEqual(frame, b"\x01\x02\x03\x04")
        connection.sendall.assert_called_once_with(b"\x80")
        self.assertEqual(connection.recv.call_count, 2)

    def test_connection_settings_are_explicit(self):
        settings = hardware.get_connection_settings()

        self.assertEqual(settings["server_ip"], hardware.SERVER_IP)
        self.assertEqual(settings["server_port"], hardware.SERVER_PORT)
        self.assertEqual(
            settings["connect_timeout_seconds"], hardware.CONNECT_TIMEOUT_SECONDS
        )
        self.assertEqual(
            settings["read_timeout_seconds"], hardware.READ_TIMEOUT_SECONDS
        )

    @patch("hardware.socket.create_connection")
    def test_read_frame_rejects_incomplete_response(self, create_connection):
        connection = self.make_socket()
        connection.recv.side_effect = [b"\x01", b""]
        create_connection.return_value = connection

        with self.assertRaisesRegex(hardware.TwinConnectionError, "返回不完整"):
            hardware.read_frame(b"\x80", 2)

    @patch("hardware.socket.create_connection")
    def test_connection_failure_is_not_replaced_with_zero_frame(
        self, create_connection
    ):
        create_connection.side_effect = ConnectionRefusedError("refused")

        with self.assertRaisesRegex(hardware.TwinConnectionError, "无法连接"):
            hardware.read_raw_frame()

    @patch("hardware.socket.create_connection")
    def test_send_data_does_not_wait_for_status_frame(self, create_connection):
        connection = self.make_socket()
        create_connection.return_value = connection

        hardware.send_data(b"\x81")

        connection.sendall.assert_called_once_with(b"\x81")
        connection.recv.assert_not_called()

    @patch("hardware.socket.create_connection")
    def test_socket_timeout_is_reported(self, create_connection):
        connection = self.make_socket()
        connection.recv.side_effect = socket.timeout("timed out")
        create_connection.return_value = connection

        with self.assertRaisesRegex(hardware.TwinConnectionError, "无法连接"):
            hardware.read_raw_frame()


if __name__ == "__main__":
    unittest.main()
