import os
import socket

# 连接到你运行转发脚本的那台电脑
# 如果在同一台电脑，IP 用 '127.0.0.1'
server_ip = os.environ.get("TWIN_SERVER_IP", "192.168.2.200").strip() or "192.168.2.200"
server_port = int(os.environ.get("TWIN_SERVER_PORT", "2003"))
connect_timeout = float(os.environ.get("TWIN_CONNECT_TIMEOUT", "3.0"))

client = socket.create_connection((server_ip, server_port), timeout=connect_timeout)

# 发送数据 (例如 FPGA 需要的 Hex 指令)
cmd = bytes([0x01, 0x03, 0x00, 0x01]) 
client.sendall(cmd)

# 等待 FPGA 回复
# 注意：这里接收的是 FPGA 回传的原始字节流
response = client.recv(1024) 
print(f"收到 FPGA 回复: {response.hex()}")

client.close()
