from flask import Flask, jsonify, render_template, request
import time

# 从我们拆分出来的模块中导入逻辑
from hardware import read_frame, send_data, STATUS_CMD, STATUS_FRAME_LEN
from protocol import parse_status_frame, build_write_command

app = Flask(__name__)

@app.route("/", methods=["GET"])
def index():
    # 注意：使用 render_template 需要 index.html 放在 /templates 文件夹下
    return render_template("index.html")

@app.route("/read", methods=["GET"])
def read():
    try:
        frame = read_frame(STATUS_CMD, STATUS_FRAME_LEN)
        parsed = parse_status_frame(frame)
        return jsonify({
            "success": True,
            "parsed": parsed,
            "updated_at": time.strftime("%Y-%m-%d %H:%M:%S"),
        })
    except Exception as e:
        return jsonify({"success": False, "error": str(e)})

@app.route("/write_state", methods=["POST"])
def write_state():
    try:
        payload = request.get_json(silent=True) or {}
        command = build_write_command(
            payload.get("target"),
            payload.get("index"),
            payload.get("value"),
        )
        send_data(command)
        return jsonify({
            "success": True,
            "sent_data": command.hex(),
            "command_desc": f"{payload.get('target', '').upper()}{int(payload.get('index'))}={int(payload.get('value'))}",
        })
    except Exception as e:
        return jsonify({"success": False, "error": str(e)})

if __name__ == "__main__":
    app.run(debug=True, use_reloader=False)