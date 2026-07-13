// ============================================================
// GR 사진 가져오기 — Scriptable용 (아이폰 단독 설치, 맥 불필요)
//
// 사용법:
//   1. 카메라 Wi-Fi 켜기 (메뉴 → 무선 LAN 켬)
//   2. 아이폰 설정 → Wi-Fi → GR_XXXXXX 연결
//   3. 이 스크립트 실행 (홈 화면 아이콘 탭)
//   → 새 사진만 골라서 "사진 앱"에 바로 저장됩니다.
//
// 한 번 받은 사진은 기억해두고 다시 받지 않습니다.
// ============================================================

// ---- 설정 (원하면 바꾸세요) ----
const INCLUDE_RAW = false      // true로 바꾸면 RAW(DNG)도 파일로 저장
const POWER_OFF_WHEN_DONE = false // true면 전송 후 카메라 전원 끄기
// --------------------------------

const BASE = "http://192.168.0.1"
const fm = FileManager.local()
const stateFile = fm.joinPath(fm.documentsDirectory(), "gr_downloaded.json")

function loadState() {
  if (fm.fileExists(stateFile)) {
    try { return new Set(JSON.parse(fm.readString(stateFile))) } catch (e) {}
  }
  return new Set()
}

function saveState(set) {
  fm.writeString(stateFile, JSON.stringify([...set]))
}

async function alert(title, message) {
  const a = new Alert()
  a.title = title
  a.message = message
  a.addAction("확인")
  await a.present()
}

async function getJSON(path, timeout) {
  const req = new Request(BASE + path)
  req.timeoutInterval = timeout
  return await req.loadJSON()
}

// 1) 카메라 연결 확인
let props
try {
  props = await getJSON("/v1/props", 5)
} catch (e) {
  await alert("카메라를 못 찾았어요",
    "카메라 Wi-Fi를 켜고,\n설정 → Wi-Fi에서 GR_XXXXXX에\n연결한 뒤 다시 실행하세요.")
  return
}

// 2) 사진 목록 가져오기
let list
try {
  list = await getJSON("/v1/photos", 30)
} catch (e) {
  await alert("목록을 못 불러왔어요", "카메라 연결을 확인하고 다시 실행해주세요.")
  return
}

const downloaded = loadState()
const todo = []
for (const dir of (list.dirs || [])) {
  for (const file of (dir.files || [])) {
    const key = dir.name + "/" + file
    if (downloaded.has(key)) continue
    const isRaw = file.toUpperCase().endsWith(".DNG")
    if (isRaw && !INCLUDE_RAW) continue
    todo.push({ dir: dir.name, file: file, key: key, isRaw: isRaw })
  }
}

if (todo.length === 0) {
  await alert("새 사진 없음", "카메라의 사진은 이미 전부 받았어요. 📸\n(" + (props.model || "GR") + ")")
  return
}

// 3) 시작 확인
const start = new Alert()
start.title = (props.model || "GR") + " 연결됨"
start.message = "새 사진 " + todo.length + "장을 사진 앱에 저장할까요?"
start.addAction("가져오기")
start.addCancelAction("취소")
if (await start.present() === -1) return

// 4) 다운로드 → 사진 앱 저장
let ok = 0, fail = 0
for (const item of todo) {
  const url = BASE + "/v1/photos/" + item.dir + "/" + item.file
  try {
    const req = new Request(url)
    req.timeoutInterval = 120
    if (item.isRaw) {
      // RAW는 사진 앱 대신 파일로 저장 (파일 앱 → Scriptable → GR-RAW)
      const data = await req.load()
      const rawDir = fm.joinPath(fm.documentsDirectory(), "GR-RAW")
      if (!fm.fileExists(rawDir)) fm.createDirectory(rawDir, true)
      fm.write(fm.joinPath(rawDir, item.file), data)
    } else {
      const img = await req.loadImage()
      if (img == null) throw new Error("이미지 아님")
      Photos.save(img)
    }
    downloaded.add(item.key)
    saveState(downloaded)  // 한 장마다 기록 → 중간에 끊겨도 이어받기
    ok++
  } catch (e) {
    fail++
  }
}

// 5) 카메라 전원 끄기 (옵션)
if (POWER_OFF_WHEN_DONE && fail === 0) {
  try {
    const req = new Request(BASE + "/v1/device/finish")
    req.method = "POST"
    req.body = ""
    await req.load()
  } catch (e) {}
}

await alert("완료 ✅",
  ok + "장을 사진 앱에 저장했어요." + (fail > 0 ? "\n(" + fail + "장 실패 — 다시 실행하면 이어받아요)" : ""))
