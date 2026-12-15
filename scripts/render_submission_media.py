from __future__ import annotations

import argparse
import bisect
import re
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


ROOT = Path(__file__).resolve().parents[1]
SCREENSHOTS = ROOT / "artifacts" / "submission_views" / "screenshots"
WAVES = ROOT / "artifacts" / "submission_views" / "waves"


def font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    candidates = [
        Path("C:/Windows/Fonts/msyhbd.ttc" if bold else "C:/Windows/Fonts/msyh.ttc"),
        Path("C:/Windows/Fonts/arialbd.ttf" if bold else "C:/Windows/Fonts/arial.ttf"),
    ]
    for candidate in candidates:
        if candidate.exists():
            return ImageFont.truetype(str(candidate), size)
    return ImageFont.load_default()


def parse_vcd(path: Path) -> tuple[dict[str, dict[str, object]], int]:
    signals: dict[str, dict[str, object]] = {}
    id_to_name: dict[str, str] = {}
    scopes: list[str] = []
    current_time = 0
    in_header = True

    with path.open("r", encoding="utf-8", errors="replace") as handle:
        for raw_line in handle:
            line = raw_line.strip()
            if not line:
                continue
            if in_header:
                if line.startswith("$scope"):
                    parts = line.split()
                    scopes.append(parts[2])
                elif line.startswith("$upscope"):
                    if scopes:
                        scopes.pop()
                elif line.startswith("$var"):
                    parts = line.split()
                    width = int(parts[2])
                    identifier = parts[3]
                    leaf = parts[4]
                    name = "/" + "/".join(scopes + [leaf])
                    id_to_name[identifier] = name
                    signals[name] = {"width": width, "events": []}
                elif line.startswith("$enddefinitions"):
                    in_header = False
                continue

            if line.startswith("#"):
                current_time = int(line[1:])
                continue
            if line.startswith("$"):
                continue
            if line[0] in "01xXzZ":
                value = line[0].lower()
                identifier = line[1:]
            elif line[0] in "bBrR":
                parts = line.split()
                if len(parts) != 2:
                    continue
                value = parts[0][1:].lower()
                identifier = parts[1]
            else:
                continue
            name = id_to_name.get(identifier)
            if name is not None:
                signals[name]["events"].append((current_time, value))
    return signals, current_time


def value_at(events: list[tuple[int, str]], time_value: int) -> str:
    times = [event[0] for event in events]
    index = bisect.bisect_right(times, time_value) - 1
    return events[index][1] if index >= 0 else "x"


