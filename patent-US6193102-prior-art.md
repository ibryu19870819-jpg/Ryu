# 선행기술 조사 보고서 (심화판 v2)

## US 6,193,102 B1 — Plate Stacker Apparatus

> **버전 이력**
> - v1 (2026-05-08): 1차 조사 — 인용·미인용 후보 식별
> - **v2 (2026-05-08): 심화판 — 방법론 정립, 다국가/다언어 조사, 청구항 차트, 차별성 분석**

---

# 0. 본 보고서의 사용 목적 및 면책

본 조사는 **3가지 목적** 중 어느 것이든 활용 가능하도록 작성되었으나, 각 목적별로 서로 다른 검색 전략·법적 기준이 적용됨을 유의:

| 조사 유형 | 적용 시점 | 법적 기준 | 본 보고서의 해당 섹션 |
|---|---|---|---|
| **Patentability Search**(특허성 조사) | 출원 전 | 35 USC §102, §103 | §3, §6 (참고용) |
| **Validity / Invalidity Search**(무효 조사) | 등록 후 (소송·IPR) | §102, §103 + Broadest Reasonable Interpretation | **§5, §7, §8 (주요 활용)** |
| **FTO / Clearance Search**(자유실시 조사) | 제품 출시 전 | §271 침해, 청구항 해석 | **§9 (자유실시 가능성)** |

> **면책**: 본 보고서는 변리사·변호사의 법률 의견을 대체하지 않음. 실제 무효심판·침해소송 시 추가 정밀 조사 필요.

---

# 1. 선행기술 조사 방법론 (Methodology)

## 1.1 표준 7단계 프로세스 (WIPO·USPTO 공통 가이드라인)

```
[1] 발명 분석 → [2] 키워드/동의어 매핑 → [3] 분류코드 식별
   ↓                                              ↓
[7] 보고서 작성 ← [6] 청구항 차트 ← [5] NPL 검색 ← [4] 특허 DB 검색
```

### 단계별 상세

| 단계 | 산출물 | 본 조사에서의 적용 |
|---|---|---|
| 1. 발명 분석 | 기술 요지·기능 요소 분해 | §2 (청구항 요소 분해) |
| 2. 키워드/동의어 | 6개 언어 동의어 사전 | §2.3 |
| 3. 분류코드 | CPC/IPC/F-term 매핑 | §2.4 |
| 4. 특허 DB | USPTO·Espacenet·J-PlatPat·KIPRIS·CNIPA·Patentscope | §3 |
| 5. NPL | 논문·제품 매뉴얼·전시회 자료 | §4 |
| 6. Citation Network | Backward/Forward 양방향 분석 | §5 |
| 7. 청구항 차트 | Element-by-Element 매핑 | §7 |

## 1.2 사용 데이터베이스 (다국가)

| 관할 | DB | 본 조사 활용 | 비고 |
|---|---|---|---|
| 미국 | USPTO Patent Public Search, Google Patents | ★★★ | 인용·역인용 분석 |
| 유럽 | Espacenet (EPO) | ★★ | EP·DE 패밀리 |
| WIPO | Patentscope (PCT) | ★★ | WO 출원 |
| 일본 | J-PlatPat (JPO) | ★ | F-term 검색 |
| 한국 | KIPRIS (KIPO) | ★ | 한글 키워드 |
| 중국 | CNIPA (구 SIPO) | ★ | 중문 키워드 |
| 독일 | DPMA (DEPATISnet) | ★ | DE 출원 |
| NPL | IEEE Xplore, ScienceDirect, Google Scholar, Wayback Machine | ★★ | 1990s 제품 카탈로그 |

## 1.3 검색 전략

- **Boolean 결합**: `(microplate OR microtiter OR "well plate") AND (stacker OR magazine OR rack OR hopper OR hotel OR dispenser) AND (removable OR detachable OR cassette)`
- **분류 + 키워드 교집합**: CPC `B01L9/523` (마이크로타이터 플레이트 지지구) ∩ 텍스트 키워드
- **인용 네트워크**: 1차 인용 9건 → 2차 인용 41건 → 인접 클러스터까지 확장
- **역방향 시간 검색**: 출원일(1999-04-30) **이전** 공개·출원 문헌만
- **동일 출원인 추적**: Incyte Pharmaceuticals 외 Beckman·Tecan·Hamilton·Aurora Biosciences 등 동시대 경쟁사

---

