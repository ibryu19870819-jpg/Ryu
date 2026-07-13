# GR Importer — 아이폰 네이티브 앱 설치 가이드

버튼 한 번으로 GR 카메라의 **새 사진만** 받아 **사진 앱에 바로 저장**하는
SwiftUI 앱입니다. 중복 방지(받은 기록 저장), RAW(DNG) 선택 수신,
전송 후 카메라 전원 끄기를 지원합니다.

> ⚠️ **먼저 알아둘 것**: 애플 정책상 iOS 앱 설치는 **맥의 Xcode를 통해서만**
> 가능합니다 (아이폰 단독 설치 불가). 맥이 없다면 이 폴더 상위의
> `iphone-guide.md`(단축어/a-Shell 방법)를 이용하세요.
> - 무료 Apple ID로 설치 가능하지만 **7일마다 재설치(재서명)** 필요
> - 유료 개발자 계정($99/년)이면 1년 유지 + TestFlight 배포 가능

## Xcode에서 프로젝트 만들기 (10분)

1. 맥에서 **Xcode** 설치 (앱스토어, 무료)
2. `File → New → Project → iOS → App`
   - Product Name: `GRImporter`
   - Interface: **SwiftUI**, Language: **Swift**
3. 새 프로젝트에 기본 생성된 `ContentView.swift`, `GRImporterApp.swift`를
   지우고, 이 폴더의 스위프트 파일 4개를 드래그해서 추가:
   - `GRImporterApp.swift`
   - `ContentView.swift`
   - `CameraAPI.swift`
   - `ImportManager.swift`

## Info 설정 (필수 3가지)

프로젝트 → 타깃 `GRImporter` → **Info** 탭에서 추가:

| 키 | 값 |
|---|---|
| `Privacy - Photo Library Additions Usage Description` | `가져온 사진을 사진 앱에 저장합니다.` |
| `Privacy - Local Network Usage Description` | `Wi-Fi로 연결된 GR 카메라에서 사진을 가져옵니다.` |
| `App Transport Security Settings → Allows Local Networking` | `YES` |

(카메라 API가 http라서 `NSAllowsLocalNetworking`이 꼭 필요합니다.)

## 아이폰에 설치

1. 아이폰을 맥에 케이블로 연결
2. Xcode 상단 기기 목록에서 내 아이폰 선택
3. `Signing & Capabilities` 탭 → Team에 본인 Apple ID 추가 (무료 가능)
4. ▶ 실행 — 아이폰에 앱이 설치됩니다
5. 최초 실행 시 아이폰에서 `설정 → 일반 → VPN 및 기기 관리 → 개발자 앱 신뢰`

## 사용법

1. 카메라 Wi-Fi 켜기 (메뉴 → 무선 LAN 켬)
2. 아이폰 설정 → Wi-Fi → `GR_XXXXXX` 연결
3. 앱 열고 **"새 사진 가져오기"** 탭
4. 처음 실행 때 "로컬 네트워크"와 "사진 추가" 권한을 허용

받은 사진은 곧바로 사진 앱에 들어가고, 다음 실행부터는 새 사진만 받습니다.
전체를 다시 받고 싶으면 오른쪽 위 메뉴 → "받은 기록 초기화".
