
# 定义常量，或者作为参数传入
STATUS_FRAME_LEN = 18
SEG7_TO_HEX = {
    0x3F: "0",
    0x06: "1",
    0x5B: "2",
    0x4F: "3",
    0x66: "4",
    0x6D: "5",
    0x7D: "6",
    0x07: "7",
    0x7F: "8",
    0x6F: "9",
    0x77: "A",
    0x7C: "B",
    0x39: "C",
    0x5E: "D",
    0x79: "E",
    0x71: "F",
}

# Serial port and command placeholders. Set these from the application using this module,
# e.g. protocol.ser = serial.Serial(...)
ser = None
# STATUS_CMD should be a bytes object to request status from the device, e.g. b"\x01"
STATUS_CMD = b""

import threading

# lock used when accessing the serial port
serial_lock = threading.Lock()


def bytes_to_int_le(data):
    value = 0
    for index, byte in enumerate(data):
        value |= byte << (8 * index)
    return value


def bit_list(value, width):
    return [(value >> index) & 1 for index in range(width)]


def parse_seg_groups(seg_value):
    groups = []
    names = ["A", "B", "C", "D", "E", "F", "G", "DP", "CS1", "CS2"]

    for group_index in range(4):
        raw = (seg_value >> (group_index * 10)) & 0x3FF
        bits = bit_list(raw, 10)
        seg7_value = raw & 0x7F

        groups.append(
            {
                "name": f"SEG{group_index + 1}",
                "base_digit": group_index * 2,
                "raw": f"0x{raw:03X}",
                "decoded": SEG7_TO_HEX.get(seg7_value, "-"),
                "seg7_value": seg7_value,
                "cs1": bits[8],
                "cs2": bits[9],
                "signals": [
                    {"name": name, "value": bits[index]} for index, name in enumerate(names)
                ],
            }
        )

    return groups


def parse_status_frame(frame):
    if len(frame) != STATUS_FRAME_LEN:
        raise ValueError(f"Expected 18 bytes, got {len(frame)} bytes")

    seg_value = bytes_to_int_le(frame[0:5])
    key_value = frame[5]
    sw_value = bytes_to_int_le(frame[6:14])
    led_value = bytes_to_int_le(frame[14:18])

    return {
        "raw_hex": frame.hex(" "),
        "seg": {
            "raw": f"0x{seg_value:010X}",
            "groups": parse_seg_groups(seg_value),
        },
        "key": {
            "raw": f"0x{key_value:02X}",
            "bits": bit_list(key_value, 8),
            "valid_bits": bit_list(key_value, 3),
        },
        "sw": {
            "raw": f"0x{sw_value:016X}",
            "bits": bit_list(sw_value, 64),
            "valid_bits": bit_list(sw_value, 32),
        },
        "led": {
            "raw": f"0x{led_value:08X}",
            "bits": bit_list(led_value, 32),
        },
        "compat": {
            "sw_high_zero": (sw_value >> 32) == 0,
            "key_high_zero": (key_value >> 3) == 0,
        },
    }


def read_status_frame():
    with serial_lock:
        ser.reset_input_buffer()
        ser.write(STATUS_CMD)
        frame = ser.read(STATUS_FRAME_LEN)

        if len(frame) < STATUS_FRAME_LEN:
            frame += ser.read(STATUS_FRAME_LEN - len(frame))

    return frame


def normalize_hex_string(data):
    return data.replace("0x", "").replace("0X", "").replace(" ", "")


def build_write_command(target, index, value):
    target = str(target).lower()
    index = int(index)
    value = int(value)

    if value not in (0, 1):
        raise ValueError("value must be 0 or 1")

    if target == "sw":
        if not 0 <= index <= 31:
            raise ValueError("SW index must be 0..31")
        code = index + 1
    elif target == "key":
        if not 0 <= index <= 2:
            raise ValueError("KEY index must be 0..2")
        code = index + 65
    else:
        raise ValueError("target must be sw or key")

    return bytes([(value << 7) | code])
