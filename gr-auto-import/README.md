# GR 사진 자동 가져오기 (gr_import.py)

리코 GR 카메라(GR II / GR III / GR IIIx / GR IV)에서 **새 사진만 골라 자동으로
내려받는** 도구입니다. GR WORLD / Image Sync 앱이 내부적으로 쓰는 카메라의
Wi-Fi HTTP API를 직접 사용하기 때문에, 앱을 열고 한 장씩 고를 필요가 없습니다.

- 파이썬 표준 라이브러리만 사용 — **설치할 게 없습니다** (Python 3.8+만 있으면 됨)
- 한 번 받은 사진은 기록해두고 다시 받지 않음 (중간에 끊겨도 이어받기 가능)
- 기본은 JPG만, `--raw` 옵션으로 RAW(DNG)도 수신
- `--watch` 모드: 켜두면 카메라가 Wi-Fi에 잡힐 때마다 알아서 새 사진을 가져옴
- `--power-off`: 전송 끝나면 카메라 전원을 자동으로 꺼서 배터리 절약

## 사용법

1. **카메라 Wi-Fi 켜기** — GR III/IIIx: 십자키(재생 옆) Fn 설정에 따라 다르지만
   기본은 `메뉴 → 무선 LAN 켬` 또는 무선 버튼 길게 누르기. 화면에
   `GR_XXXXXX` 같은 네트워크 이름과 비밀번호가 표시됩니다.
2. **컴퓨터를 그 Wi-Fi에 연결** — 카메라가 만든 `GR_XXXXXX` 네트워크에 접속.
3. **실행:**

```bash
# 기본: 새 JPG를 ~/Pictures/GR 폴더로 전부 가져오기
python3 gr_import.py

# 저장 위치 지정
python3 gr_import.py ~/Desktop/GR사진

# RAW(DNG)까지 + 끝나면 카메라 전원 끄기
python3 gr_import.py --raw --power-off

# 자동 감시 모드: 켜두면 카메라가 연결될 때마다 자동 수신
python3 gr_import.py --watch

# 원본 대신 리사이즈 JPG로 빠르게 받기 (SNS 업로드용)
python3 gr_import.py --size view
```

## 완전 자동화 (컴퓨터가 알아서 받게 하기)

`--watch` 모드를 로그인 시 자동 실행에 걸어두면, 카메라 Wi-Fi에 연결되는
순간마다 새 사진이 자동으로 들어옵니다.

- **macOS**: `시스템 설정 → 일반 → 로그인 항목`에 아래 내용으로 만든 `.command`
  파일 추가:
  ```bash
  python3 /경로/gr_import.py --watch --power-off
  ```
- **Windows**: 작업 스케줄러에서 "로그온할 때" 트리거로
  `pythonw.exe C:\경로\gr_import.py --watch` 등록.

## 아이폰에서 쓰고 싶다면

iOS는 앱이 다른 앱(GR WORLD)을 조종하는 걸 막기 때문에 이 스크립트를 폰에서
그대로 완전 자동으로 돌리긴 어렵습니다. 대신:

- **a-Shell** (무료, 앱스토어) 설치 → 이 스크립트를 넣고 카메라 Wi-Fi 연결 후
  `python3 gr_import.py ~/Documents/GR` 실행 — 한 줄로 전부 수신됩니다.
- 또는 **Image Sync(GR Linker)** 앱의 `자동 이미지 전송` 설정을 켜면 촬영분이
  자동 전송 예약됩니다.
- **단축어(Shortcuts) 자동화**: `자동화 → Wi-Fi → GR_XXXXXX에 연결될 때 →
  GR WORLD(또는 a-Shell) 열기`를 만들어두면 카메라 Wi-Fi에 붙는 순간 앱이
  자동으로 열립니다.

## 동작 원리

카메라가 Wi-Fi 모드일 때 `http://192.168.0.1`에 여는 HTTP API를 사용합니다.

| 엔드포인트 | 용도 |
|---|---|
| `GET /v1/props` | 카메라 모델·배터리 확인 (연결 감지) |
| `GET /v1/photos` | 폴더별 사진 목록 |
| `GET /v1/photos/<폴더>/<파일>` | 사진 다운로드 (`?size=view/thumb` 지원) |
| `POST /v1/device/finish` | 카메라 전원 끄기 |

받은 파일 목록은 저장 폴더의 `.gr_import_state.json`에 기록됩니다. 이 파일을
지우면 전체를 다시 받습니다.
