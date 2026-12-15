let selectedWriteValue = 1;
    let lastParsed = null;
    let refreshTimer = null;
    let reading = false;
    let segDigitCache = Array.from({ length: 8 }, (_, index) => ({
      name: `SEG${index}`,
      raw: "0x000",
      decoded: "-",
      signals: [
        { name: "A", value: 0 },
        { name: "B", value: 0 },
        { name: "C", value: 0 },
        { name: "D", value: 0 },
        { name: "E", value: 0 },
        { name: "F", value: 0 },
        { name: "G", value: 0 },
        { name: "DP", value: 0 },
      ],
      updatedBy: "-",
    }));

    const targetEl = document.getElementById("writeTarget");
    const indexEl = document.getElementById("writeIndex");
    const zeroEl = document.getElementById("writeZero");
    const oneEl = document.getElementById("writeOne");
    const writeStatusEl = document.getElementById("writeStatus");
    const intervalEl = document.getElementById("refreshInterval");
    const refreshMetaEl = document.getElementById("refreshMeta");

    targetEl.addEventListener("change", () => {
      if (targetEl.value === "key") {
        indexEl.max = 2;
        if (Number(indexEl.value) > 2) indexEl.value = 0;
      } else {
        indexEl.max = 31;
      }
    });

    zeroEl.addEventListener("click", () => setWriteValue(0));
    oneEl.addEventListener("click", () => setWriteValue(1));
    intervalEl.addEventListener("change", () => {
      updateRefreshText();
      scheduleRefresh();
    });

    function setWriteValue(value) {
      selectedWriteValue = value;
      zeroEl.classList.toggle("active", value === 0);
      oneEl.classList.toggle("active", value === 1);
    }

    function getRefreshIntervalMs() {
      return Number(intervalEl.value);
    }

    function updateRefreshText() {
      const seconds = getRefreshIntervalMs() / 1000;
      refreshMetaEl.textContent = `当前每 ${seconds} 秒自动读取一次。`;
    }

    function scheduleRefresh() {
      if (refreshTimer) clearTimeout(refreshTimer);
      refreshTimer = setTimeout(refresh, getRefreshIntervalMs());
    }

    function refreshNow() {
      if (refreshTimer) clearTimeout(refreshTimer);
      return refresh();
    }

  function bitCell(label, value, options = {}) {
    const { clickable = false, target = "default", index = 0 } = options;
    const tag = clickable ? "button" : "div";
    const action = clickable
      ? ` onclick="writeBit('${target}', ${index}, ${value ? 0 : 1})"`
      : "";
      
  // 核心修改：如果是 KEY，无论 value 是什么，都不添加 .on 或 .off
    // 这保证了按键永远不会处于“亮着”或“保持”的状态
    const stateClass = (target === 'key') ? "" : (value ? "on" : "off");

    const content = (target === 'led') 
        ? `<strong>${label}</strong>` 
        : `<strong>${label}</strong><div class="indicator"></div>`;

      return `
        <${tag} class="bit bit-${target} ${stateClass}" ${action}>
            ${content}
        </${tag}>
      `;
    }

    function renderBits(targetId, prefix, bits, options = {}) {
      const target = document.getElementById(targetId);
      target.innerHTML = bits.map((value, index) => bitCell(`${prefix}${index}`, value, {
        clickable: options.clickable,
        target: options.target,
        index,
      })).join("");
    }

    function signalValue(group, name) {
      const item = group.signals.find(signal => signal.name === name);
      return item ? item.value : 0;
    }

    function renderSevenDigit(group, index) {
      const names = ["A", "B", "C", "D", "E", "F", "G", "DP"];
      const classes = {
        A: "seg-a",
        B: "seg-b",
        C: "seg-c",
        D: "seg-d",
        E: "seg-e",
        F: "seg-f",
        G: "seg-g",
        DP: "seg-dp",
      };

      const segments = names.map(name => {
        const on = signalValue(group, name);
        return `<span class="segment ${classes[name]} ${on ? "on" : ""}"></span>`;
      }).join("");

      return `
        <div class="digit-card">
          <div class="digit-head">
            <strong>SEG${index}</strong>
            <span>${group.updatedBy}</span>
          </div>
          <div class="seven">${segments}</div>
          <div class="digit-value">${group.decoded}</div>
        </div>
      `;
    }

    function updateSegDigitCache(groups) {
      groups.forEach(group => {
        const digitData = {
          raw: group.raw,
          decoded: group.decoded,
          signals: group.signals.slice(0, 8),
        };

        if (group.cs1) {
          segDigitCache[group.base_digit] = {
            ...digitData,
            updatedBy: `${group.name} CS1`,
          };
        }

        if (group.cs2) {
          segDigitCache[group.base_digit + 1] = {
            ...digitData,
            updatedBy: `${group.name} CS2`,
          };
        }
      });
    }

    function renderSegDisplay(groups) {
      const target = document.getElementById("segDisplay");
      updateSegDigitCache(groups);
      const combined = segDigitCache.map(group => group.decoded).join("");
      document.getElementById("segDisplayMeta").textContent =
        `数字解析结果：${combined}。CS1 更新 SEG0/2/4/6，CS2 更新 SEG1/3/5/7。`;
      target.innerHTML = segDigitCache.map(renderSevenDigit).join("");
    }

    function renderSeg(groups) {
      const target = document.getElementById("segGrid");
      target.innerHTML = groups.map(group => {
        const signals = group.signals
          .map(signal => bitCell(signal.name, signal.value))
          .join("");

        return `
          <div class="seg-card">
            <div class="seg-title">
              <strong>${group.name}</strong>
              <span class="small">${group.raw} CS1=${group.cs1} CS2=${group.cs2}</span>
              <span class="decoded">${group.decoded}</span>
            </div>
            <div class="seg-signals">${signals}</div>
          </div>
        `;
      }).join("");
    }

    async function writeBit(target, index, value) {
      writeStatusEl.textContent = `正在写入 ${target.toUpperCase()}${index} = ${value}...`;

      try {
        const response = await fetch("/write_state", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ target, index, value }),
        });
        const data = await response.json();

        if (!data.success) {
          writeStatusEl.textContent = `写入失败：${data.error || "未知错误"}`;
          return;
        }

        writeStatusEl.textContent = `已发送 ${data.command_desc}，字节 0x${data.sent_data.toUpperCase()}`;
        await refreshNow();
      } catch (error) {
        writeStatusEl.textContent = `写入失败：${error}`;
      }
    }

    function sendManualWrite() {
      writeBit(targetEl.value, Number(indexEl.value), selectedWriteValue);
    }

    async function refresh() {
      if (reading) return;

      reading = true;
      const status = document.getElementById("status");

      try {
        const response = await fetch("/read", { cache: "no-store" });
        const data = await response.json();

        if (!data.success) {
          status.textContent = `读取失败：${data.error || "未知错误"}`;
          return;
        }

        const parsed = data.parsed;
        lastParsed = parsed;

        status.textContent = `已更新：${data.updated_at}，完整回读 ${data.frame_length} 字节`;
        document.getElementById("raw").textContent = parsed.raw_hex;
        document.getElementById("compat").innerHTML =
          `SW 高 32 位补 0：${parsed.compat.sw_high_zero ? "是" : "<span class='warning'>否</span>"}，` +
          `KEY 高 5 位补 0：${parsed.compat.key_high_zero ? "是" : "<span class='warning'>否</span>"}`;

        document.getElementById("swMeta").textContent = `${parsed.sw.raw}，A7 实际使用 SW0 到 SW31，点击格子可以翻转写入`;
        document.getElementById("keyMeta").textContent = `${parsed.key.raw}，A7 实际使用 KEY0 到 KEY2，点击格子可以翻转写入`;
        document.getElementById("ledMeta").textContent = parsed.led.raw;
        document.getElementById("segMeta").textContent = parsed.seg.raw;

        // 必须明确传入 target，否则 bitCell 函数里的逻辑会失效
        renderBits("swGrid", "SW", parsed.sw.valid_bits, { clickable: true, target: "sw" });
        renderBits("keyGrid", "KEY", parsed.key.valid_bits, { clickable: true, target: "key" });
        // 这里的 target: "led" 会自动触发 .bit-led 和 .indicator 的样式
        renderBits("ledGrid", "LED", parsed.led.bits, { clickable: false, target: "led" });
        renderSegDisplay(parsed.seg.groups);
        renderSeg(parsed.seg.groups);
      } catch (error) {
        status.textContent = `读取失败：${error}`;
      } finally {
        reading = false;
        scheduleRefresh();
      }
    }

    updateRefreshText();
    refresh();