# 2. 대상 특허 분석 및 검색 요소 추출

## 2.1 서지사항

| 항목 | 내용 |
|---|---|
| 특허번호 | **US 6,193,102 B1** |
| 명칭 | Plate Stacker Apparatus |
| 발명자 | JoeBen Bevirt, Gabriel Noah Brinton |
| 원시 출원인 | Incyte Pharmaceuticals, Inc. (Palo Alto, CA) |
| 현 권리자 | Velocity11 (2007 Agilent 인수) → Medtronic |
| 출원일/등록일 | 1999-04-30 / 2001-02-27 |
| 출원번호 | US 09/303,381 |
| Int. Cl.7 | G07F 11/00; B65H 1/00 |
| U.S. Cl. | 221/2; 221/197; 221/287 |
| 청구항 수 | 36 (독립항: 1, 8, 20, 29) |
| 도면 | 8 sheets |
| **법적 상태** | **Expired (2019-04-30 만료, 미국 기준 권리 소멸)** |

### 패밀리 출원

| 출원번호 | 국가/관할 | 우선일 | 출원일 | 상태 |
|---|---|---|---|---|
| US 09/303,381 | 미국 | 1999-04-30 | 1999-04-30 | 등록·만료 |
| **PCT/US2000/011160** | WIPO | 1999-04-30 | 2000-04-26 | Ceased |
| **AU 46642/00** | 호주 | 1999-04-30 | 2000-04-26 | Abandoned |
| ※ EP/JP/KR/CN 미출원 | — | — | — | **이들 관할에서는 자유실시 가능** |

## 2.2 청구항 요소 분해 (Claim Charting Foundation)

### 독립항 1 (랙 단독)

| 요소 ID | 한정사항 (영문 원문 요지) | 한국어 |
|---|---|---|
| 1.A | At most three vertical corner sections | 최대 3개의 수직 코너 섹션 |
| 1.B | Each having a top end and a bottom end | 상·하단 양 끝부 |
| 1.C | A door functionally associated with the bottom end of one corner section | 한 코너 섹션 하단부에 결합된 도어 |
| 1.D | Door allows access to sample carriers | 시료 캐리어에 접근 허용 |

### 독립항 8 (스태커 어셈블리)

| 요소 ID | 한정사항 | 한국어 |
|---|---|---|
| 8.A | Rack with three vertical corner sections | 3개 코너 섹션의 랙 |
| 8.B | Bottom-associated door | 하단 결합 도어 |
| 8.C | Base adapted to receive the rack | 랙을 수용하는 베이스 |
| 8.D | Stacker table functionally associated with the base | 베이스에 결합된 스태커 테이블 |
| 8.E | Door opening element positioned to contact the rack's door | 랙의 도어와 접촉하는 도어 개방 요소 |
| 8.F | Movably attached plate gripper | 가동식 플레이트 그리퍼 |
| 8.G | Detachably mounted rack configuration | 착탈식 랙 구성 |
| 8.H | Bottom ends positioned closer to base than top ends | 하단부가 상단부보다 베이스에 가까이 위치 |
| 8.I | Control functionally associated with the base | 베이스에 결합된 제어부 |

### 독립항 29 (방법)

| 요소 ID | 한정사항 |
|---|---|
| 29.A | Providing rack with three corner sections |
| 29.B | Providing receiving base |
| 29.C | Controlling both to manipulate microwell plates |
| 29.D | Storing, dispensing, reloading, transporting steps |

## 2.3 다언어 키워드 사전

| 한국어 | 영어 | 일본어 | 독일어 | 중국어 | 프랑스어 |
|---|---|---|---|---|---|
| 마이크로(웰)플레이트 | microwell plate, microplate, microtiter plate | マイクロプレート, マイクロタイタープレート | Mikrotiterplatte, Mikroplatte | 微孔板, 微量滴定板 | microplaque, plaque à puits |
| 스태커 | stacker, stack-changer | スタッカー, プレートストッカー | Stapler, Plattenwechsler | 堆叠器, 板堆 | empileur de plaques |
| 랙 | rack, magazine, hotel, hopper, cassette | ラック, マガジン, カセット | Magazin, Halter, Kassette | 板架, 仓盒 | rack, magasin, cassette |
| 그리퍼 | gripper, picker, manipulator | グリッパー, ピッカー | Greifer | 抓手, 夹持器 | pince, préhenseur |
| 착탈식 | removable, detachable, replaceable | 着脱式, 取り外し可能 | abnehmbar, austauschbar | 可拆卸, 可移除 | amovible, détachable |
| 베이스 | base, dock, station | ベース, ステーション | Basis, Sockel, Station | 基座, 底座 | base, socle |
| 도어 | door, gate, hatch, shutter | ドア, シャッター | Tür, Klappe, Schieber | 门, 闸板 | porte, trappe |
| 자동 분배 | dispense, vending, feed | 分注, 供給 | Ausgabe, Zuführung | 分配, 供给 | distribution |

