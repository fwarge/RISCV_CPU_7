const fs = require("fs");
const path = require("path");
const { chromium } = require("playwright");

const root = path.resolve(__dirname, "..");
const outputPath = path.join(root, "video", "CPU7_七指令全流程演示_2026-09-10.webm");

const slides = [
  {
    image: "video/evidence/final/00_official_task_overview.jpeg",
    title: "赛题与本轮完成边界",
    lines: ["RISC-V CPU 设计与应用", "本轮交付七条基础指令版本", "24 条扩充与 Trace 测试不纳入本轮"],
  },
  {
    image: "artifacts/submission_views/screenshots/01_rtl_functional_waveform.png",
    title: "RTL 前仿真波形",
    lines: ["XSim 2023.2 行为级仿真", "138 次指令提交", "4 个故障注入场景全部通过"],
  },
  {
    image: "video/evidence/final/01_cpu7_xsim_pass.png",
    title: "CPU 自检与覆盖率",
    lines: ["独立参考模型逐提交核对", "ADD / SUB / AND / OR / LW / SW / BEQ", "复位、x0、负偏移与分支双向覆盖"],
  },
  {
    image: "artifacts/submission_views/screenshots/03_vivado_synth_top_level_schematic.png",
    title: "综合后顶层结构",
    lines: ["CPU7 接入官方 Artix-7 数字孪生模板", "保留 UART、虚拟按键/开关、LED/数码管接口", "顶层、SoC 与 CPU 数据通路原理图均已导出"],
  },
  {
    image: "video/evidence/final/02_twin_wrapper_xsim_pass.png",
    title: "数字孪生封装功能仿真",
    lines: ["PC、最后写回值、CPU 状态模式通过", "完整 18 字节状态帧通过", "32 位 SW 镜像与 KEY0 复位通过"],
  },
  {
    image: "artifacts/submission_views/screenshots/04_vivado_routed_device_clean.png",
    title: "Artix-7 布局布线",
    lines: ["实现后设计已完成路由", "路由状态为 fully routed", "比特流与实现检查点已生成"],
  },
  {
    image: "artifacts/submission_views/screenshots/05_vivado_timing_summary.png",
    title: "实现后时序结果",
    lines: ["50 MHz 目标时钟", "WNS = 0.068 ns", "TNS = 0.000 ns，时序收敛"],
  },
  {
    image: "artifacts/submission_views/screenshots/02_post_impl_sdf_waveform.png",
    title: "实现后 MAX SDF 波形",
    lines: ["路由后网表与最大延迟 SDF 回标", "9600 baud UART 模式切换", "PC=0x24、last WB=0x0F、status=0x46"],
  },
  {
    image: "video/evidence/final/04_fpga_programming_success.png",
    title: "FPGA8 实际烧录",
    lines: ["官方自动烧录工具", "目标板卡烧录成功", "使用本轮生成的实现后比特流"],
  },
  {
    image: "video/evidence/final/05_remote_validation_record.png",
    title: "真板远程交互验证",
    lines: ["PC、最后写回值、CPU 状态", "SW 镜像", "KEY0 复位后重新运行"],
  },
  {
    image: "video/evidence/final/06_management_protocol_tests.png",
    title: "管理端与协议回归",
    lines: ["断线、短帧、超时与配置路径", "本地离线 15 项测试", "15 / 15 全部通过"],
  },
];

function mimeFor(filePath) {
  const ext = path.extname(filePath).toLowerCase();
  if (ext === ".jpg" || ext === ".jpeg") return "image/jpeg";
  return "image/png";
}

function asDataUrl(relativePath) {
  const absolutePath = path.join(root, relativePath);
  if (!fs.existsSync(absolutePath)) throw new Error(`Missing video source: ${absolutePath}`);
  return `data:${mimeFor(absolutePath)};base64,${fs.readFileSync(absolutePath).toString("base64")}`;
}

