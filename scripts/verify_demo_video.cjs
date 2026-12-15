const fs = require("fs");
const path = require("path");

const root = path.resolve(__dirname, "..");
const videoPath = path.join(root, "video", "CPU7_七指令全流程演示_2026-09-10.webm");

function readVint(buffer, offset, keepMarker = false) {
  if (offset >= buffer.length) throw new Error("Unexpected end of WebM file");
  const first = buffer[offset];
  let mask = 0x80;
  let length = 1;
  while (length <= 8 && (first & mask) === 0) {
    mask >>= 1;
    length += 1;
  }
  if (length > 8 || offset + length > buffer.length) throw new Error("Invalid EBML variable integer");
  let value = keepMarker ? first : first & (mask - 1);
  for (let index = 1; index < length; index += 1) value = value * 256 + buffer[offset + index];
  const unknown = !keepMarker && value === 2 ** (7 * length) - 1;
  return { length, value, unknown };
}

function readElement(buffer, offset, limit = buffer.length) {
  const id = readVint(buffer, offset, true);
  const size = readVint(buffer, offset + id.length, false);
  const dataStart = offset + id.length + size.length;
  const dataEnd = size.unknown ? limit : Math.min(limit, dataStart + size.value);
  return { id: id.value, dataStart, dataEnd, next: dataEnd };
}

function unsignedValue(buffer, start, end) {
  let value = 0;
  for (let index = start; index < end; index += 1) value = value * 256 + buffer[index];
  return value;
}

function walk(buffer, start, end, visitor) {
  let offset = start;
  while (offset < end) {
    let element;
    try {
      element = readElement(buffer, offset, end);
    } catch {
      break;
    }
    visitor(element);
    if (element.next <= offset) break;
    offset = element.next;
  }
}

function findClusters(buffer) {
  const marker = Buffer.from([0x1f, 0x43, 0xb6, 0x75]);
  const positions = [];
  let offset = 0;
  while ((offset = buffer.indexOf(marker, offset)) >= 0) {
    try {
      const element = readElement(buffer, offset);
      if (buffer[element.dataStart] === 0xe7 || buffer.slice(element.dataStart, element.dataStart + 24).includes(0xe7)) positions.push(offset);
    } catch {
    }
    offset += marker.length;
  }
  return positions;
}

function parseWebm(buffer) {
  if (buffer.readUInt32BE(0) !== 0x1a45dfa3) throw new Error("Missing EBML header");
  const firstCluster = buffer.indexOf(Buffer.from([0x1f, 0x43, 0xb6, 0x75]));
  const headerEnd = firstCluster >= 0 ? firstCluster : Math.min(buffer.length, 65536);
  const headerText = buffer.subarray(0, headerEnd).toString("latin1");
  const codec = headerText.includes("V_VP9") ? "VP9" : headerText.includes("V_VP8") ? "VP8" : "unknown";
  let width = 0;
  let height = 0;
  let timecodeScale = 1_000_000;

  for (let index = 0; index < headerEnd - 3; index += 1) {
    const byte = buffer[index];
    if (byte !== 0xb0 && byte !== 0xba) continue;
    try {
      const element = readElement(buffer, index, headerEnd);
      const value = unsignedValue(buffer, element.dataStart, element.dataEnd);
      if (value >= 64 && value <= 8192) {
        if (byte === 0xb0 && !width) width = value;
        if (byte === 0xba && !height) height = value;
      }
    } catch {
    }
  }
  const scaleMarker = buffer.indexOf(Buffer.from([0x2a, 0xd7, 0xb1]));
  if (scaleMarker >= 0 && scaleMarker < headerEnd) {
    const element = readElement(buffer, scaleMarker, headerEnd);
    timecodeScale = unsignedValue(buffer, element.dataStart, element.dataEnd);
  }

  const clusterPositions = findClusters(buffer);
  let maximumTimecode = 0;
  let blockCount = 0;
  clusterPositions.forEach((position, index) => {
    const cluster = readElement(buffer, position, index + 1 < clusterPositions.length ? clusterPositions[index + 1] : buffer.length);
    const clusterLimit = index + 1 < clusterPositions.length ? Math.min(cluster.dataEnd, clusterPositions[index + 1]) : cluster.dataEnd;
    let clusterTimecode = 0;
    function readBlock(element) {
      const track = readVint(buffer, element.dataStart, false);
      const timeOffset = element.dataStart + track.length;
      if (timeOffset + 2 <= element.dataEnd) {
        const relative = buffer.readInt16BE(timeOffset);
        maximumTimecode = Math.max(maximumTimecode, clusterTimecode + relative);
        blockCount += 1;
      }
    }
    walk(buffer, cluster.dataStart, clusterLimit, (element) => {
      if (element.id === 0xe7) clusterTimecode = unsignedValue(buffer, element.dataStart, element.dataEnd);
      if (element.id === 0xa3 || element.id === 0xa1) readBlock(element);
      if (element.id === 0xa0) {
        walk(buffer, element.dataStart, element.dataEnd, (child) => {
          if (child.id === 0xa1) readBlock(child);
        });
      }
    });
  });

  return {
    container: "WebM/EBML",
    codec,
    width,
    height,
    estimatedDurationSeconds: Number(((maximumTimecode + 67) * timecodeScale / 1_000_000_000).toFixed(3)),
    clusters: clusterPositions.length,
    videoBlocks: blockCount,
  };
}

const buffer = fs.readFileSync(videoPath);
const metadata = parseWebm(buffer);
process.stdout.write(JSON.stringify({ fileSize: buffer.length, ...metadata }, null, 2));