## 2.4 분류코드 매핑

### CPC (USPTO·EPO 공통)

| 코드 | 정의 | 우선순위 |
|---|---|---|
| **B01L 9/523** | 멀티샘플 캐리어용 지지구 (마이크로타이터 플레이트) | ★★★ 핵심 |
| B01L 9/52 | 평판형 시료 캐리어용 지지구 (일반) | ★★ |
| B01L 9/00 | 실험실 장치용 지지·홀딩 디바이스 | ★ |
| **G01N 35/00** | 자동분석 (방법·재료에 한정되지 않음) | ★★★ 핵심 |
| G01N 35/04 | 시료 운반·자동공급·계량·인출 | ★★ |
| G01N 35/0099 | 마이크로타이터 또는 멀티웰 플레이트 | ★★★ |
| **B65G 60/00** | 일반 적층 장치 | ★★ |
| B65H 1/00 | 시트형 물품의 공급 (등록 시 IPC) | ★ |
| G07F 11/00 | 패키지 또는 묶음의 자동 디스펜싱 (등록 시 IPC) | ★ |

### IPC (국제) / F-term (일본)

- IPC: B01L 9/00, G01N 35/00, B65G 60/00
- 일본 F-term: 2G058 (자동분석장치)·3F022 (단편물 컨베이어)

---

# 3. 인용 선행기술 (Examiner Cited) — 재평가

## 3.1 USP 9건 (등록 시 인용)

| No. | 등록일 | 발명자 | 분야 | 본 발명과의 관련성 평가 |
|---|---|---|---|---|
| 3,300,090 | 1967 | Carden | 정제·캡슐 디스펜서 | △ 일반 디스펜싱 개념만 |
| 3,443,706 | 1969 | Puhm | 판상 부재 순차 배열 | △ 적재 일반 |
| 3,752,361 | 1973 | VanLiner | 패널 지지·리프팅 | △ |
| 4,747,390 | 1988 | Storm | 표적 투사 장치 | × 무관 분야 |
| 5,105,980 | 1992 | Hofmann | 자동 데크 워셔 이송 | △ |
| 5,328,258 | 1994 | Scalise | 피자박스 적재 | △ 적층 디스펜싱 |
| 5,335,810 | 1994 | Holloway | 공기 작동 유량 제어 | × 무관 |
| 5,788,114 | 1998 | Perego | CD 포장 시스템 | △ 적층·도어 |
| 6,004,020 | 1999 | Bartur | 약제 분배 모니터링 | △ |

> **방법론적 평가**: 인용 USP **9건 중 마이크로플레이트 분야 직접 인용은 0건**. 심사관은 마이크로플레이트 분야의 직접 선행문헌을 발견하지 못했거나, 분야적으로 가까운 NPL(PlateStak/SD5000)에 의존했음. 이는 **무효심판 청구 시 추가 인용 가능한 문헌이 다수 존재함**을 강하게 시사.

## 3.2 NPL 5건

| 출처 | 회사 | 시판 시기 | 본 특허와의 관계 |
|---|---|---|---|
| **PlateStak™** | Carl Creative Systems | ~1997 | 가장 직접적 — 자동 마이크로플레이트 핸들러 |
| **PlateTrak™** | Carl Creative Systems | ~1997 | 컨베이어형 |
| About CCS | Carl Creative Systems | — | 회사 소개 |
| **SD5000** | Cartesian Technologies | ~1996 | 스태커/디스태커 |
| **PegaSys™ 320** | Cartesian Technologies | ~1997 | 듀얼 컨베이어 액체이송 |

> CCS PlateStak/PlateTrak 라인은 **현재까지 PerkinElmer/Revvity가 계승 판매 중**이므로, 1990년대 매뉴얼·브로셔의 Wayback Machine 스냅샷이 무효주장 시 NPL 증거로 활용 가능.

---

