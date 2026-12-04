<div align="center">

# 🛗 모시응 · 에스컬레이터 음성 점검 앱

**장갑 낀 채 말하면, 인터넷 없이 점검표 기록부터 보고서까지**

한성대학교 모바일시스템응용프로젝트 · N분반 2팀 **온마음** · 산학협력 마음AI

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white)
![Orange Pi](https://img.shields.io/badge/On--Device-Orange%20Pi%205%20Plus-FF6F00?style=flat-square)
![Offline](https://img.shields.io/badge/Internet-Not%20required-2563EB?style=flat-square)

</div>

---

## 📌 프로젝트 소개

에스컬레이터 점검 기사는 기름 묻은 안전장갑을 낀 채 지하 기계실에서 일합니다. 종이에 적기 어렵고, 사무실로 돌아가 같은 내용을 다시 입력하며, 항목마다 점검 주기가 달라 빠뜨리기 쉽습니다. 기계실은 인터넷도 잘 되지 않습니다.

**모시응**은 기사가 말로 점검 결과를 남기면, 휴대용 온디바이스 보드(Orange Pi 5 Plus)의 AI가 **법정 점검표 항목·위치·판정으로 기록**하고 **보고서까지 자동으로 만드는** 시스템입니다. 받아쓰기(STT), 기록(LLM), 판정, 저장, 안내 음성(TTS)이 모두 보드 안에서 처리되어 **인터넷 없이 동작**합니다.

이 저장소는 점검 기사가 쓰는 **Flutter 안드로이드 앱**입니다. 보드 서버는 [edge-server](https://github.com/onmaeum-team/edge-server) 저장소에 있습니다.

```
"아래쪽 핸드레일 인입구 스위치 눌러도 반응이 없어"
        ↓  (보드에서 약 4초)
3.6.12 손잡이 인입구 장치 · 하부 · 부적합 · 특기사항: 인입구 스위치 미작동
```

## 👥 팀 소개

| 이름 | 역할 | 담당 |
| --- | --- | --- |
| 정래원 (팀장) | 로직 · 통합 | 점검 로직·데이터, 보드 네트워크·자동 실행, 아키텍처 설계서 |
| 박나현 | 앱 · UX | Flutter 앱 원작성, 화면·사용자 경험, 배포·통합 가이드 |
| 임창수 | 온디바이스 AI | LLM·STT 학습, 양자화·보드 이식·실측, 모델 설계·테스트 문서 |
| 조해리 | AI 서버 · 앱 연동 | STT→LLM→판정 서버, 앱-서버 연동·핸즈프리 점검 화면, 실기기 시연, 요구사항·API 문서 |

- 지도교수: 정병덕 교수님 (한성대학교)
- 산업체 멘토: 마음AI, 김민선 멘토님, 한화평 멘토님

## 🎯 해결하는 문제

| 현장의 불편 | 모시응의 해결 |
| --- | --- |
| 장갑 때문에 종이·폰에 적기 어려움 | 버튼 없이 **말로 기록**, 꼭 필요한 버튼은 크게 |
| 사무실에서 다시 입력 | 제출하면 **보고서 자동 생성** (폰에서 PDF 저장) |
| 항목마다 점검 주기(1·3·6개월 등)가 다름 | QR 스캔 → **이번 달 점검 대상만** 자동 선정 |
| 안 본 항목과 이상 없는 항목이 섞임 | **미점검을 따로 관리**, 제출 전 경고 |
| 측정값을 기준표와 일일이 대조 | 숫자를 말하면 **법정 기준으로 자동 판정** |
| 지하 기계실 인터넷 음영 | 모든 AI가 **보드 안에서** 동작 |

## ✨ 주요 기능

- **설비 식별 (QR)**: 스캔 한 번으로 설비 정보와 지난 점검 이력 확인. 처음 보는 QR은 새 설비로 등록
- **점검 종류 선택**: 정기검사(법정 점검표 70개) 또는 월간 자체점검(주기가 돌아온 항목만)
- **핸즈프리 음성 기록**: 앱이 계속 듣다가 말한 구간만 보드로 전송 → 항목·위치·판정·특기사항·조치 필요까지 기록
- **되묻기**: 위치가 빠지면 "상부, 하부 중 어디인가요?", 기준이 없는 측정값은 "적합인가요?"
- **법정 기준 자동 판정**: 예) 스커트 틈새 좌 3mm / 우 5mm → 4mm 초과로 부적합 (판정은 AI가 아니라 규칙이 함)
- **잘못된 기록 방지**: 상관없는 말 무시, 말에 없는 항목·숫자는 기록 안 함, 안내 음성 메아리 무시
- **음성 명령 + 버튼**: "방금 거 잘못 말했어", "몇 개 남았어", "건너뛰기", "나머지 건너뛰기", "점검 끝"
- **음성 안내**: 보드 TTS(VITS)가 만든 안내를 앱이 재생 (재생 중에는 듣지 않음)
- **듣기 멈춤**: 마이크 버튼을 누르면 듣기를 멈추고, 멈추기 전에 쌓인 말도 보내지 않음
- **검토 · 제출 · 보고서**: 결과 수정 → 미점검 경고 → 제출 → 보고서를 폰 브라우저에서 PDF로 저장
- **연결 끊김 대비**: 끊기면 재시도 후 보관했다가 연결되면 순서대로 다시 전송

## 🔄 점검 흐름

```mermaid
flowchart LR
    A[QR 스캔] --> B{등록된 설비?}
    B -- 아니오 --> R[새 설비 등록] --> C
    B -- 예 --> C[점검 종류 선택<br/>정기검사 / 월간 자체점검]
    C --> D[말로 점검<br/>핸즈프리]
    D --> E{빠진 정보?}
    E -- 예 --> Q[되묻기] --> D
    E -- 아니오 --> F[기록 · 음성 안내]
    F --> D
    D --> G[검토 · 수정]
    G --> H{미점검 있음?}
    H -- 예 --> W[경고 후 확인] --> I
    H -- 아니오 --> I[제출 → 보고서 PDF]
```

## 🏗 시스템 구조

```mermaid
flowchart LR
    subgraph Phone[스마트폰 · 이 저장소]
        APP[Flutter 앱<br/>QR · 화면]
        VAD[마이크 VAD<br/>말한 구간만 WAV]
        PLAY[안내 음성 재생]
    end
    subgraph Board[Orange Pi 5 Plus · edge-server]
        API[FastAPI 서버]
        STT[STT<br/>Whisper small · CPU]
        LLM[LLM<br/>Llama-3.2-1B LoRA · NPU]
        RULE[규칙 엔진<br/>판정 · 누락 · 보고서]
        TTS[TTS<br/>VITS · CPU]
        DB[(점검 이력 · 보고서)]
        API --> STT --> LLM --> RULE --> DB
        RULE --> TTS
    end
    VAD -- 로컬 Wi-Fi · REST --> API
    API -- 결과 · 안내 음성 --> APP
    APP --> PLAY
```

- 폰은 화면·녹음·카메라만 맡고, 계산과 판단은 모두 보드가 합니다.
- 폰과 보드는 같은 로컬 Wi-Fi(폰 핫스팟 또는 공유기)로 연결합니다. 인터넷은 필요 없습니다.
- 녹음 원본은 저장하지 않고, 외부로 보내지 않습니다.

## 📊 결과

| 항목 | 결과 |
| --- | --- |
| 실제 폰 점검 문장 기록 (11/13) | 14 / 14 정확 |
| 보드 평가 음성 → 기록 (37개) | 함수 일치 37 / 37 |
| 보드 STT (중앙값) | 3.80초 → **1.22초** (말 길이만큼만 인코딩) |
| 보드 전체 응답 (중앙값 / 최대) | **4.3초** / 8.1초 |
| LLM 정확도 (PC, 11,485문장) | 완전 일치 98.4% |
| 실기기 잘못된 기록 | 5건 발견 → 안전장치 추가 후 0건 |
| 최종 시연 (11/26) | 보드 + 앱, 인터넷 없이 전 과정 동작 |

자세한 측정은 개발 문서 03·05와 [edge-server README](https://github.com/onmaeum-team/edge-server)를 참고하세요.

## 🛠 기술 스택

| 구분 | 사용 기술 |
| --- | --- |
| 앱 | Flutter (Dart 3), Material 3, Android |
| 앱 패키지 | `record` (마이크 PCM), `mobile_scanner` (QR), `http`, `shared_preferences`, `wakelock_plus`, `url_launcher`, `audioplayers` (안내 음성) |
| 보드 서버 | Python, FastAPI ([edge-server](https://github.com/onmaeum-team/edge-server)) |
| AI | Whisper small (STT), Llama-3.2-1B + LoRA (RKLLM w8a8, NPU), VITS (TTS) |
| 하드웨어 | Orange Pi 5 Plus (RK3588, NPU 6 TOPS, RAM 16GB) + USB Wi-Fi 동글 |
| 협업 | GitHub, Notion, Figma |

## 📂 폴더 구조

```
escalator-inspection-assistant/
├── application/          # Flutter 안드로이드 앱 (lib/, android/, pubspec.yaml …)
├── docs/                 # 개발 문서 6종 (PDF)
└── README.md
```

앱 코드 (`application/lib/`)

```
lib/
├── main.dart                          # 앱 시작점, 라우트
├── constants/app_theme.dart           # 공통 색상·테마
├── models/
│   ├── equipment.dart                 # 설비 · 기본제원 · 점검 이력
│   ├── inspection_item.dart           # 점검 항목
│   └── inspection_session.dart        # 점검 세션 · 발화 처리 결과 (서버 응답)
├── controllers/
│   ├── api_client.dart                # 보드 REST API 호출, 서버 주소 저장
│   ├── equipment_repository.dart      # 설비·이력 조회 (API → 캐시 → 예시 데이터)
│   ├── voice_listener.dart            # 계속 듣기 VAD (말한 구간만 WAV로)
│   ├── voice_guide.dart               # 보드 TTS 안내 음성 재생
│   └── on_device_db.dart              # 보드 없이 화면을 볼 때 쓰는 예시 데이터
├── screens/
│   ├── main_shell.dart                # 하단 탭 (설비 스캔 / 점검 기록)
│   ├── scan_screen.dart               # QR 스캔, 설비 정보, 점검 시작
│   ├── home_screen.dart               # 점검 기록 · 설비 이력
│   └── hands_free_inspection_screen.dart  # 핸즈프리 음성 점검 · 검토 · 제출 · 지난 점검 상세
└── widgets/
    ├── server_url_dialog.dart         # 보드 주소 입력 창
    └── ...                            # 헤더, 카드, 배지 등 공통 위젯
```

## 🚀 실행 방법

```bash
git clone https://github.com/onmaeum-team/escalator-inspection-assistant.git
cd escalator-inspection-assistant/application
flutter pub get
flutter run            # 실제 안드로이드 폰 권장 (에뮬레이터는 마이크·스피커가 달라 음성 시험이 어려움)
```

릴리스 APK는 `application` 폴더에서 `flutter build apk --release`로 만듭니다 (`application/build/app/outputs/flutter-apk/app-release.apk`). Android Studio에서는 `application` 폴더를 엽니다.

### 보드 연결

1. 보드에서 [edge-server](https://github.com/onmaeum-team/edge-server)를 켭니다 (포트 8080).
2. 폰과 보드를 **같은 Wi-Fi**에 연결합니다 (폰 핫스팟 또는 공유기).
3. 폰 크롬에서 `http://<보드 IP>:8080/api/health`가 열리는지 확인합니다.
4. 앱에서 점검을 시작하고 **도움말 · 설정 → 주소 바꾸기**(또는 연결 오류 화면의 **보드 주소 바꾸기**)에 보드 IP를 넣습니다. IP만 넣으면 `:8080`이 자동으로 붙고, 주소는 폰에 저장됩니다.

| 상황 | 주소 |
| --- | --- |
| 보드 + 폰 핫스팟 / 공유기 | 보드 IP (보드에서 `hostname -I`) |
| 노트북 서버 + 같은 Wi-Fi | 노트북 IP |
| 실제 폰 + USB (개발) | `localhost` (`adb reverse tcp:8080 tcp:8080`) |
| 에뮬레이터 | `10.0.2.2` |

연결이 안 되면: 폰을 비행기 모드로 두고 Wi-Fi만 켜기(인터넷 없는 Wi-Fi 대신 모바일 데이터로 요청이 가는 것 방지), 보드 방화벽 `sudo ufw allow 8080`.

## 🗣 말로 할 수 있는 것

| 말 | 동작 |
| --- | --- |
| "상부 비상정지장치 정상 작동합니다" | 3.6.2 상부 적합 기록 |
| "디딤판 스커트 틈새 왼쪽 3밀리 오른쪽 5밀리" → "하부" | 위치를 되묻고 법정 기준으로 부적합 판정 |
| "다음 스텝 레일 고정 볼트 풀렸어 업체 불러야겠어" | 부적합 · 조치 필요 |
| "방금 거 잘못 말했어" / "되돌려 줘" | 마지막 기록 취소 |
| "몇 개 남았어" | 남은 개수와 다음 항목 3개 |
| "다시 읽어 줘" | 방금 안내 다시 |
| "건너뛰기" / "나머지 건너뛰기" / "점검 끝" | 질문 넘기기 / 남은 항목 미점검으로 검토 / 빠진 항목 확인 |

짧은 명령은 받아쓰기가 틀리기 쉬워 같은 기능을 화면 버튼으로도 제공합니다.

## 🔌 API (보드 서버)

| 메서드 | 경로 | 앱에서 쓰는 곳 |
| --- | --- | --- |
| GET | `/api/health` | 연결 확인 |
| GET | `/api/audio/{audioId}` | 안내 음성 재생 |
| GET · POST | `/api/escalators` | 설비 목록 · 새 설비 등록 |
| GET | `/api/escalators/{id}` | QR 스캔 → 설비 정보 |
| GET | `/api/escalators/{id}/histories` | 점검 이력 |
| GET | `/api/escalators/{id}/items` | 이번 점검 대상 |
| POST | `/api/inspections` | 점검 시작 (정기검사 / 월간 자체점검) |
| GET | `/api/inspections/{iid}` | 점검 상태 |
| POST | `/api/inspections/{iid}/utterances` | 발화 전송 (WAV 또는 텍스트, 순번으로 중복 방지) |
| POST | `/api/inspections/{iid}/undo` | 마지막 기록 취소 |
| PATCH | `/api/inspections/{iid}/items/{code}` | 검토 화면에서 직접 수정 |
| POST | `/api/inspections/{iid}/finish` | 점검 끝 (빠진 항목 확인) |
| GET | `/api/inspections/{iid}/result` | 결과 요약 |
| POST | `/api/inspections/{iid}/submit` | 제출 |
| GET | `/api/inspections/{iid}/report` | 보고서 (HTML → PDF 저장) |

요청·응답 형식은 개발 문서 04를 참고하세요.

## 📚 개발 문서 (6종)

| # | 문서 | 작성 |
| --- | --- | --- |
| 01 | [요구사항 정의서](docs/%5BN%5D2%ED%8C%80%28%EC%98%A8%EB%A7%88%EC%9D%8C%29%2001_%EC%9A%94%EA%B5%AC%EC%82%AC%ED%95%AD%EC%A0%95%EC%9D%98%EC%84%9C.pdf) | 조해리 |
| 02 | [아키텍처 설계서](docs/%5BN%5D2%ED%8C%80%28%EC%98%A8%EB%A7%88%EC%9D%8C%29%2002_%EC%95%84%ED%82%A4%ED%85%8D%EC%B2%98%EC%84%A4%EA%B3%84%EC%84%9C.pdf) | 정래원 |
| 03 | [모델 설계 및 최적화](docs/%5BN%5D2%ED%8C%80%28%EC%98%A8%EB%A7%88%EC%9D%8C%29%2003_%EB%AA%A8%EB%8D%B8%20%EC%84%A4%EA%B3%84%20%EB%B0%8F%20%EC%B5%9C%EC%A0%81%ED%99%94%20%EB%AC%B8%EC%84%9C.pdf) | 임창수 |
| 04 | [API 및 인터페이스 정의서](docs/%5BN%5D2%ED%8C%80%28%EC%98%A8%EB%A7%88%EC%9D%8C%29%2004_API%EB%B0%8F%EC%9D%B8%ED%84%B0%ED%8E%98%EC%9D%B4%EC%8A%A4%EC%A0%95%EC%9D%98%EC%84%9C.pdf) | 조해리 |
| 05 | [테스트 계획서 및 결과 보고서](docs/%5BN%5D2%ED%8C%80%28%EC%98%A8%EB%A7%88%EC%9D%8C%29%2005_%ED%85%8C%EC%8A%A4%ED%8A%B8%20%EA%B3%84%ED%9A%8D%EC%84%9C%20%EB%B0%8F%20%EA%B2%B0%EA%B3%BC%20%EB%B3%B4%EA%B3%A0%EC%84%9C.pdf) | 임창수 |
| 06 | [배포 및 통합 가이드](docs/%5BN%5D2%ED%8C%80%28%EC%98%A8%EB%A7%88%EC%9D%8C%29%2006_%EB%B0%B0%ED%8F%AC%20%EB%B0%8F%20%ED%86%B5%ED%95%A9%20%EA%B0%80%EC%9D%B4%EB%93%9C.pdf) | 박나현 |

## 🌿 브랜치 · 태그

| 이름 | 내용 |
| --- | --- |
| `main` | 최종 제출본 |
| `v1.0-final` | 최종 발표·제출 기준 태그 |
| `v0.1.0-demo` | 중간 시연용 데모 APK 기준 |

- 각자 개인 브랜치에서 작업한 뒤 PR로 `main`에 합쳤습니다.
- 커밋 태그: `feat` 새 기능 · `fix` 버그 수정 · `design` UI · `refactor` 코드 정리 · `docs` 문서 · `chore` 설정

## ⚠️ 한계와 다음 단계

- 학습 데이터는 템플릿으로 만든 문장과 합성 음성이라, 실제 현장 소음·말투로 더 검증해야 합니다.
- 보드 NPU용 8비트 변환 후 정확도가 PC보다 낮아(94.6%) 개선 후보를 비교하고 있습니다.
- 기기 페어링(등록된 폰만 접속), 1시간 이상 연속 구동·전력 측정, 사진 첨부는 후속 과제입니다.
