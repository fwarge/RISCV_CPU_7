import unittest

from protocol import build_write_command, parse_status_frame


class ProtocolTest(unittest.TestCase):
    def test_build_write_command_boundaries(self):
        self.assertEqual(build_write_command("sw", 0, 0), b"\x01")
        self.assertEqual(build_write_command("sw", 31, 1), b"\xA0")
        self.assertEqual(build_write_command("key", 0, 0), b"\x41")
        self.assertEqual(build_write_command("key", 2, 1), b"\xC3")

    def test_parse_status_frame(self):
        frame = (
            bytes.fromhex("3f 01 00 00 00")
            + bytes.fromhex("05")
            + bytes.fromhex("03 00 00 00 00 00 00 00")
            + bytes.fromhex("05 00 00 80")
        )

        parsed = parse_status_frame(frame)

        self.assertEqual(parsed["seg"]["raw"], "0x000000013F")
        self.assertEqual(parsed["key"]["valid_bits"], [1, 0, 1])
        self.assertEqual(parsed["sw"]["valid_bits"][:4], [1, 1, 0, 0])
        self.assertEqual(parsed["led"]["raw"], "0x80000005")
        self.assertTrue(parsed["compat"]["sw_high_zero"])
        self.assertTrue(parsed["compat"]["key_high_zero"])

    def test_parse_rejects_wrong_frame_length(self):
        with self.assertRaisesRegex(ValueError, "Expected 18 bytes"):
            parse_status_frame(bytes(17))


if __name__ == "__main__":
    unittest.main()