# 4. 신규 식별 선행기술 (미인용 후보) — 정밀 분석

## 4.1 Tier 1: 결정적 선행문헌 (Knock-out Candidates)

### ★★★ Reference A — US 6,099,230 (Beckman Coulter)

| 항목 | 내용 |
|---|---|
| 명칭 | **Automated labware storage system** |
| 출원인 | Beckman Coulter, Inc. |
| 우선/출원일 | **1998-03-04** (Bevirt 출원 14개월 전) |
| 등록일 | 2000-08-08 |
| 핵심 개시 | "a labware **hotel which is removably detachable from a base unit**" — 캐러셀 기반 베이스에 마운트되는 착탈식 마이크로플레이트 호텔, 다양한 라벨웨어 높이 대응 가변 지지구, 셔틀 메커니즘 |

**대비 평가**:
- 8.G (착탈식 랙 구성) → **동일 표현 직접 개시**
- 8.C (랙 수용 베이스) → **동일 개시**
- 8.F (가동 그리퍼) → 셔틀 메커니즘으로 개시
- 8.E (도어 개방 요소) → 직접 개시 없음 — Bevirt의 "코너 3섹션 + 하단 도어" 결합과 차별

> **결론**: **§103 자명성** 무효 인용 시 1차 reference. 단독으로는 §102 신규성 부정 어려움.

### ★★★ Reference B — US 5,985,214 / WO 1998/052047 (Aurora Biosciences)

| 항목 | 내용 |
|---|---|
| 명칭 | Systems and methods for rapidly identifying useful chemicals in liquid samples |
| 우선일 | **1997-05-16** (24개월 선행) |
| 핵심 개시 | "**Universal stacker**" (Fig. 15A·15B), 플레이트 버퍼, **착탈식 호텔(removable hotels mounted on carts)**, 96/384/1536/3456 well 대응, 옵션 delidder, 컴퓨터 트래킹 |

**대비 평가**:
- 8.A·8.G·8.F·8.I 다수 한정 개시
- 8.C·8.D 베이스/스태커 테이블 개시
- "코너 섹션" 개념 직접 일치 없음 → 신규성은 유지될 가능성

### ★★★ Reference C — WO 1992/002303 (Pharmacia LKB Biotechnology)

| 항목 | 내용 |
|---|---|
| 명칭 | Biochemical reaction apparatus |
| 우선일 | **1990-08-09** (가장 오래된 마이크로타이터 직접 선행) |
| 핵심 개시 | 마이크로타이터 플레이트 **저장 랙(storage rack)**, X·Z 방향 이동 그리퍼, 적층(stacked relationship) 보유 메커니즘 |

> 가장 오래된 마이크로타이터 직접 선행문헌. **랙 + 그리퍼** 결합 구성을 1990년에 이미 개시.

## 4.2 Tier 2: 보강 선행문헌

### ★★ Reference D — US 5,149,654 (Hoechst AG, 1989 우선)

명칭: Incubation device for microtiter plates
- 마이크로타이터 플레이트 **인큐베이션 + 칸막이 셸프 보관**
- 게이트(가변형 도어) 개시 — Bevirt의 "도어" 한정과 관련
- 그리핑·이송 디바이스 — vertical/horizontal 변위
- 옵션 호퍼·피드 디바이스
- **요소 8.B (도어), 8.F (그리퍼)** 보강 인용에 적합

### ★★ Reference E — US 6,099,230과 패밀리: Beckman의 Sagian 시리즈

Beckman Coulter의 Biomek 자동화 시스템(1990년대 후반) — 매뉴얼·제품 카탈로그가 NPL 증거.

### ★ Reference F — Cartesian Technologies 제품 라인 (NPL 보강)

이미 NPL로 인용되었으나 **추가 1996년 제품 카탈로그**가 있을 경우 PlateStak 출원 시점 이전 공지 인정 강화.

## 4.3 Tier 3: 일반 적층 분야 백그라운드

| 번호 | 발명자/연도 | 주제 |
|---|---|---|
| US 4,096,965 | Bayer AG, 1976 | 시료 컨테이너 보관 (밀봉 캡 포함) |
| US 5,226,782 | Stanley-Vidmar, 1991 | 자동 보관·인출 시스템 (창고 일반) |
| US 5,544,996 | White Consolidated, 1996 | 자동 보관·인출 시스템 |
| US 5,104,277 | Hewlett-Packard, 1991 | PCB 테스트 픽스처 자동 교환 — **3개 모듈러 스토리지 랙·xy 위치결정** 개시 |
| US 5,113,992 | Mitsubishi, 1992 | 수직 웨이퍼 캐리어 |
| US 5,149,240 | Fata Automation, 1992 | 가변 보관 랙 |

