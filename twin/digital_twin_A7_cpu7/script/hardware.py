import socket

SERVER_IP = '192.168.2.200' # 确保指向服务端机器的 IP
SERVER_PORT = 2003

# 保持你原有的常量定义，确保 Flask 逻辑正常引用
STATUS_CMD = b"\x80"
STATUS_FRAME_LEN = 18

def _tcp_request(data):
    try:
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            s.connect((SERVER_IP, SERVER_PORT))
            s.sendall(data)
            return s.recv(1024)
    except Exception as e:
        print(f"TCP 桥接失败: {e}")
        return b"\x00" * STATUS_FRAME_LEN

# 映射你原有的函数接口
def read_raw_frame():
    return _tcp_request(STATUS_CMD)

def send_data(data: bytes):
    _tcp_request(data)

def read_frame(cmd, length):
    # 这里直接发送 cmd，服务端会自动读取并返回
    return _tcp_request(cmd)