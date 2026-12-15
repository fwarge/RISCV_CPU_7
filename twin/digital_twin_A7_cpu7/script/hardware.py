import os
import socket

SERVER_IP = os.environ.get("TWIN_SERVER_IP", "192.168.2.200").strip() or "192.168.2.200" # 确保指向服务端机器的 IP
SERVER_PORT = int(os.environ.get("TWIN_SERVER_PORT", "2003"))
CONNECT_TIMEOUT_SECONDS = float(os.environ.get("TWIN_CONNECT_TIMEOUT", "3.0"))
READ_TIMEOUT_SECONDS = float(os.environ.get("TWIN_READ_TIMEOUT", "3.0"))

# 保持你原有的常量定义，确保 Flask 逻辑正常引用
STATUS_CMD = b"\x80"
STATUS_FRAME_LEN = 18

class TwinConnectionError(ConnectionError):
    pass


def get_connection_settings():
    return {
        "server_ip": SERVER_IP,
        "server_port": SERVER_PORT,
        "connect_timeout_seconds": CONNECT_TIMEOUT_SECONDS,
        "read_timeout_seconds": READ_TIMEOUT_SECONDS,
    }


def _recv_exact(sock, length):
    chunks = []
    received = 0

    while received < length:
        chunk = sock.recv(length - received)
        if not chunk:
            raise TwinConnectionError(
                f"数字孪生桥接返回不完整：期望 {length} 字节，实际 {received} 字节"
            )
        chunks.append(chunk)
        received += len(chunk)

    return b"".join(chunks)


def _tcp_request(data, response_length=0):
    try:
        with socket.create_connection(
            (SERVER_IP, SERVER_PORT), timeout=CONNECT_TIMEOUT_SECONDS
        ) as s:
            s.settimeout(READ_TIMEOUT_SECONDS)
            s.sendall(data)
            if response_length:
                return _recv_exact(s, response_length)
            return b""
    except TwinConnectionError:
        raise
    except (OSError, socket.timeout) as e:
        raise TwinConnectionError(
            f"无法连接数字孪生桥接 {SERVER_IP}:{SERVER_PORT}：{e}"
        ) from e

# 映射你原有的函数接口
def read_raw_frame():
    return _tcp_request(STATUS_CMD, STATUS_FRAME_LEN)

def send_data(data: bytes):
    _tcp_request(data)

def read_frame(cmd, length):
    # 这里直接发送 cmd，服务端会自动读取并返回
    return _tcp_request(cmd, length)