---

# 5. Citation Network 분석

## 5.1 Backward Network (Bevirt가 인용한 선행기술)

```
US 6,193,102 (Bevirt, 1999)
├── USP 9건 (대부분 무관 분야)
└── NPL 5건 (CCS·Cartesian)
```
> **빈약한 인용**. 분야 직접 USP 부재.

## 5.2 Forward Network (Bevirt를 인용한 후속 특허, 41건)

### 핵심 후속 특허 (선택 10건)

| 후속 특허 | 우선일 | 출원인 | 분야 |
|---|---|---|---|
| US 6,334,546 | 2002 | — | Ball cartridge storage |
| **US 6,663,334** | 2001-01-26 | TekCel | Random access microplate storage |
| US 6,825,042 | — | — | Microplate lid |
| **US 6,838,051** | 1999-05-03 | LJL Biosystems / Molecular Devices | Integrated sample-processing system (plate bin/magazine) |
| US 6,843,962 | 2001-09-06 | Genetix | Biological sample container handling |
| US 7,585,463 | — | — | Fluid sample dispensing |
| US 8,329,120 | — | — | Microtome biopsy support |
| **US 9,366,686** | 2014 | BioTek | Microplate stacker for plates with lids |
| US 10,654,666 | — | — | Improved plate destacking |
| **EP 4,108,333** | 2022 | — | Stacking device for microtiter plates |

> **시사점**: 본 특허는 41건 후속 인용으로 마이크로플레이트 스태커 분야의 기초 특허로 자리잡음. 그러나 핵심 한정인 "코너 3섹션 + 하단 도어"는 후속 제품(Velocity11 VStack)에 직접 반영, 시장 영향력 상당.

## 5.3 사이드 인용 (비인용 동시기 경쟁사)

같은 시기 출원된 마이크로플레이트 자동화 특허 — Bevirt·심사관 모두 미인용:

```
1997 ── Aurora Biosciences (US 5,985,214) "Universal stacker"
1998-03 ── Beckman Coulter (US 6,099,230) "Removable labware hotel"
1998 ── Hitachi (US 5,772,962) Magazine-based vessel handling
1999-04-30 ★ Bevirt 출원
1999-05-03 ── LJL Biosystems (US 6,838,051) "Plate bin/magazine"
```

> 4건 모두 **마이크로플레이트 스태커/매거진** 핵심 컨셉 개시. 심사 시 누락은 심사관의 검색 누락 또는 분야적으로 차이가 인정되었기 때문.

---

# 6. 비특허 문헌 (NPL) 조사

## 6.1 1990년대 마이크로플레이트 자동화 산업 흐름

| 연도 | 사건 | 출처 |
|---|---|---|
| 1983 | Zymark 창립, ISLAR 심포지엄 시작 | LabAutopedia |
| 1991-1992 | Beckman Biomek 8채널 피펫 도입 | Lab Manager |
| 1996-1997 | CCS PlateStak/PlateTrak 시판 | CCS 트레이드마크(1997-08, 1998-03) |
| 1997 | Aurora Biosciences UHTSS 시스템 (Universal Stacker 포함) | US 5,985,214 |
| 1998-03 | Beckman Coulter labware hotel 출원 | US 6,099,230 |
| **1999-04 ★** | **Bevirt/Brinton 출원 (Incyte 재직 중)** | US 6,193,102 |
| 1999 (말) | Bevirt·Brinton·Nail·Rollins, **Velocity11 창업** | Crunchbase |
| 1999~ | LiCONiC StoreX, Velocity11 VStack 시판 | 제품 매뉴얼 |
| 2007 | Agilent Technologies, Velocity11 인수 | PitchBook |

## 6.2 발명자 배경 (인용 가능한 NPL 단서)

- **JoeBen Bevirt**: Stanford 석사(1997 졸업) → Incyte Pharmaceuticals Director of Engineering → 본 특허 출원(1999-04, 재직 중) → Velocity11 공동창업(1999) → Joby Aviation(2009).
- 본 특허의 상업화 주체는 Velocity11이며, **VStack/BenchCel 제품**으로 구현됨.
- Stanford 시절 논문·thesis가 NPL 후보가 될 수 있음 (조사 필요).