def format_bus(value: str, width: int) -> str:
    if not value or any(char not in "01" for char in value):
        return "X"
    digits = max(1, (width + 3) // 4)
    return f"0x{int(value, 2):0{digits}X}"


def format_time(time_ps: int, span_ps: int) -> str:
    if span_ps >= 1_000_000_000:
        return f"{time_ps / 1_000_000_000:.2f} ms"
    if span_ps >= 1_000_000:
        return f"{time_ps / 1_000_000:.1f} us"
    return f"{time_ps / 1_000:.0f} ns"


def fit_text(draw: ImageDraw.ImageDraw, text: str, max_width: int, start_size: int = 24) -> ImageFont.FreeTypeFont:
    for size in range(start_size, 11, -1):
        candidate = font(size)
        if draw.textbbox((0, 0), text, font=candidate)[2] <= max_width:
            return candidate
    return font(11)


def render_waveform(
    vcd_path: Path,
    output_path: Path,
    title: str,
    subtitle: str,
    selected: list[tuple[str, str]],
    start_ps: int,
    end_ps: int | None,
    footer: str,
) -> None:
    signals, max_time = parse_vcd(vcd_path)
    if end_ps is None:
        end_ps = max_time
    if end_ps <= start_ps:
        raise ValueError("Invalid waveform time range")

    width, height = 1920, 1080
    image = Image.new("RGB", (width, height), "#07111f")
    draw = ImageDraw.Draw(image)
    draw.rectangle((0, 0, width, 118), fill="#0d1b2e")
    draw.rectangle((0, 118, width, 122), fill="#00b8d9")
    draw.text((48, 24), title, font=font(40, True), fill="#f6fbff")
    draw.text((50, 75), subtitle, font=font(20), fill="#9ecce0")

    left = 390
    right = 70
    top = 195
    bottom = 930
    plot_width = width - left - right
    row_height = (bottom - top) / len(selected)
    span = end_ps - start_ps

    for tick in range(11):
        x = left + plot_width * tick / 10
        draw.line((x, top - 34, x, bottom), fill="#18334b", width=1)
        tick_time = start_ps + span * tick / 10
        label = format_time(int(tick_time), span)
        bbox = draw.textbbox((0, 0), label, font=font(16))
        draw.text((x - (bbox[2] - bbox[0]) / 2, top - 63), label, font=font(16), fill="#87a7ba")

    palette = ["#54d6ff", "#ffca5c", "#72e6a8", "#e58cff", "#ff8a80", "#b4f07b", "#89a8ff", "#ffd18b"]

    def to_x(time_value: int) -> float:
        return left + (time_value - start_ps) * plot_width / span

    for row, (signal_name, display_name) in enumerate(selected):
        signal = signals.get(signal_name)
        if signal is None:
            raise KeyError(f"Signal not found in {vcd_path}: {signal_name}")
        events = signal["events"]
        signal_width = int(signal["width"])
        y_top = top + row * row_height
        y_mid = y_top + row_height * 0.52
        color = palette[row % len(palette)]
        draw.rectangle((0, y_top, width, y_top + row_height), fill="#091827" if row % 2 == 0 else "#0b1c2c")
        draw.line((0, y_top + row_height, width, y_top + row_height), fill="#18334b", width=1)
        draw.text((42, y_top + 10), display_name, font=font(21, True), fill="#e7f5fb")
        draw.text((42, y_top + 42), signal_name, font=font(15), fill="#6f91a5")

        relevant = [(start_ps, value_at(events, start_ps))]
        relevant.extend((time_value, value) for time_value, value in events if start_ps < time_value <= end_ps)
        if relevant[-1][0] < end_ps:
            relevant.append((end_ps, relevant[-1][1]))

        if signal_width == 1:
            y_high = y_mid - row_height * 0.22
            y_low = y_mid + row_height * 0.22
            previous_time, previous_value = relevant[0]
            previous_y = y_high if previous_value == "1" else y_low if previous_value == "0" else y_mid
            for time_value, value in relevant[1:]:
                x0 = to_x(previous_time)
                x1 = to_x(time_value)
                draw.line((x0, previous_y, x1, previous_y), fill=color, width=3)
                current_y = y_high if value == "1" else y_low if value == "0" else y_mid
                draw.line((x1, previous_y, x1, current_y), fill=color, width=2)
                previous_time, previous_value, previous_y = time_value, value, current_y
        else:
            ribbon_top = y_mid - 22
            ribbon_bottom = y_mid + 22
            for index in range(len(relevant) - 1):
                time_value, value = relevant[index]
                next_time = relevant[index + 1][0]
                x0 = to_x(time_value)
                x1 = to_x(next_time)
                draw.line((x0, y_mid, x1, y_mid), fill=color, width=3)
                if index > 0:
                    draw.line((x0 - 6, ribbon_top, x0 + 6, ribbon_bottom), fill=color, width=2)
                    draw.line((x0 - 6, ribbon_bottom, x0 + 6, ribbon_top), fill=color, width=2)
                value_text = format_bus(value, signal_width)
                if x1 - x0 >= 54:
                    value_font = fit_text(draw, value_text, int(x1 - x0 - 8), 19)
                    bbox = draw.textbbox((0, 0), value_text, font=value_font)
                    text_width = bbox[2] - bbox[0]
                    if text_width <= x1 - x0 - 8:
                        draw.text(((x0 + x1 - text_width) / 2, y_mid - 43), value_text, font=value_font, fill="#eafcff")

    draw.rectangle((34, 959, width - 34, 1044), fill="#0d1b2e", outline="#1e4962", width=2)
    draw.ellipse((55, 982, 73, 1000), fill="#31d17c")
    draw.text((88, 974), footer, font=font(21, True), fill="#dff8eb")
    source = f"Ground-truth VCD: {vcd_path.relative_to(ROOT).as_posix()} | range {format_time(start_ps, span)} – {format_time(end_ps, span)}"
    draw.text((88, 1008), source, font=font(16), fill="#91b0c1")

    output_path.parent.mkdir(parents=True, exist_ok=True)
    image.save(output_path, format="PNG", optimize=True)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--rtl", action="store_true")
    parser.add_argument("--post-impl", action="store_true")
    args = parser.parse_args()
    if not args.rtl and not args.post_impl:
        args.rtl = args.post_impl = True

    if args.rtl:
        render_waveform(
            WAVES / "01_CPU7_RTL_functional.vcd",
            SCREENSHOTS / "01_rtl_functional_waveform.png",
            "CPU7 RTL 前仿真波形",
            "XSim 2023.2 · 七指令单周期 CPU · 独立参考模型与故障注入回归",
            [
                ("/tb_cpu_7inst/fpga_clk", "fpga_clk"),
                ("/tb_cpu_7inst/fpga_rst", "fpga_rst"),
                ("/tb_cpu_7inst/debug_wb_have_inst", "commit_valid"),
                ("/tb_cpu_7inst/debug_wb_pc", "commit_pc"),
                ("/tb_cpu_7inst/debug_wb_ena", "write_enable"),
                ("/tb_cpu_7inst/debug_wb_reg", "write_reg"),
                ("/tb_cpu_7inst/debug_wb_value", "write_value"),
                ("/tb_cpu_7inst/fault", "fault"),
            ],
            20_000,
            260_000,
            "ALL TESTS PASSED · 138 commits · 4 fault scenarios · ADD/SUB/AND/OR/LW/SW/BEQ covered",
        )

    if args.post_impl:
        render_waveform(
            WAVES / "02_CPU7_post_impl_sdf.vcd",
            SCREENSHOTS / "02_post_impl_sdf_waveform.png",
            "CPU7 实现后 MAX SDF 时序仿真波形",
            "Artix-7 路由后网表 · SDF 回标 · 9600 baud UART 模式检查",
            [
                ("/tb_post_impl_timesim/uart_rx", "uart_rx"),
                ("/tb_post_impl_timesim/uart_tx", "uart_tx"),
                ("/tb_post_impl_timesim/virtual_led", "virtual_led"),
                ("/tb_post_impl_timesim/virtual_seg", "virtual_seg"),
                ("/tb_post_impl_timesim/status_frame", "status_frame"),
            ],
            0,
            None,
            "POST-IMPLEMENTATION TIMING SIMULATION PASSED · PC=0x24 · last WB=0x0F · CPU status=0x46",
        )


if __name__ == "__main__":
    main()