async function main() {
  if (fs.existsSync(outputPath)) throw new Error(`Refusing to overwrite existing video: ${outputPath}`);
  const payload = slides.map((slide) => ({ ...slide, dataUrl: asDataUrl(slide.image) }));
  const edgePath = "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe";
  if (!fs.existsSync(edgePath)) throw new Error(`Microsoft Edge was not found: ${edgePath}`);
  const browser = await chromium.launch({ headless: true, executablePath: edgePath });
  try {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    await page.setContent("<html><body style='margin:0;background:#06101c'><canvas id='c' width='1280' height='720'></canvas></body></html>");
    const base64 = await page.evaluate(async (items) => {
      const canvas = document.getElementById("c");
      const ctx = canvas.getContext("2d");
      const images = await Promise.all(items.map((item) => new Promise((resolve, reject) => {
        const image = new Image();
        image.onload = () => resolve(image);
        image.onerror = reject;
        image.src = item.dataUrl;
      })));
      const fps = 15;
      const secondsPerSlide = 4;
      const totalMs = items.length * secondsPerSlide * 1000;
      const stream = canvas.captureStream(fps);
      const preferred = ["video/webm;codecs=vp9", "video/webm;codecs=vp8", "video/webm"].find((type) => MediaRecorder.isTypeSupported(type));
      const recorder = new MediaRecorder(stream, { mimeType: preferred, videoBitsPerSecond: 4_000_000 });
      const chunks = [];
      recorder.ondataavailable = (event) => {
        if (event.data.size) chunks.push(event.data);
      };
      const stopped = new Promise((resolve) => recorder.onstop = resolve);
      recorder.start(1000);
      const started = performance.now();

      function cover(image, x, y, width, height) {
        const scale = Math.min(width / image.naturalWidth, height / image.naturalHeight);
        const drawWidth = image.naturalWidth * scale;
        const drawHeight = image.naturalHeight * scale;
        ctx.drawImage(image, x + (width - drawWidth) / 2, y + (height - drawHeight) / 2, drawWidth, drawHeight);
      }

      function drawFrame(elapsed) {
        const slideIndex = Math.min(items.length - 1, Math.floor(elapsed / (secondsPerSlide * 1000)));
        const local = (elapsed % (secondsPerSlide * 1000)) / 1000;
        const fade = Math.min(1, local * 2, (secondsPerSlide - local) * 2);
        const slide = items[slideIndex];
        const image = images[slideIndex];
        const gradient = ctx.createLinearGradient(0, 0, 1280, 720);
        gradient.addColorStop(0, "#06101c");
        gradient.addColorStop(1, "#10283a");
        ctx.fillStyle = gradient;
        ctx.fillRect(0, 0, 1280, 720);
        ctx.globalAlpha = Math.max(0.22, fade);
        ctx.fillStyle = "#0c1c2b";
        ctx.fillRect(28, 92, 866, 570);
        cover(image, 40, 104, 842, 546);
        ctx.globalAlpha = 1;
        ctx.fillStyle = "#0d2031";
        ctx.fillRect(914, 92, 338, 570);
        ctx.fillStyle = "#00b8d9";
        ctx.fillRect(0, 0, 1280, 8);
        ctx.fillRect(914, 92, 6, 570);
        ctx.fillStyle = "#f4fbff";
        ctx.font = "700 32px 'Microsoft YaHei', sans-serif";
        ctx.fillText(slide.title, 38, 58);
        ctx.fillStyle = "#7fa6bb";
        ctx.font = "18px 'Microsoft YaHei', sans-serif";
        ctx.fillText(`CPU7 七指令 RISC-V 数字孪生全流程演示  ·  ${slideIndex + 1}/${items.length}`, 720, 56);
        ctx.fillStyle = "#dff5ff";
        ctx.font = "700 25px 'Microsoft YaHei', sans-serif";
        ctx.fillText("本页要点", 948, 144);
        ctx.font = "21px 'Microsoft YaHei', sans-serif";
        slide.lines.forEach((line, index) => {
          ctx.fillStyle = "#37d49a";
          ctx.beginPath();
          ctx.arc(950, 203 + index * 84, 6, 0, Math.PI * 2);
          ctx.fill();
          ctx.fillStyle = "#e6f4fa";
          const words = line.match(/.{1,13}/g) || [line];
          words.forEach((word, wordIndex) => ctx.fillText(word, 970, 211 + index * 84 + wordIndex * 29));
        });
        ctx.fillStyle = "#153b4e";
        ctx.fillRect(948, 594, 270, 2);
        ctx.fillStyle = "#8fb2c3";
        ctx.font = "16px 'Microsoft YaHei', sans-serif";
        ctx.fillText("证据均来自本工程已保存产物", 948, 625);
        ctx.fillText("XSim / Vivado 2023.2 / FPGA8", 948, 650);
        ctx.fillStyle = "#18354a";
        ctx.fillRect(0, 704, 1280, 16);
        ctx.fillStyle = "#29c98c";
        ctx.fillRect(0, 704, 1280 * Math.min(1, elapsed / totalMs), 16);
      }

      while (performance.now() - started < totalMs) {
        drawFrame(performance.now() - started);
        await new Promise((resolve) => setTimeout(resolve, 1000 / fps));
      }
      drawFrame(totalMs - 1);
      await new Promise((resolve) => setTimeout(resolve, 250));
      recorder.stop();
      await stopped;
      stream.getTracks().forEach((track) => track.stop());
      const blob = new Blob(chunks, { type: preferred });
      const buffer = new Uint8Array(await blob.arrayBuffer());
      let binary = "";
      const chunkSize = 0x8000;
      for (let index = 0; index < buffer.length; index += chunkSize) {
        binary += String.fromCharCode(...buffer.subarray(index, index + chunkSize));
      }
      return btoa(binary);
    }, payload);
    fs.mkdirSync(path.dirname(outputPath), { recursive: true });
    fs.writeFileSync(outputPath, Buffer.from(base64, "base64"));
    process.stdout.write(`${outputPath}\n`);
  } finally {
    await browser.close();
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