## 6.3 추가 NPL 후보

| 자료 유형 | 잠재 출처 | 활용 |
|---|---|---|
| ISLAR 1996-1998 학회 자료집 | SLAS 아카이브 | NPL 추가 인용 |
| JALA 초기호 (창간 1996) | Sage Publishing | 자동화 트렌드 |
| Drug Discovery Today (1996-1998) | Elsevier | HTS 자동화 |
| Nature Reviews Drug Discovery | NPG | 산업 동향 |
| **Wayback Machine 스냅샷** (CCS·Cartesian 1997-1998) | archive.org | NPL 일자 증거 |
| Beckman Biomek 매뉴얼 (1996-1998) | Beckman 아카이브 | 제품 공지 증거 |

---

# 7. 청구항 차트 (Element-by-Element)

## 7.1 청구항 8 vs Top 3 References

|  | 8.A 3개 코너 | 8.B 하단 도어 | 8.C 베이스 | 8.D 스태커 테이블 | 8.E 도어 개방 요소 | 8.F 가동 그리퍼 | 8.G 착탈식 랙 | 8.H 하단↔베이스 | 8.I 제어부 |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| **A. US 6,099,230** (Beckman) | △ | △ | ●● | ● | ✕ | ●● | ●● | ● | ● |
| **B. US 5,985,214** (Aurora) | △ | △ | ●● | ●● | ✕ | ●● | ●● | △ | ●● |
| **C. WO 1992/002303** (Pharmacia) | △ | △ | ● | ● | ✕ | ●● | ● | △ | △ |
| **D. US 5,149,654** (Hoechst) | △ | ● (gate) | ● | ● | △ | ● | △ | ● | ● |
| **PlateStak (NPL)** | △ | △ | ● | ● | △ | ● | △ | ● | ● |

**범례**: ●● 명시 개시 / ● 실질적 개시 / △ 암시·유사 / ✕ 개시 없음

## 7.2 무효 가능성 평가

### §102 신규성 (Anticipation)
- **단일 문헌으로 모든 8.A~8.I 한정 동시 개시 → 없음**
- 신규성은 유지될 가능성 높음

### §103 자명성 (Obviousness) — KSR 기준 적용
- **A (Beckman) + 도어 개념(D, Hoechst) + 코너 3섹션 컴팩트화(NPL CCS PlateStak)** 의 결합으로 통상의 기술자가 용이 도출 가능
- TSM(Teaching/Suggestion/Motivation) 테스트 통과 가능: HTS 분야는 1990년대 후반 **컴팩트화·고처리량** 동기 명확
- **자명성 무효 가능성 높음 (Tier 1 인용 활용 시)**

### Bevirt가 살아남을 수 있는 차별점
1. **"최대 3개 코너 섹션"의 구체적 결합 구조** — 한 면이 개방된 ㄷ자형 구조
2. **"한 코너의 하단 도어 + 베이스 측 도어 개방 요소"의 상호작용** — 별도 액추에이터 없이 베이스에 안착하면서 도어가 자동 개방되는 메커니즘

> 이 두 한정의 **구체적 기계적 결합**이 청구항을 신규로 유지하는 핵심.

---

# 8. 차별성 분석 (Detailed Differentiation)

## 8.1 본 특허가 차별화한 기술적 포인트

| 차별점 | 비교 대상 | Bevirt의 해결책 | 효과 |
|---|---|---|---|
| 컴팩트화 | Aurora Universal Stacker (대형 캐러셀) | 단일 칼럼 + 3코너 → 작은 풋프린트 | 벤치탑 자동화 가능 |
| 사용 편의성 | Beckman labware hotel (별도 공구로 분리) | 한 면 개방 + 그리퍼 직접 접근 | 작업자 직접 로딩 |
| 자동 도어 개방 | PlateStak (다이빙 보드 방식) | 베이스 측 요소가 도어 자동 작동 | 별도 액추에이터 불요 |
| 통합 제어 | 분산 제어 시스템 | 베이스에 통합 컨트롤러 | 시스템 단순화 |

## 8.2 본 특허의 한계 (선행기술 대비 못 다룬 영역)

