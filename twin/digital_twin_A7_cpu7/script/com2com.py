import socket

# 连接到你运行转发脚本的那台电脑
# 如果在同一台电脑，IP 用 '127.0.0.1'
client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(('192.168.2.200', 2003))

# 发送数据 (例如 FPGA 需要的 Hex 指令)
cmd = bytes([0x01, 0x03, 0x00, 0x01]) 
client.sendall(cmd)

# 等待 FPGA 回复
# 注意：这里接收的是 FPGA 回传的原始字节流
response = client.recv(1024) 
print(f"收到 FPGA 回复: {response.hex()}")

client.close()