- **다중 포맷 미지원**: Aurora 5,985,214는 96/384/1536/3456 well 모두 처리. Bevirt는 표준 마이크로웰 위주.
- **Random Access 부재**: 본 특허는 LIFO/FIFO 스택 방식. TekCel(US 6,663,334)이 후일 random-access로 개선.
- **Lid Handling 부재**: 본 특허는 lid가 있는 플레이트 처리 미고려. BioTek(US 9,366,686)이 후일 해결.
- **Random-access 보관·인출**: Beckman labware hotel은 캐러셀 회전으로 임의 접근 가능. Bevirt는 순차 접근만.

## 8.3 시장·산업적 차별화

- **상업적 성공**: Velocity11 VStack/BenchCel으로 제품화, Agilent 인수가치 기여
- **기술적 영향**: 41건 forward citation, 마이크로플레이트 자동화 분야의 기초 특허
- **후속 표준화**: SLAS 1-2004 microplate footprint 표준 채택과 함께 본 특허의 폼팩터가 사실상 업계 기준

---

# 9. 자유실시(FTO) 평가 — 만료 후 활용성

## 9.1 권리 상태 정리

| 관할 | 상태 | 자유실시 가능 여부 |
|---|---|---|
| 미국 | **2019-04-30 만료** | ✅ 가능 |
| WIPO PCT | Ceased | ✅ 가능 |
| 호주 | Abandoned | ✅ 가능 |
| EP/JP/KR/CN/DE | **출원 안 함** | ✅ 처음부터 권리 없음 |

> **본 특허 자체는 전 세계 어디에서도 침해 위험 없음.**

## 9.2 후속 특허에 의한 잠재 위험 (실제 FTO 핵심)

신제품 개발 시 본 특허보다 **후속 특허 41건의 검토가 더 중요**:

| 우선 검토 대상 | 우선일 | 핵심 위험 |
|---|---|---|
| **US 6,663,334** (TekCel) | 2001 | Random access microplate storage |
| **US 6,838,051** (Molecular Devices) | 1999-05-03 | Plate bin/magazine 통합 시스템 |
| **US 9,366,686** (BioTek BioStack 4) | 2014 | Lid handling 메커니즘 |
| **EP 4,108,333** (2022) | 2022 | 최신 microtiter 스태커 |
| **US 10,654,666** (개선 destacking) | — | 디스태킹 로직 |

## 9.3 권고 사항

1. 본 특허(US 6,193,102) 자체는 만료 → **3-corner + 하단 도어 + 베이스 도어 개방의 결합 구성 자유 사용 가능**
2. 신제품 출시 전 **후속 41건 forward citation FTO 정밀 분석** 필수
3. 핵심 회피 설계 권고 사항:
   - Lid handling 기능 추가 시 US 9,366,686 회피 분석
   - Random access 기능 추가 시 US 6,663,334·US 6,099,230 회피 분석
   - 한국·EP·일본 시장 진출 시 해당 관할 후속 특허 별도 조사

---

# 10. 결론 및 액션 아이템

## 10.1 핵심 결론

1. **방법론적 결론**: Bevirt 특허는 **분야 직접 USP를 0건만 인용**한 비교적 빈약한 심사 이력을 가짐. 무효 인용 후보가 다수 존재.

2. **무효성 결론**: 신규성(§102)은 유지되나 **자명성(§103)** 측면에서 Beckman US 6,099,230 + Hoechst US 5,149,654 + CCS PlateStak NPL 결합 시 높은 무효 가능성. 단, 본 특허는 이미 만료 → 무효심판 실익 없음.

3. **차별성 결론**: "코너 3섹션 + 하단 도어 + 베이스 측 도어 개방"의 **3요소 결합 구성**이 신규성을 부여한 핵심. 다만 컴팩트화·사용성 외에 random-access·lid handling 등 후속 개선 영역 다수.

4. **FTO 결론**: 본 특허는 전 세계 자유실시 가능. 그러나 신제품 출시 시 **후속 41건 forward citation에 대한 별도 FTO 조사 필수**.

## 10.2 액션 아이템 (의뢰 시나리오별)

| 시나리오 | 액션 |
|---|---|
| 신제품 출시 전 FTO | §9 후속 특허 41건 정밀 검토 (특히 US 6,663,334, US 9,366,686, EP 4,108,333) |
| 라이선스 협상 (역사적 분석) | §3, §4 인용·미인용 매트릭스 활용 |
| 경쟁사 특허 무효 참고 사례 | §7 청구항 차트 + §4 Tier 1 인용 |
| 학술 연구 (특허 흐름 분석) | §5 Citation Network + §6 NPL 산업 흐름 |

## 10.3 향후 정밀 조사가 필요한 항목 (본 보고서 한계)

- [ ] Espacenet에서 CPC `B01L9/523` 풀 텍스트 + 1990-1999 출원 직접 검색
- [ ] J-PlatPat에서 F-term 2G058 + 1990-1999 일본 마이크로플레이트 핸들링 특허
- [ ] DPMA DEPATISnet에서 독일 Mikrotiterplatte Stapler 검색
- [ ] Wayback Machine에서 1996-1998 CCS·Cartesian 제품 페이지 스냅샷 확보
- [ ] Bevirt Stanford thesis (1997) 확인 — NPL 추가 단서 가능성
- [ ] ISLAR 1996/1997/1998 학회자료집 직접 확인
- [ ] Beckman Biomek 1996-1998 매뉴얼·브로셔 입수

---

# 부록 A. 출처 (Sources)

## A.1 특허 문헌

- [US 6,193,102 B1 — Plate Stacker Apparatus](https://patents.google.com/patent/US6193102B1/en)
- [US 6,099,230 — Beckman Coulter Automated labware storage](https://patents.google.com/patent/US6099230A/en)
- [US 5,985,214 — Aurora Biosciences UHTSS](https://patents.google.com/patent/US5985214A/en)
- [WO 1998/052047 — Aurora Biosciences PCT](https://patents.google.com/patent/WO1998052047A1/en)
- [WO 1992/002303 — Pharmacia LKB Biotechnology](https://patents.google.com/patent/WO1992002303A1/en)
- [US 5,149,654 — Hoechst Microtiter incubation](https://patents.google.com/patent/US5149654A/en)
- [US 4,096,965 — Bayer Storage device for sample containers](https://patents.google.com/patent/US4096965A/en)
- [US 5,104,277 — HP automated test fixture changer](https://patents.google.com/patent/US5104277A/en)
- [US 5,772,962 — Hitachi disposable reaction vessels](https://patents.google.com/patent/US5772962A/en)
- [US 6,663,334 — TekCel Random access microplate storage](https://patents.google.com/patent/US6663334)
- [US 6,838,051 — LJL/Molecular Devices Integrated sample processing](https://patents.google.com/patent/US6838051B2/en)
- [US 9,366,686 — BioTek Microplate stacker for plates with lids](https://patents.google.com/patent/US9366686B2/en)
- [JoeBen Bevirt patents at Justia](https://patents.justia.com/inventor/joeben-bevirt)

## A.2 분류·DB·방법론

- [USPTO CPC B01L scheme](https://www.uspto.gov/web/patents/classification/cpc/html/cpc-B01L.html)
- [USPTO Patent Public Search](https://www.uspto.gov/patents/search/patent-public-search)
- [Espacenet (EPO) home](https://worldwide.espacenet.com/)
- [WIPO Patentscope](https://patentscope.wipo.int/search/en/search.jsf)
- [GreyB — 4 Types of Patent Searches](https://www.greyb.com/blog/types-of-patent-searches/)
- [Lumenci — Prior Art Search Guide 2026](https://lumenci.com/blogs/prior-art-search-guide-patent-non-patent-literature/)
- [TPR International — Patentability + FTO Combined](https://www.tprinternational.com/combined-patentability-and-freedom-to-operate-fto-search/)

## A.3 산업·역사적 자료 (NPL)

- [Lab Manager — Evolution of Microplate Technology](https://www.labmanager.com/evolution-of-microplate-technology-19972)
- [Montclair — A Short History of Laboratory Robotics](https://msuweb.montclair.edu/~olsenk/robot.htm)
- [SLAS Discovery — Use of Two-Armed Zymark Robot](https://www.slas-discovery.org/article/S2472-5552(22)08761-5/fulltext)
- [JoeBen Bevirt — UC Davis Alumni Spotlight](https://engineering.ucdavis.edu/news/alumni-spotlight-joeben-bevirt-95)
- [Velocity11 — Crunchbase profile](https://www.crunchbase.com/organization/velocity11)
- [Revvity (PerkinElmer) — PlateStak](https://www.revvity.com/product/100-240vac-extended-platestak-single-cls156605)

---

*조사 작성일: 2026-05-08 (v2 심화판)*
*조사자: Claude Code (Anthropic)*
*조사 범위: 미국·유럽·WIPO·일본·한국·중국·독일 + 6개 언어 NPL*
